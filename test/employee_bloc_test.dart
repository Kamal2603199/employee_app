import 'package:bloc_test/bloc_test.dart';
import 'package:employee_app/features/employees/data/employee_model.dart';
import 'package:employee_app/features/employees/data/employee_repository.dart';
import 'package:employee_app/features/employees/presentation/bloc/employee_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockEmployeeRepository extends Mock implements EmployeeRepository {}

void main() {
  late MockEmployeeRepository repository;

  final sampleEmployee = Employee(
    id: 1,
    name: 'Asha Verma (Active 8y)',
    email: 'asha@example.com',
    designation: 'Manager',
    department: 'Operations',
    joiningDate: DateTime(2016, 1, 1),
    isActive: true,
    yearsOfService: 8,
    isHighlighted: true,
  );

  setUp(() {
    repository = MockEmployeeRepository();
  });

  group('EmployeeBloc Unit Tests', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'Emits a loading state and then a success state when the data is successfully received.',
      build: () {
        when(() => repository.fetchEmployees())
            .thenAnswer((_) async => [sampleEmployee]);
        return EmployeeBloc(repository: repository);
      },
      act: (bloc) => bloc.add(const EmployeesFetched()),
      expect: () => [
        const EmployeeState(status: EmployeeStatus.loading),
        EmployeeState(
          status: EmployeeStatus.success,
          employees: [sampleEmployee],
        ),
      ],
    );

    blocTest<EmployeeBloc, EmployeeState>(
      'Emits a failure state when the API call fails.',
      build: () {
        when(() => repository.fetchEmployees())
            .thenThrow(EmployeeException('Connection error'));
        return EmployeeBloc(repository: repository);
      },
      act: (bloc) => bloc.add(const EmployeesFetched()),
      expect: () => [
        const EmployeeState(status: EmployeeStatus.loading),
        const EmployeeState(
          status: EmployeeStatus.failure,
          errorMessage: 'Connection error',
        ),
      ],
    );
  });
}