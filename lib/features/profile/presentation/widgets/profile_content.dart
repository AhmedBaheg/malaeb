import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/profile_entity.dart';
import 'profile_action_tile.dart';
import 'profile_identity_card.dart';
import 'profile_stats_row.dart';
import 'profile_top_header.dart';
import 'profile_upcoming_booking_card.dart';

/// Scrollable profile content displaying identity, stats, upcoming booking, and actions.
class ProfileContent extends StatelessWidget {
  const ProfileContent({
    super.key,
    required this.profile,
    required this.onEditTap,
    required this.onMessageVenueTap,
    required this.onSavedPitchesTap,
    required this.onSignOutTap,
  });

  final ProfileEntity profile;
  final VoidCallback onEditTap;
  final VoidCallback onMessageVenueTap;
  final VoidCallback onSavedPitchesTap;
  final VoidCallback onSignOutTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final upcomingBooking = profile.upcomingBookings.isEmpty
        ? null
        : profile.upcomingBookings.first;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          ProfileTopHeader(onEditTap: onEditTap),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.screenHorizontalPadding.w,
                vertical: AppDimensions.spaceLg.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileIdentityCard(
                    fullName: profile.user.name,
                    phoneNumber: profile.user.phone,
                  ),
                  SizedBox(height: AppDimensions.spaceLg.h),
                  ProfileStatsRow(
                    matchesCount: profile.stats.matchesPlayed.toString(),
                    upcomingCount: profile.stats.upcomingBookings.toString(),
                    paymentMethodLabel: profile.stats.preferredPayment,
                  ),
                  if (upcomingBooking != null) ...[
                    SizedBox(height: AppDimensions.spaceLg.h),
                    Text(
                      l10n.profileUpcomingBookingTitle,
                      style: AppTextStyles.brandTitleDark,
                    ),
                    SizedBox(height: AppDimensions.spaceSm.h),
                    ProfileUpcomingBookingCard(
                      booking: upcomingBooking,
                      onMessageVenueTap: onMessageVenueTap,
                    ),
                  ],
                  SizedBox(height: AppDimensions.spaceLg.h),
                  ProfileActionTile(
                    iconPath: AppAssets.heartIcon,
                    label: l10n.profileSavedPitches,
                    onTap: onSavedPitchesTap,
                  ),
                  SizedBox(height: AppDimensions.spaceXs.h),
                  ProfileActionTile(
                    iconPath: AppAssets.signOutIcon,
                    label: l10n.profileSignOut,
                    iconSize: AppDimensions.profileSignOutIconSize,
                    isDestructive: true,
                    onTap: onSignOutTap,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
