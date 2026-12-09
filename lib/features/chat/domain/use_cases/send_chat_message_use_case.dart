import '../entities/chat_message.dart';
import '../repositories/chat_repository.dart';

/// Sends a new outgoing message in the active conversation thread.
class SendChatMessageUseCase {
  const SendChatMessageUseCase(this._repository);

  final ChatRepository _repository;

  Future<ChatMessage> call({
    required String threadId,
    required String text,
    required String timestampLabel,
  }) {
    return _repository.sendMessage(
      threadId: threadId,
      text: text,
      timestampLabel: timestampLabel,
    );
  }
}
