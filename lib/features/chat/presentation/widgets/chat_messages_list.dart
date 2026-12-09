import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/chat_message.dart';
import 'chat_message_bubble.dart';

/// Scrollable message thread featuring a centered date divider pill.
class ChatMessagesList extends StatelessWidget {
  const ChatMessagesList({
    super.key,
    required this.dateHeader,
    required this.messages,
  });

  final String dateHeader;
  final List<ChatMessage> messages;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(AppDimensions.screenHorizontalPadding.w),
      itemCount: messages.length + 1,
      separatorBuilder: (context, index) =>
          SizedBox(height: AppDimensions.spaceSm.h),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Center(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.badgeHorizontalPadding.w,
                vertical: AppDimensions.badgeVerticalPadding.h,
              ),
              decoration: BoxDecoration(
                color: AppColors.chatIconBackground,
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
              ),
              child: Text(dateHeader, style: AppTextStyles.labelMuted),
            ),
          );
        }
        return ChatMessageBubble(message: messages[index - 1]);
      },
    );
  }
}
