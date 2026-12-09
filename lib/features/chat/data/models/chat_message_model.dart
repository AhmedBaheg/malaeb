import '../../domain/entities/chat_message.dart';

/// Data model for [ChatMessage] supporting map serialization.
class ChatMessageModel {
  const ChatMessageModel({
    required this.id,
    required this.text,
    required this.timestampLabel,
    required this.isFromUser,
  });

  final String id;
  final String text;
  final String timestampLabel;
  final bool isFromUser;

  factory ChatMessageModel.fromMap(Map<String, dynamic> map) {
    return ChatMessageModel(
      id: map['id'] as String? ?? '',
      text: map['text'] as String? ?? '',
      timestampLabel: map['timestampLabel'] as String? ?? '',
      isFromUser: map['isFromUser'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'timestampLabel': timestampLabel,
      'isFromUser': isFromUser,
    };
  }

  ChatMessage toEntity() => ChatMessage(
    id: id,
    text: text,
    timestampLabel: timestampLabel,
    isFromUser: isFromUser,
  );
}
