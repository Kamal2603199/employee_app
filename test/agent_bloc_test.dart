import 'package:bloc_test/bloc_test.dart';
import 'package:employee_app/features/agent/data/agent_repository.dart';
import 'package:employee_app/features/agent/data/chat_message.dart';
import 'package:employee_app/features/agent/presentation/bloc/agent_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAgentRepository extends Mock implements AgentRepository {}

void main() {
  late MockAgentRepository repository;

  setUp(() {
    repository = MockAgentRepository();
  });

  group('AgentBloc Tests', () {
    blocTest<AgentBloc, AgentState>(
      'adds user message, sets isThinking, and delivers assistant reply with tools',
      build: () {
        when(() => repository.ask(any())).thenAnswer((_) async =>
        const AgentReply(text: 'Asha is active', toolsUsed: ['list_employees']));
        return AgentBloc(repository: repository);
      },
      act: (bloc) => bloc.add(const AgentMessageSent('active employees?')),
      expect: () => [
        const AgentState(
          messages: [ChatMessage(role: ChatRole.user, text: 'active employees?')],
          isThinking: true,
        ),
        const AgentState(
          messages: [
            ChatMessage(role: ChatRole.user, text: 'active employees?'),
            ChatMessage(role: ChatRole.assistant, text: 'Asha is active', toolsUsed: ['list_employees']),
          ],
          isThinking: false,
        ),
      ],
    );
  });
}