import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../domain/use_cases/get_chat_thread_use_case.dart';
import '../../domain/use_cases/send_chat_message_use_case.dart';
import 'chat_event.dart';
import 'chat_state.dart';

/// Coordinates loading chat messages and appending new outgoing messages.
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc({
    required GetChatThreadUseCase getChatThread,
    required SendChatMessageUseCase sendChatMessage,
  }) : this._internal(getChatThread, sendChatMessage);

  ChatBloc._internal(this._getChatThread, this._sendChatMessage)
    : super(const ChatInitial()) {
    on<ChatStarted>(_onStarted);
    on<ChatMessageSent>(_onMessageSent);
  }

  final GetChatThreadUseCase _getChatThread;
  final SendChatMessageUseCase _sendChatMessage;

  Future<void> _onStarted(ChatStarted event, Emitter<ChatState> emit) async {
    emit(const ChatLoading());
    try {
      final thread = await _getChatThread(threadId: event.threadId);
      emit(ChatLoaded(thread));
    } catch (error) {
      emit(ChatError(error.toString()));
    }
  }

  Future<void> _onMessageSent(
    ChatMessageSent event,
    Emitter<ChatState> emit,
  ) async {
    final current = state;
    final trimmed = event.text.trim();
    if (current is! ChatLoaded || trimmed.isEmpty) return;

    final timestampLabel = DateFormat('h:mm a').format(DateTime.now());
    final sent = await _sendChatMessage(
      threadId: current.thread.id,
      text: trimmed,
      timestampLabel: timestampLabel,
    );
    emit(
      ChatLoaded(
        current.thread.copyWith(messages: [...current.thread.messages, sent]),
      ),
    );
  }
}
