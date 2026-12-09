import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top header for the player profile screen with an edit trigger button.
class ProfileTopHeader extends StatelessWidget {
  const ProfileTopHeader({super.key, required this.onEditTap});

  final VoidCallback onEditTap;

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
          Flexible(
            child: Text(
              l10n.profileTitle,
              style: AppTextStyles.brandTitleDark,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: AppDimensions.spaceXs.w),
          InkWell(
            onTap: onEditTap,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
            child: Container(
              width: AppDimensions.backButtonSize.r,
              height: AppDimensions.backButtonSize.r,
              decoration: const BoxDecoration(
                color: AppColors.chatIconBackground,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.edit_outlined,
                size: AppDimensions.inputIconSize.r,
                color: AppColors.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
