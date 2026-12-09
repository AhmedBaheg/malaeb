import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Displays the bold auth screen title and descriptive subtitle.
class AuthHeadingSection extends StatelessWidget {
  const AuthHeadingSection({
    super.key,
    required this.title,
    required this.subtitle,
    this.topPadding = 0,
  });

  final String title;
  final String subtitle;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: topPadding.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.headingLarge),
          SizedBox(height: AppDimensions.spaceXxs.h),
          Text(subtitle, style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}
