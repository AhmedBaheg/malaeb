import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/pitch_category.dart';
import '../../domain/entities/pitch_entity.dart';
import 'pitch_card.dart';
import 'pitch_category_chips.dart';

/// Displays the Browse Pitches header, filter chips, and pitch cards list.
class BrowsePitchesSection extends StatelessWidget {
  const BrowsePitchesSection({
    super.key,
    required this.totalPitchesCount,
    required this.selectedCategory,
    required this.pitches,
    required this.onCategorySelected,
    required this.onPitchTap,
  });

  final int totalPitchesCount;
  final PitchCategory selectedCategory;
  final List<PitchEntity> pitches;
  final ValueChanged<PitchCategory> onCategorySelected;
  final ValueChanged<PitchEntity> onPitchTap;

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
            SizedBox(width: AppDimensions.spaceXs.w),
            Text(
              l10n.homePitchesCount(totalPitchesCount),
              style: AppTextStyles.labelMuted,
            ),
          ],
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        PitchCategoryChips(
          selectedCategory: selectedCategory,
          onCategorySelected: onCategorySelected,
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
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
}
