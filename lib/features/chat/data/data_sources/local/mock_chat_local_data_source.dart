import '../../models/chat_message_model.dart';
import '../../models/chat_thread_model.dart';

/// Local data source contract for chat conversations.
abstract interface class ChatLocalDataSource {
  Future<ChatThreadModel> getChatThread({String? threadId});

  Future<ChatMessageModel> sendMessage({
    required String threadId,
    required String text,
    required String timestampLabel,
  });
}

/// Mock local data source seeded with the Coach Tarek venue conversation.
class MockChatLocalDataSource implements ChatLocalDataSource {
  final List<ChatMessageModel> _messages = [
    const ChatMessageModel(
      id: 'msg_1',
      text:
          'Salam Omar! Your 7:00 PM slot on Pitch 1 is reserved.\nLet me know if you need bibs or an extra ball.',
      timestampLabel: '4:12 PM',
      isFromUser: false,
    ),
    const ChatMessageModel(
      id: 'msg_2',
      text:
          'Thanks Coach! Yes, 5 bibs please. Is cash payment at the gate fine?',
      timestampLabel: '4:15 PM',
      isFromUser: true,
    ),
    const ChatMessageModel(
      id: 'msg_3',
      text:
          'Of course — 450 EGP cash when you arrive.\nSee you at 6:50 PM!',
      timestampLabel: '4:16 PM',
      isFromUser: false,
    ),
  ];

  @override
  Future<ChatThreadModel> getChatThread({String? threadId}) async {
    return ChatThreadModel(
      id: threadId ?? 'thread_maadi_1',
      coachName: 'Coach Tarek',
      venueTitle: 'Coach Tarek • Maadi Turf',
      isOnline: true,
      phoneNumber: '010 9482 3105',
      dateHeader: 'Today • Tue, Dec 8',
      messages: List<ChatMessageModel>.unmodifiable(_messages),
    );
  }

  @override
  Future<ChatMessageModel> sendMessage({
    required String threadId,
    required String text,
    required String timestampLabel,
  }) async {
    final message = ChatMessageModel(
      id: 'msg_${_messages.length + 1}',
      text: text,
      timestampLabel: timestampLabel,
      isFromUser: true,
    );
    _messages.add(message);
    return message;
  }
}
