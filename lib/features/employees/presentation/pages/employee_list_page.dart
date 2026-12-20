import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/employee_bloc.dart';
import '../widgets/employee_card.dart';
import '../../../agent/data/agent_repository.dart';
import '../../../agent/presentation/bloc/agent_bloc.dart';
import '../../../agent/presentation/pages/agent_chat_page.dart';

class EmployeeListPage extends StatefulWidget {
  const EmployeeListPage({super.key});

  @override
  State<EmployeeListPage> createState() => _EmployeeListPageState();
}

class _EmployeeListPageState extends State<EmployeeListPage> {
  Offset? _iconPosition;
  final double _buttonSize = 60.0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employees List'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<EmployeeBloc>().add(const EmployeesRefreshed());
            },
          ),
        ],
      ),
      body: LayoutBuilder(
          builder: (context, constraints) {
            _iconPosition ??= Offset(
              constraints.maxWidth - _buttonSize - 20,
              constraints.maxHeight - _buttonSize - 25,
            );
            return Stack(
              children: [
                _buildEmployeeContent(),
                Positioned(
                  left: _iconPosition!.dx,
                  top: _iconPosition!.dy,
                  child: GestureDetector(
                    onPanUpdate: (details) {
                      setState(() {
                        final newX = _iconPosition!.dx + details.delta.dx;
                        final newY = _iconPosition!.dy + details.delta.dy;
                        final clampedx = newX.clamp(10.0,
                            constraints.maxWidth - _buttonSize - 10);
                        final clampedy = newY.clamp(10.0,
                            constraints.maxHeight - _buttonSize - 10);

                        _iconPosition = Offset(clampedx, clampedy);
                      });
                    },
                    child: Material(
                      elevation: 8,
                      shadowColor: Colors.teal.withOpacity(0.4),
                      shape: const CircleBorder(),
                      color: Colors.teal.shade700,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          final agentRepo = context.read<AgentRepository>();
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  BlocProvider(
                                    create: (_) =>
                                        AgentBloc(repository: agentRepo),
                                    child: const AgentChatPage(),
                                  ),
                            ),
                          );
                        },
                        child: Container(
                          width: _buttonSize,
                          height: _buttonSize,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.smart_toy_outlined,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
      ),
    );
  }
  Widget _buildEmployeeContent(){
    return BlocBuilder<EmployeeBloc, EmployeeState>(
      builder: (context, state) {
        switch (state.status) {
          case EmployeeStatus.initial:
            case EmployeeStatus.loading:
              return const Center(child: CircularProgressIndicator());
              case EmployeeStatus.failure:
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline, size: 48, color: Colors.red),
                        const SizedBox(height: 12),
                        Text(
                          state.errorMessage ?? 'Error while loading data',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.refresh),
                          onPressed: () =>
                              context.read<EmployeeBloc>().add(const EmployeesFetched()),
                                 label: const Text('Try Again (Retry)'),
                              ),
                      ],
                    ),
                  ),
                );
                case EmployeeStatus.success:
                  if(state.employees.isEmpty) {
                    return const Center(child: Text('Not Found any Employee'));
                  }
                  final highlightedCount =
                      state.employees.where((e) => e.isHighlighted).length;
                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<EmployeeBloc>().add(const EmployeesRefreshed());
                      },
                    child: Column(
                          children: [
                             Container(
                                 width: double.infinity,
                                 padding: const EdgeInsets.all(12),
                                 color: Colors.teal.shade50,
                                 child: Text('Total Employees: ${state.employees.length} | 🟢 Highlighted (5+ yrs): $highlightedCount',
                                 textAlign: TextAlign.center,
                                 style: TextStyle(
                                   fontWeight: FontWeight.w600,
                                   color: Colors.teal.shade900,
                                 ),
                             ),
                          ),
                            Expanded(
                               child: ListView.builder(
                                   physics: const AlwaysScrollableScrollPhysics(),
                                   padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                                   itemCount: state.employees.length,
                                   itemBuilder: (context, index) {
                                   return EmployeeCard(employee: state.employees[index]);
                                  },
                               ),
                            ),
                          ],
                    ),
                  );
                }
              },
           );
         }
        }