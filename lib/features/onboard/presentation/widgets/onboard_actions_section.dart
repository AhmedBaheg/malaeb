import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_secondary_button.dart';

/// Stacked primary and secondary call-to-action buttons for onboarding.
class OnboardActionsSection extends StatelessWidget {
  const OnboardActionsSection({
    super.key,
    required this.getStartedLabel,
    required this.existingAccountLabel,
    required this.onGetStartedPressed,
    required this.onExistingAccountPressed,
  });

  final String getStartedLabel;
  final String existingAccountLabel;
  final VoidCallback onGetStartedPressed;
  final VoidCallback onExistingAccountPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppPrimaryButton(
          label: getStartedLabel,
          trailingIconPath: AppAssets.arrowRightIcon,
          onPressed: onGetStartedPressed,
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        AppSecondaryButton(
          label: existingAccountLabel,
          onPressed: onExistingAccountPressed,
        ),
      ],
    );
  }
}

