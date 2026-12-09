import '../../domain/entities/chat_thread.dart';

/// Base state for [ChatBloc].
sealed class ChatState {
  const ChatState();
}

/// Initial state before the conversation is loaded.
final class ChatInitial extends ChatState {
  const ChatInitial();
}

/// Emitted while fetching the chat thread.
final class ChatLoading extends ChatState {
  const ChatLoading();
}

/// Emitted when the conversation thread and messages are ready.
final class ChatLoaded extends ChatState {
  const ChatLoaded(this.thread);

  final ChatThread thread;
}

/// Emitted when loading or sending a message fails.
final class ChatError extends ChatState {
  const ChatError(this.message);

  final String message;
}
