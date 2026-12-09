import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Renders the warm dark surface and vertical WCAG AA contrast scrim.
class OnboardScrimBackground extends StatelessWidget {
  const OnboardScrimBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(color: AppColors.background),
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: AppColors.heroScrimGradient),
      ),
    );
  }
}

