import '../entities/chat_thread.dart';
import '../repositories/chat_repository.dart';

/// Loads the conversation thread between the player and venue coach.
class GetChatThreadUseCase {
  const GetChatThreadUseCase(this._repository);

  final ChatRepository _repository;

  Future<ChatThread> call({String? threadId}) =>
      _repository.getChatThread(threadId: threadId);
}
