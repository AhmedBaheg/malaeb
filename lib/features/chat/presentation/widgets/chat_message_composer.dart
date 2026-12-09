import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Bottom message input pill and circular send CTA button.
class ChatMessageComposer extends StatefulWidget {
  const ChatMessageComposer({
    super.key,
    required this.coachName,
    required this.onSend,
  });

  final String coachName;
  final ValueChanged<String> onSend;

  @override
  State<ChatMessageComposer> createState() => _ChatMessageComposerState();
}

class _ChatMessageComposerState extends State<ChatMessageComposer> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
  }

  OutlineInputBorder _border(Color color, [double width = 1.0]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.screenHorizontalPadding.w,
        vertical: AppDimensions.chipVerticalPadding.h,
      ),
      decoration: const BoxDecoration(
        color: AppColors.lightBackground,
        border: Border(
          top: BorderSide(
            color: AppColors.inputBorder,
            width: AppDimensions.inputBorderWidth,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _handleSend(),
              style: AppTextStyles.inputText,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.inputFill,
                hintText: l10n.chatMessageHint(widget.coachName),
                hintStyle: AppTextStyles.inputHint,
                isDense: true,
                constraints: BoxConstraints(
                  minHeight: AppDimensions.chatComposerMinHeight.h,
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.spaceMd.w,
                  vertical: 11.h,
                ),
                border: _border(AppColors.inputBorder),
                enabledBorder: _border(AppColors.inputBorder),
                focusedBorder: _border(AppColors.primary, 1.5),
              ),
            ),
          ),
          SizedBox(width: AppDimensions.spaceXs.w),
          InkWell(
            onTap: _handleSend,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
            child: Container(
              width: AppDimensions.backButtonSize.r,
              height: AppDimensions.backButtonSize.r,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                AppAssets.sendIcon,
                width: AppDimensions.buttonIconSize.r,
                height: AppDimensions.buttonIconSize.r,
                matchTextDirection: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
