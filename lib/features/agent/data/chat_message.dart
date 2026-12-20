import 'package:equatable/equatable.dart';

enum ChatRole { user, assistant }

class ChatMessage extends Equatable {
  const ChatMessage({
    required this.role,
    required this.text,
    this.toolsUsed = const [],
    this.isError = false,
  });

  final ChatRole role;
  final String text;
  final List<String> toolsUsed;
  final bool isError;

  factory ChatMessage.user(String text) =>
      ChatMessage(role: ChatRole.user, text: text);

  factory ChatMessage.assistant(String text, {List<String> toolsUsed = const []}) =>
      ChatMessage(role: ChatRole.assistant, text: text, toolsUsed: toolsUsed);

   factory ChatMessage.error(String text) =>
      ChatMessage(role: ChatRole.assistant, text: text, isError: true);

   @override
   List<Object?> get props => [role, text, toolsUsed, isError];
}