/// Domain entity representing a single chat message bubble.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.timestampLabel,
    required this.isFromUser,
  });

  final String id;
  final String text;
  final String timestampLabel;
  final bool isFromUser;
}
