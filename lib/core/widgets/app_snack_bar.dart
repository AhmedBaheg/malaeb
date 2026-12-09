import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Semantic variants supported by [AppSnackBar].
enum AppSnackBarType { info, success, error, warning }

/// Shared custom floating snackbar used consistently across the app.
abstract final class AppSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    AppSnackBarType type = AppSnackBarType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    final (accentColor, icon) = switch (type) {
      AppSnackBarType.success => (AppColors.badgeGreen, Icons.check_rounded),
      AppSnackBarType.error => (AppColors.error, Icons.error_outline_rounded),
      AppSnackBarType.warning => (AppColors.warning, Icons.warning_amber_rounded),
      AppSnackBarType.info => (AppColors.primary, Icons.info_outline_rounded),
    };

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: duration,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          padding: EdgeInsets.zero,
          margin: EdgeInsets.symmetric(
            horizontal: AppDimensions.screenHorizontalPadding.w,
            vertical: AppDimensions.spaceSm.h,
          ),
          content: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.spaceMd.w,
              vertical: AppDimensions.spaceSm.h,
            ),
            decoration: BoxDecoration(
              color: AppColors.snackBarSurface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd.r),
              border: Border.all(color: accentColor, width: 1.2),
            ),
            child: Row(
              children: [
                Container(
                  width: 28.r,
                  height: 28.r,
                  decoration: BoxDecoration(
                    color: accentColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: AppDimensions.buttonIconSize.r,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(width: AppDimensions.spaceSm.w),
                Expanded(
                  child: Text(message, style: AppTextStyles.labelBadge),
                ),
                SizedBox(width: AppDimensions.spaceXs.w),
                InkWell(
                  onTap: messenger.hideCurrentSnackBar,
                  child: Icon(
                    Icons.close_rounded,
                    size: 18.r,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
  }

  static void showError(BuildContext context, String message) =>
      show(context, message: message, type: AppSnackBarType.error);

  static void showSuccess(BuildContext context, String message) =>
      show(context, message: message, type: AppSnackBarType.success);

  static void showInfo(BuildContext context, String message) =>
      show(context, message: message, type: AppSnackBarType.info);

  static void showWarning(BuildContext context, String message) =>
      show(context, message: message, type: AppSnackBarType.warning);
}
