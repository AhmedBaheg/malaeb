import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../assets/app_assets.dart';
import '../constants/app_dimensions.dart';
import '../localization/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Shared stateless bottom navigation bar controlled via [currentIndex] and [onTap].
class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    this.onTap,
    required this.currentIndex,
  });

  final ValueChanged<int>? onTap;
  final int currentIndex;

  Widget _navIcon(String assetPath, int index) {
    final color = currentIndex == index
        ? AppColors.primary
        : AppColors.textMuted;
    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.spaceXxs.h),
      child: SvgPicture.asset(
        assetPath,
        width: AppDimensions.navIconSize.r,
        height: AppDimensions.navIconSize.r,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.only(top: AppDimensions.spaceXs.h),
      decoration: const BoxDecoration(
        color: AppColors.inputFill,
        border: Border(
          top: BorderSide(
            color: AppColors.inputBorder,
            width: AppDimensions.inputBorderWidth,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.inputFill,
        elevation: 0,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
        selectedLabelStyle: AppTextStyles.navLabelSelected,
        unselectedLabelStyle: AppTextStyles.navLabelUnselected,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        enableFeedback: false,
        items: [
          BottomNavigationBarItem(
            icon: _navIcon(AppAssets.navHomeIcon, 0),
            label: l10n.homeNavHome,
          ),
          BottomNavigationBarItem(
            icon: _navIcon(AppAssets.navChatIcon, 1),
            label: l10n.homeNavChat,
          ),
          BottomNavigationBarItem(
            icon: _navIcon(AppAssets.navProfileIcon, 2),
            label: l10n.homeNavProfile,
          ),
        ],
      ),
    );
  }
}
