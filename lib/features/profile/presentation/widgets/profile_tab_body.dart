import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/widgets/app_snack_bar.dart';
import '../../../auth/presentation/manager/auth_bloc.dart';
import '../../../auth/presentation/manager/auth_event.dart';
import '../../../auth/presentation/manager/auth_state.dart';
import '../manager/profile/profile_bloc.dart';
import 'profile_content.dart';
import 'profile_error_view.dart';
import 'profile_loading_view.dart';

/// Profile UI connected to [ProfileBloc] and [AuthBloc].
class ProfileTabBody extends StatelessWidget {
  const ProfileTabBody({
    super.key,
    this.onMessageVenueTap,
    this.onEditTap,
    this.onSavedPitchesTap,
    this.onSignOutTap,
  });

  final VoidCallback? onMessageVenueTap;
  final VoidCallback? onEditTap;
  final VoidCallback? onSavedPitchesTap;
  final VoidCallback? onSignOutTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final resolvedEditTap =
        onEditTap ??
        () => AppSnackBar.showInfo(context, l10n.profileEditComingSoon);
    final resolvedSavedPitchesTap =
        onSavedPitchesTap ??
        () => AppSnackBar.showInfo(context, l10n.profileSavedPitchesInfo);
    final resolvedMessageVenueTap =
        onMessageVenueTap ?? () => context.push(AppRoutes.chat);
    final resolvedSignOutTap =
        onSignOutTap ??
        () {
          final authBloc = context.read<AuthBloc>();
          if (authBloc.state is AuthInitialState) {
            authBloc.add(const AuthSignOutSubmitted());
          }
        };

    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          (previous is AuthLoadingState && current is AuthInitialState) ||
          current is AuthFailureState,
      listener: (context, state) {
        if (state is AuthInitialState) {
          context.go(AppRoutes.login);
          AppSnackBar.showInfo(context, l10n.profileSignedOutInfo);
        } else if (state is AuthFailureState) {
          AppSnackBar.showError(context, state.errorMessage);
        }
      },
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileInitialState || state is ProfileLoadingState) {
            return ProfileLoadingView(onEditTap: resolvedEditTap);
          }

          if (state is ProfileFailureState) {
            return ProfileErrorView(
              errorMessage: state.errorMessage,
              onEditTap: resolvedEditTap,
              onRetry: () =>
                  context.read<ProfileBloc>().add(const GetProfileEvent()),
            );
          }

          if (state is ProfileSuccessState) {
            return ProfileContent(
              profile: state.profile,
              onEditTap: resolvedEditTap,
              onMessageVenueTap: resolvedMessageVenueTap,
              onSavedPitchesTap: resolvedSavedPitchesTap,
              onSignOutTap: resolvedSignOutTap,
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
