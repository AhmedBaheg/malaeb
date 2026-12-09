/// Base event for [ChatBloc].
sealed class ChatEvent {
  const ChatEvent();
}

/// Dispatched when the chat screen initializes to load messages.
final class ChatStarted extends ChatEvent {
  const ChatStarted({this.threadId});

  final String? threadId;
}

/// Dispatched when the user sends a new text message.
final class ChatMessageSent extends ChatEvent {
  const ChatMessageSent(this.text);

  final String text;
}
