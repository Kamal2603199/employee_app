import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/agent_repository.dart';
import '../../data/chat_message.dart';

part 'agent_event.dart';
part 'agent_state.dart';

class AgentBloc extends Bloc<AgentEvent, AgentState> {
  AgentBloc({required this.repository}) : super(const AgentState()) {
    on<AgentMessageSent>(_onSent);
    on<AgentChatCleared>((_, emit) => emit(const AgentState()));
  }

  final AgentRepository repository;

  Future<void> _onSent(AgentMessageSent event, Emitter<AgentState> emit) async {
    final text = event.text.trim();
    if(text.isEmpty || state.isThinking) return;

    emit(state.copyWith(
      messages: [...state.messages, ChatMessage.user(text)],
      isThinking: true,
    ));

    try {
      final reply = await repository.ask(text);
      emit(state.copyWith(
        messages: [
          ...state.messages,
          ChatMessage.assistant(reply.text, toolsUsed: reply.toolsUsed),
        ],
        isThinking: false,
      ));
    } on AgentException catch (e) {
      emit(state.copyWith(
        messages: [...state.messages, ChatMessage.error(e.message)],
      ));
    }
  }
}