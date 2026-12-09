import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/chat_message.dart';

/// Renders an incoming or outgoing chat message bubble with timestamp.
class ChatMessageBubble extends StatelessWidget {
  const ChatMessageBubble({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final isOutgoing = message.isFromUser;
    final large = Radius.circular(AppDimensions.chatBubbleRadiusLarge.r);
    final sharp = Radius.circular(AppDimensions.chatBubbleRadiusSharp.r);

    return Align(
      alignment: isOutgoing
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: AppDimensions.chatBubbleMaxWidth.w,
        ),
        child: Column(
          crossAxisAlignment: isOutgoing
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.spaceMd.w,
                vertical: AppDimensions.spaceSm.h,
              ),
              decoration: BoxDecoration(
                color: isOutgoing ? AppColors.primary : AppColors.inputFill,
                border: isOutgoing
                    ? null
                    : Border.all(
                        color: AppColors.inputBorder,
                        width: AppDimensions.inputBorderWidth,
                      ),
                borderRadius: BorderRadiusDirectional.only(
                  topStart: isOutgoing ? large : sharp,
                  topEnd: isOutgoing ? sharp : large,
                  bottomStart: large,
                  bottomEnd: large,
                ),
              ),
              child: Text(
                message.text,
                style: isOutgoing
                    ? AppTextStyles.outgoingMessageText
                    : AppTextStyles.incomingMessageText,
              ),
            ),
            SizedBox(height: AppDimensions.spaceXxs.h),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.spaceXxs.w,
              ),
              child: Text(
                message.timestampLabel,
                style: AppTextStyles.labelMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
