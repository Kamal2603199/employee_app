import 'package:dio/dio.dart';
import '../../../core/api_config.dart';
import 'employee_model.dart';

class EmployeeException implements Exception {
  EmployeeException(this.message);
  final String message;

  @override
  String toString() => message;
}

class EmployeeRepository {
  EmployeeRepository({Dio? dio})
     : _dio = dio ??
      Dio(BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Accept': 'applicatio/json'},
      ));
  final Dio _dio;

  Future<List<Employee>> fetchEmployees() async {
    try {
      final response = await _dio.get('/employees', queryParameters: {'per_page': 100});
      final list = response.data['data'] as List<dynamic>;
      return list.map((e) => Employee.fromJson(e as Map<String, dynamic>)).toList();
    } on DioException catch (e) {
      throw EmployeeException(_getErrorMessage(e));
    }
  }

  String _getErrorMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return 'The server did not respond in time. Please try again.';
      case DioExceptionType.connectionError:
        return 'Unable to connect to the server.Please ensure the Laravel server (php artisan serve) is running.';
      default:
        return 'Failed to load data (${e.response?.statusCode ?? 'Unknown error'}).';
    }
  }
}