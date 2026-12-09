import '../entities/chat_message.dart';
import '../entities/chat_thread.dart';

/// Repository contract for loading and sending chat messages.
abstract interface class ChatRepository {
  Future<ChatThread> getChatThread({String? threadId});

  Future<ChatMessage> sendMessage({
    required String threadId,
    required String text,
    required String timestampLabel,
  });
}
