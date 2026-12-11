import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Centered brand emblem, title, localized tagline, and animated progress bar.
class SplashBrandContent extends StatelessWidget {
  const SplashBrandContent({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: AppDimensions.splashLogoBoxSize.r,
          height: AppDimensions.splashLogoBoxSize.r,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(
              AppDimensions.splashLogoRadius.r,
            ),
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            AppAssets.brandBallIcon,
            width: AppDimensions.splashLogoIconSize.r,
            height: AppDimensions.splashLogoIconSize.r,
          ),
        ),
        SizedBox(height: AppDimensions.spaceMd.h),
        Text(
          l10n.appName,
          style: AppTextStyles.splashTitle,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: AppDimensions.spaceXs.h),
        Text(
          l10n.splashTagline,
          style: AppTextStyles.splashTagline.copyWith(
            letterSpacing: isArabic ? 0.0 : 1.6,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: AppDimensions.splashBrandToProgressGap.h),
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.35, end: 1.0),
          duration: const Duration(seconds: 5),
          curve: Curves.easeInOut,
          builder: (context, progress, _) {
            return Container(
              width: AppDimensions.splashProgressWidth.w,
              height: AppDimensions.splashProgressHeight.h,
              decoration: BoxDecoration(
                color: AppColors.splashTrack,
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
              ),
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.splashProgress,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusFull.r,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
