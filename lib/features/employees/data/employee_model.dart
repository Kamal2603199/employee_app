import 'package:equatable/equatable.dart';

class Employee extends Equatable {
  const Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.designation,
    required this.department,
    required this.joiningDate,
    required this.isActive,
    required this.yearsOfService,
    required this.isHighlighted,
  });

  final int id;
  final String name;
  final String email;
  final String designation;
  final String department;
  final DateTime joiningDate;
  final bool isActive;
  final int yearsOfService;
  final bool isHighlighted;

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      designation: json['designation'] as String,
      department: json['department'] as String,
      joiningDate: DateTime.parse(json['joining_date'] as String),
      isActive: json['is_active'] as bool,
      yearsOfService: json['years_of_service'] as int,
      isHighlighted: json['is_highlighted'] as bool,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    designation,
    department,
    joiningDate,
    isActive,
    yearsOfService,
    isHighlighted,
  ];
}