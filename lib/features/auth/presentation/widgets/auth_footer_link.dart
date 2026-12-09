import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Centered footer prompt with a primary action link below auth forms.
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.promptText,
    required this.actionText,
    required this.onActionTap,
  });

  final String promptText;
  final String actionText;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: AppDimensions.footerTopPadding.h,
        bottom: AppDimensions.footerBottomPadding.h,
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppDimensions.spaceXxs.w,
        children: [
          Text(promptText, style: AppTextStyles.bodyMedium),
          GestureDetector(
            onTap: onActionTap,
            child: Text(actionText, style: AppTextStyles.linkMedium),
          ),
        ],
      ),
    );
  }
}
