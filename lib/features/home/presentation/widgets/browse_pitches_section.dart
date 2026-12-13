import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/pitch_category.dart';
import '../../domain/entities/pitch_entity.dart';
import 'pitch_card.dart';
import 'pitch_category_chips.dart';
import 'pitch_list_shimmer.dart';

/// Displays the Browse Pitches header, filter chips, and pitch cards list.
class BrowsePitchesSection extends StatelessWidget {
  const BrowsePitchesSection({
    super.key,
    required this.totalPitchesCount,
    required this.selectedCategory,
    required this.pitches,
    required this.onCategorySelected,
    required this.onPitchTap,
    this.isLoading = false,
  });

  final int totalPitchesCount;
  final PitchCategory selectedCategory;
  final List<PitchEntity> pitches;
  final ValueChanged<PitchCategory> onCategorySelected;
  final ValueChanged<PitchEntity> onPitchTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text(
                l10n.homeBrowsePitchesTitle,
                style: AppTextStyles.brandTitleDark,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (!isLoading) ...[
              SizedBox(width: AppDimensions.spaceXs.w),
              Text(
                l10n.homePitchesCount(totalPitchesCount),
                style: AppTextStyles.labelMuted,
              ),
            ],
          ],
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        PitchCategoryChips(
          selectedCategory: selectedCategory,
          onCategorySelected: onCategorySelected,
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        if (isLoading)
          const PitchListShimmer()
        else if (pitches.isEmpty)
          _buildEmptyState(l10n.homeNoPitchesFound)
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: pitches.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: AppDimensions.spaceSm.h),
            itemBuilder: (context, index) {
              final pitch = pitches[index];
              return PitchCard(pitch: pitch, onTap: () => onPitchTap(pitch));
            },
          ),
      ],
    );
  }

  Widget _buildEmptyState(String message) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceMd.r),
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
        border: Border.all(
          color: AppColors.inputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      child: Text(
        message,
        style: AppTextStyles.bodyMedium,
        textAlign: TextAlign.center,
      ),
    );
  }
}
