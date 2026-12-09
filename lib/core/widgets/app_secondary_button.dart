import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_dimensions.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Reusable translucent glass secondary button with subtle border.
class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.glassFill,
          foregroundColor: AppColors.textPrimary,
          minimumSize: Size(
            double.infinity,
            AppDimensions.secondaryButtonMinHeight.h,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.buttonHorizontalPadding.w,
            vertical: AppDimensions.secondaryButtonVerticalPadding.h,
          ),
          side: const BorderSide(
            color: AppColors.glassBorder,
            width: AppDimensions.secondaryButtonBorderWidth,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd.r),
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.button,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
