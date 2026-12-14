import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'profile_top_header.dart';

/// Error view displayed when loading profile details fails.
class ProfileErrorView extends StatelessWidget {
  const ProfileErrorView({
    super.key,
    required this.errorMessage,
    required this.onRetry,
    this.onEditTap,
  });

  final String errorMessage;
  final VoidCallback onRetry;
  final VoidCallback? onEditTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          ProfileTopHeader(onEditTap: onEditTap),
          Expanded(
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(AppDimensions.spaceLg.r),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      color: AppColors.textMuted,
                      size: AppDimensions.spaceXl.r,
                    ),
                    SizedBox(height: AppDimensions.spaceSm.h),
                    Text(
                      errorMessage,
                      style: AppTextStyles.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppDimensions.spaceSm.h),
                    IconButton(
                      onPressed: onRetry,
                      icon: const Icon(
                        Icons.refresh_rounded,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
