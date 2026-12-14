import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Card displaying the player's avatar initials, full name, and phone number.
class ProfileIdentityCard extends StatelessWidget {
  const ProfileIdentityCard({
    super.key,
    required this.fullName,
    required this.phoneNumber,
  });

  final String fullName;
  final String phoneNumber;

  String get _initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => String.fromCharCode(part.runes.first).toUpperCase())
        .toList();
    if (parts.isEmpty) return '';
    final isRtlText = RegExp(r'[\u0600-\u06FF]').hasMatch(parts.first);
    return parts.join(isRtlText ? ' ' : '');
  }

  @override
  Widget build(BuildContext context) {
    final initials = _initials;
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: AppDimensions.profileAvatarSize.r,
            height: AppDimensions.profileAvatarSize.r,
            decoration: BoxDecoration(
              color: AppColors.inputFill,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary,
                width: AppDimensions.profileAvatarBorderWidth,
              ),
            ),
            alignment: Alignment.center,
            child: initials.isEmpty
                ? Icon(
                    Icons.person_outline_rounded,
                    color: AppColors.primary,
                    size: AppDimensions.spaceLg.r,
                  )
                : Text(
                    initials,
                    style: AppTextStyles.headingLarge.copyWith(
                      color: AppColors.primary,
                      height: 1.0,
                    ),
                  ),
          ),
          SizedBox(width: AppDimensions.spaceMd.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  fullName,
                  style: AppTextStyles.bookingTotalPrice,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppDimensions.spaceXxs.h),
                Text(
                  phoneNumber,
                  style: AppTextStyles.monoMuted,
                  textDirection: TextDirection.ltr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
