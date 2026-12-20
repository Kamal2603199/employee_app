part of 'agent_bloc.dart';

sealed class AgentEvent extends Equatable{
  const AgentEvent();

  @override
  List<Object?> get props => [];
}

class AgentMessageSent extends AgentEvent {
  const AgentMessageSent(this.text);
  final String text;

  @override
  List<Object?> get props => [text];
}

class AgentChatCleared extends AgentEvent {
  const AgentChatCleared();
}