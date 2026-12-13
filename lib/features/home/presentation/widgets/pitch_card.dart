import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:malaeb/features/home/domain/entities/pitch_category.dart';
import 'package:malaeb/features/home/domain/entities/pitch_entity.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Card displaying pitch turf preview, badge, hourly price, and next slot.
class PitchCard extends StatelessWidget {
  const PitchCard({super.key, required this.pitch, required this.onTap});

  final PitchEntity pitch;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final categoryLabel = pitch.category == PitchCategory.outdoor
        ? l10n.homeOutdoorTag
        : l10n.homeIndoorTag;

    return Material(
      color: AppColors.inputFill,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
        side: const BorderSide(
          color: AppColors.inputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                _buildCoverImage(),
                PositionedDirectional(
                  top: AppDimensions.spaceSm.h,
                  start: AppDimensions.spaceSm.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.offerBadgeHorizontalPadding.w,
                      vertical: AppDimensions.badgeVerticalPadding.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.badgeGreen,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusFull.r,
                      ),
                    ),
                    child: Text(
                      '$categoryLabel • ${pitch.size}',
                      style: AppTextStyles.labelBadge,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(AppDimensions.spaceMd.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(pitch.name, style: AppTextStyles.cardTitle),
                            Text(
                              '${pitch.location} • ${pitch.distanceKm} km',
                              style: AppTextStyles.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: AppDimensions.spaceXs.w),
                      Text(
                        l10n.homePricePerHour(pitch.pricePerHour),
                        style: AppTextStyles.cardPrice,
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.spaceXs.h),
                  Container(
                    padding: EdgeInsets.only(top: AppDimensions.spaceXxs.h),
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(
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
                              SvgPicture.asset(
                                AppAssets.calendarCheckIcon,
                                width: AppDimensions.buttonIconSize.r,
                                height: AppDimensions.buttonIconSize.r,
                              ),
                              SizedBox(width: AppDimensions.spaceXxs.w),
                              Flexible(
                                child: Text(
                                  pitch.nextFreeSlot,
                                  style: AppTextStyles.labelGreen,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: AppDimensions.spaceXs.w),
                        Text(
                          pitch.paymentMethod,
                          style: AppTextStyles.labelMuted,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoverImage() {
    final placeholder = Container(
      width: double.infinity,
      height: AppDimensions.pitchImageHeight.h,
      color: AppColors.shimmerBase,
      alignment: Alignment.center,
      child: const Icon(Icons.stadium_outlined, color: AppColors.textMuted),
    );
    if (pitch.coverPhoto.startsWith('http://') ||
        pitch.coverPhoto.startsWith('https://')) {
      return Image.network(
        pitch.coverPhoto,
        width: double.infinity,
        height: AppDimensions.pitchImageHeight.h,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => placeholder,
      );
    }
    if (pitch.coverPhoto.isEmpty) return placeholder;
    return Image.asset(
      pitch.coverPhoto,
      width: double.infinity,
      height: AppDimensions.pitchImageHeight.h,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => placeholder,
    );
  }
}
