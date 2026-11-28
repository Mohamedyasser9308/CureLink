enum ChatMessageRole { user, assistant }

class ChatMessage {
  const ChatMessage({required this.id, required this.role, required this.text});

  final String id;
  final ChatMessageRole role;
  final String text;

  bool get isFromUser => role == ChatMessageRole.user;
}
