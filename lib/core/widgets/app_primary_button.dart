import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Reusable primary filled button with optional directional SVG icon and loading state.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailingIconPath,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final String? trailingIconPath;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: AppColors.primary,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          minimumSize: Size(
            double.infinity,
            AppDimensions.primaryButtonMinHeight.h,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.buttonHorizontalPadding.w,
            vertical: AppDimensions.primaryButtonVerticalPadding.h,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd.r),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: AppDimensions.inputIconSize.r,
                height: AppDimensions.inputIconSize.r,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textPrimary,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      label,
                      style: AppTextStyles.button,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  if (trailingIconPath != null) ...[
                    SizedBox(width: AppDimensions.spaceXs.w),
                    SvgPicture.asset(
                      trailingIconPath!,
                      width: AppDimensions.buttonIconSize.r,
                      height: AppDimensions.buttonIconSize.r,
                      matchTextDirection: true,
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
