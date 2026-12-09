import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top chat header displaying coach/venue info, online status, and call CTA.
class ChatTopHeader extends StatelessWidget {
  const ChatTopHeader({
    super.key,
    required this.venueTitle,
    required this.isOnline,
    required this.onCallTap,
    this.onBackTap,
  });

  final String venueTitle;
  final bool isOnline;
  final VoidCallback onCallTap;
  final VoidCallback? onBackTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.screenHorizontalPadding.w,
        vertical: AppDimensions.headerVerticalPadding.h,
      ),
      decoration: const BoxDecoration(
        color: AppColors.lightBackground,
        border: Border(
          bottom: BorderSide(
            color: AppColors.inputBorder,
            width: AppDimensions.inputBorderWidth,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                if (onBackTap != null)
                  InkWell(
                    onTap: onBackTap,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusFull.r,
                    ),
                    child: Container(
                      width: AppDimensions.backButtonSize.r,
                      height: AppDimensions.backButtonSize.r,
                      decoration: BoxDecoration(
                        color: AppColors.inputFill,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.inputBorder,
                          width: AppDimensions.inputBorderWidth,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        AppAssets.arrowBackIcon,
                        width: AppDimensions.backIconSize.r,
                        height: AppDimensions.backIconSize.r,
                        matchTextDirection: true,
                      ),
                    ),
                  )
                else
                  Container(
                    width: AppDimensions.backButtonSize.r,
                    height: AppDimensions.backButtonSize.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.inputBorder,
                        width: AppDimensions.inputBorderWidth,
                      ),
                    ),
                  ),
                SizedBox(width: AppDimensions.spaceSm.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        venueTitle,
                        style: AppTextStyles.cardTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (isOnline)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: AppDimensions.chatStatusDotSize.r,
                              height: AppDimensions.chatStatusDotSize.r,
                              decoration: const BoxDecoration(
                                color: AppColors.badgeGreen,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: AppDimensions.spaceXxs.w),
                            Text(
                              l10n.chatActiveNow,
                              style: AppTextStyles.labelGreen,
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppDimensions.spaceXs.w),
          InkWell(
            onTap: onCallTap,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
            child: Container(
              width: AppDimensions.backButtonSize.r,
              height: AppDimensions.backButtonSize.r,
              decoration: const BoxDecoration(
                color: AppColors.chatIconBackground,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                AppAssets.callIcon,
                width: AppDimensions.buttonIconSize.r,
                height: AppDimensions.buttonIconSize.r,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
