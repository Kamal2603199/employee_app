part of 'agent_bloc.dart';

class AgentState extends Equatable {
  const AgentState({
    this.messages = const [],
    this.isThinking = false,
  });

  final List<ChatMessage> messages;
  final bool isThinking;

  AgentState copyWith({
    List<ChatMessage>? messages,
    bool? isThinking,
  }) {
    return AgentState(
      messages: messages ?? this.messages,
      isThinking: isThinking ?? this.isThinking,
    );
  }

  @override
  List<Object?> get props => [messages, isThinking];
}