import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/agent/data/agent_repository.dart';
import 'features/employees/data/employee_repository.dart';
import 'features/employees/presentation/bloc/employee_bloc.dart';
import 'splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EmployeeApp());
}

class EmployeeApp extends StatelessWidget {
  const EmployeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
        providers: [
          RepositoryProvider(create: (_) => EmployeeRepository()),
          RepositoryProvider(create: (_) => AgentRepository()),
        ],
        child: BlocProvider(
            create: (context) => EmployeeBloc(
                repository: context.read<EmployeeRepository>(),
            )..add(const EmployeesFetched()),
            child: MaterialApp(
              title: 'Employee Management',
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                colorSchemeSeed: Colors.teal,
                useMaterial3: true,
                scaffoldBackgroundColor: Colors.grey.shade100,
              ),
              home: const SplashScreen(),
            ),
        ),
    );
  }
}