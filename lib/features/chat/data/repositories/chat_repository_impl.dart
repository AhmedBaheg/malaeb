import '../../domain/entities/chat_message.dart';
import '../../domain/entities/chat_thread.dart';
import '../../domain/repositories/chat_repository.dart';
import '../data_sources/local/mock_chat_local_data_source.dart';

/// Repository implementation delegating to [ChatLocalDataSource] (mock).
class ChatRepositoryImpl implements ChatRepository {
  const ChatRepositoryImpl(this._localDataSource);

  final ChatLocalDataSource _localDataSource;

  @override
  Future<ChatThread> getChatThread({String? threadId}) async {
    final model = await _localDataSource.getChatThread(threadId: threadId);
    return model.toEntity();
  }

  @override
  Future<ChatMessage> sendMessage({
    required String threadId,
    required String text,
    required String timestampLabel,
  }) async {
    final model = await _localDataSource.sendMessage(
      threadId: threadId,
      text: text,
      timestampLabel: timestampLabel,
    );
    return model.toEntity();
  }
}
