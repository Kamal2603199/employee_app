import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/employee_model.dart';
import '../../data/employee_repository.dart';

part 'employee_event.dart';
part 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState>{
  EmployeeBloc({required this.repository})
    : super(const EmployeeState()) {
    on<EmployeesFetched>(_onFetched);
    on<EmployeesRefreshed>(_onRefreshed);
  }
  final EmployeeRepository repository;

  Future<void> _onFetched(EmployeesFetched event, Emitter<EmployeeState> emit) async {
    emit(state.copyWith(status: EmployeeStatus.loading));
    try {
      final employees = await repository.fetchEmployees();
      emit(state.copyWith(
        status: EmployeeStatus.success,
        employees: employees,
      ));
    } on EmployeeException catch (e) {
      emit(state.copyWith(
        status: EmployeeStatus.failure,
        errorMessage: e.message,
      ));
    }
  }

  Future<void> _onRefreshed(EmployeesRefreshed event, Emitter<EmployeeState> emit) async {
    try {
      final employees = await repository.fetchEmployees();
      emit(state.copyWith(
        status: EmployeeStatus.success,
        employees: employees
      ));
    } on EmployeeException catch (e) {
      emit(state.copyWith(
        status: EmployeeStatus.failure,
        errorMessage: e.message,
      ));
    }
  }
}