import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_snack_bar.dart';
import '../manager/chat_bloc.dart';
import '../manager/chat_event.dart';
import '../manager/chat_state.dart';
import 'chat_message_composer.dart';
import 'chat_messages_list.dart';
import 'chat_top_header.dart';

/// Shared chat body rendered inside the Home Chat tab and standalone Chat route.
class ChatTabBody extends StatelessWidget {
  const ChatTabBody({super.key, this.onBackTap});

  final VoidCallback? onBackTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      bottom: onBackTap != null,
      child: BlocBuilder<ChatBloc, ChatState>(
        builder: (context, state) {
          if (state is ChatLoading || state is ChatInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          if (state is ChatError) {
            return Center(child: Text(state.message));
          }
          final thread = (state as ChatLoaded).thread;
          return Column(
            children: [
              ChatTopHeader(
                venueTitle: thread.venueTitle,
                isOnline: thread.isOnline,
                onBackTap: onBackTap,
                onCallTap: () => AppSnackBar.showInfo(
                  context,
                  l10n.chatCallCoachInfo(thread.coachName, thread.phoneNumber),
                ),
              ),
              Expanded(
                child: ChatMessagesList(
                  dateHeader: thread.dateHeader,
                  messages: thread.messages,
                ),
              ),
              ChatMessageComposer(
                coachName: thread.coachName,
                onSend: (text) =>
                    context.read<ChatBloc>().add(ChatMessageSent(text)),
              ),
            ],
          );
        },
      ),
    );
  }
}
