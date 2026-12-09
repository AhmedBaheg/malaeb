import '../../models/chat_message_model.dart';
import '../../models/chat_thread_model.dart';

/// Remote data source contract reserved for future real-time chat integration.
abstract interface class ChatRemoteDataSource {
  Future<ChatThreadModel> getChatThread({String? threadId});

  Future<ChatMessageModel> sendMessage({
    required String threadId,
    required String text,
    required String timestampLabel,
  });
}
