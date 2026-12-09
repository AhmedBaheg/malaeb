import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../widgets/chat_tab_body.dart';

/// Standalone Chat screen opened from Pitch Details or deep links.
class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: ChatTabBody(onBackTap: () => context.pop()),
    );
  }
}
