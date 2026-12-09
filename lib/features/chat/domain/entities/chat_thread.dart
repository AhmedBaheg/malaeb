import 'chat_message.dart';

/// Domain entity representing a conversation thread with a venue coach.
class ChatThread {
  const ChatThread({
    required this.id,
    required this.coachName,
    required this.venueTitle,
    required this.isOnline,
    required this.phoneNumber,
    required this.dateHeader,
    required this.messages,
  });

  final String id;
  final String coachName;
  final String venueTitle;
  final bool isOnline;
  final String phoneNumber;
  final String dateHeader;
  final List<ChatMessage> messages;

  ChatThread copyWith({List<ChatMessage>? messages}) {
    return ChatThread(
      id: id,
      coachName: coachName,
      venueTitle: venueTitle,
      isOnline: isOnline,
      phoneNumber: phoneNumber,
      dateHeader: dateHeader,
      messages: messages ?? this.messages,
    );
  }
}
