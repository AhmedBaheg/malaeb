import '../../domain/entities/chat_thread.dart';
import 'chat_message_model.dart';

/// Data model for [ChatThread] supporting map serialization.
class ChatThreadModel {
  const ChatThreadModel({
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
  final List<ChatMessageModel> messages;

  factory ChatThreadModel.fromMap(Map<String, dynamic> map) {
    final rawMessages = map['messages'] as List<dynamic>? ?? const [];
    return ChatThreadModel(
      id: map['id'] as String? ?? '',
      coachName: map['coachName'] as String? ?? '',
      venueTitle: map['venueTitle'] as String? ?? '',
      isOnline: map['isOnline'] as bool? ?? false,
      phoneNumber: map['phoneNumber'] as String? ?? '',
      dateHeader: map['dateHeader'] as String? ?? '',
      messages: rawMessages
          .whereType<Map<String, dynamic>>()
          .map(ChatMessageModel.fromMap)
          .toList(),
    );
  }

  ChatThread toEntity() => ChatThread(
    id: id,
    coachName: coachName,
    venueTitle: venueTitle,
    isOnline: isOnline,
    phoneNumber: phoneNumber,
    dateHeader: dateHeader,
    messages: messages.map((msg) => msg.toEntity()).toList(),
  );
}
