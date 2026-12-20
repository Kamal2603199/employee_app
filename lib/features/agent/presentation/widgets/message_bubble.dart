import 'package:flutter/material.dart';
import '../../data/chat_message.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == ChatRole.user;

    final bgColor = message.isError
        ? Colors.red.shade100
        : isUser
            ? Colors.teal.shade700
            : Colors.white;
    final textColor = message.isError
        ? Colors.red.shade900
        : isUser
            ? Colors.white
            : Colors.black87;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.82),
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SelectableText(
              message.text,
              style: TextStyle(color: textColor, fontSize: 14.5),
            ),
            if (message.toolsUsed.isNotEmpty) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                children: message.toolsUsed.toSet().map((tool) {
                  return Chip(
                      avatar: const Icon(Icons.build_circle_outlined, size: 14, color: Colors.teal),
                      label: Text('Tool: $tool', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                      visualDensity: VisualDensity.compact,
                      backgroundColor: Colors.teal.shade50,
                      side: BorderSide(color: Colors.teal.shade200),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}