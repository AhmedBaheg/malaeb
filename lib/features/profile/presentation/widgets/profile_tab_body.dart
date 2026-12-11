import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_snack_bar.dart';
import '../manager/profile_bloc.dart';
import '../manager/profile_state.dart';
import 'profile_action_tile.dart';
import 'profile_identity_card.dart';
import 'profile_stats_row.dart';
import 'profile_top_header.dart';
import 'profile_upcoming_booking_card.dart';

/// Shared player profile body rendered inside the Home Profile tab and ProfileView.
class ProfileTabBody extends StatelessWidget {
  const ProfileTabBody({super.key, this.onMessageVenueTap});

  final VoidCallback? onMessageVenueTap;

  void _handleSignOut(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    AppSnackBar.showInfo(context, l10n.profileSignedOutInfo);
    context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      bottom: false,
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading || state is ProfileInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          if (state is ProfileError) {
            return Center(child: Text(state.message));
          }
          final profile = (state as ProfileLoaded).profile;
          return Column(
            children: [
              ProfileTopHeader(
                onEditTap: () =>
                    AppSnackBar.showInfo(context, l10n.profileEditComingSoon),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.screenHorizontalPadding.w,
                    vertical: AppDimensions.spaceLg.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProfileIdentityCard(profile: profile),
                      SizedBox(height: AppDimensions.spaceLg.h),
                      ProfileStatsRow(
                        matchesCount: profile.matchesCount,
                        upcomingCount: profile.upcomingCount,
                        paymentMethodLabel: profile.paymentMethodLabel,
                      ),
                      if (profile.upcomingBooking != null) ...[
                        SizedBox(height: AppDimensions.spaceLg.h),
                        ProfileUpcomingBookingCard(
                          booking: profile.upcomingBooking!,
                          onMessageVenueTap:
                              onMessageVenueTap ??
                              () => context.push(AppRoutes.chat),
                        ),
                      ],
                      SizedBox(height: AppDimensions.spaceLg.h),
                      ProfileActionTile(
                        iconPath: AppAssets.heartIcon,
                        label: l10n.profileSavedPitches,
                        onTap: () => AppSnackBar.showInfo(
                          context,
                          l10n.profileSavedPitchesInfo,
                        ),
                      ),
                      SizedBox(height: AppDimensions.spaceXs.h),
                      ProfileActionTile(
                        iconPath: AppAssets.signOutIcon,
                        label: l10n.profileSignOut,
                        iconSize: AppDimensions.profileSignOutIconSize,
                        isDestructive: true,
                        onTap: () => _handleSignOut(context),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
