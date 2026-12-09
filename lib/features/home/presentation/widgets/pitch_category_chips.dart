import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/pitch_category.dart';

/// Toggleable Outdoor and Indoor pitch category filter chips.
class PitchCategoryChips extends StatelessWidget {
  const PitchCategoryChips({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final PitchCategory selectedCategory;
  final ValueChanged<PitchCategory> onCategorySelected;

  Widget _buildChip({
    required PitchCategory category,
    required String iconPath,
    required String label,
  }) {
    final isSelected = selectedCategory == category;
    final foreground = isSelected ? AppColors.textPrimary : AppColors.textDark;
    return Expanded(
      child: InkWell(
        onTap: () => onCategorySelected(category),
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
        child: Container(
          constraints: BoxConstraints(minHeight: AppDimensions.chipMinHeight.h),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.chipHorizontalPadding.w,
            vertical: AppDimensions.chipVerticalPadding.h,
          ),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.inputFill,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
            border: isSelected
                ? null
                : Border.all(
                    color: AppColors.inputBorder,
                    width: AppDimensions.inputBorderWidth,
                  ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                iconPath,
                width: AppDimensions.buttonIconSize.r,
                height: AppDimensions.buttonIconSize.r,
                colorFilter: ColorFilter.mode(foreground, BlendMode.srcIn),
              ),
              SizedBox(width: AppDimensions.spaceXxs.w),
              Flexible(
                child: Text(
                  label,
                  style: isSelected
                      ? AppTextStyles.labelBadge
                      : AppTextStyles.inputLabel,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        _buildChip(
          category: PitchCategory.outdoor,
          iconPath: AppAssets.sunIcon,
          label: l10n.homeOutdoorPitches,
        ),
        SizedBox(width: AppDimensions.spaceXs.w),
        _buildChip(
          category: PitchCategory.indoor,
          iconPath: AppAssets.indoorIcon,
          label: l10n.homeIndoorPitches,
        ),
      ],
    );
  }
}
