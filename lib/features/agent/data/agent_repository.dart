import 'package:dio/dio.dart';
import '../../../core/api_config.dart';

class AgentException implements Exception {
  AgentException(this.message);
  final String message;

  @override
  String toString() => message;
}

class AgentReply {
  const AgentReply({required this.text, required this.toolsUsed});
  final String text;
  final List<String> toolsUsed;
}

class AgentRepository {
  AgentRepository({Dio? dio})
      : _dio = dio ??
      Dio(BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 45), // LLM can take a few seconds
        headers: {'Accept': 'application/json'},
      ));

  final Dio _dio;

  Future<AgentReply> ask(String message) async {
    try {
      final response = await _dio.post('/agent/ask', data: {'message': message});
      final data = response.data['data'] as Map<String, dynamic>;
      final tools = (data['tools_used'] as List<dynamic>)
          .map((t) => (t as Map<String, dynamic>)['name'] as String)
          .toList();

      return AgentReply(
        text: data['reply'] as String,
        toolsUsed: tools,
      );
    } on DioException catch (e) {
      throw AgentException(_getErrorMessage(e));
    }
  }

  String _getErrorMessage(DioException e) {
    switch (e.response?.statusCode) {
      case 422:
        return 'Please ask a question between 2 and 500 characters.';
      case 429:
        return 'Rate limit exceeded. Please wait a minute before asking again.';
      case 503:
        return 'AI Assistant is currently busy. Please try again shortly.';
    }
    if (e.type == DioExceptionType.connectionError) {
      return 'Unable to connect to server. Please check your network or Laravel server.';
    }
    return 'Something went wrong while talking to the AI assistant.';
  }
}