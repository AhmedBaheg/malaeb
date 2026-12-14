import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/manager/auth_bloc.dart';
import '../manager/profile/profile_bloc.dart';
import '../widgets/profile_tab_body.dart';

/// Root screen widget for the Player Profile view (standalone or Home tab).
class ProfileView extends StatelessWidget {
  const ProfileView({
    super.key,
    this.onMessageVenueTap,
    this.onEditTap,
    this.onSavedPitchesTap,
    this.onSignOutTap,
    this.useScaffold = true,
  });

  final VoidCallback? onMessageVenueTap;
  final VoidCallback? onEditTap;
  final VoidCallback? onSavedPitchesTap;
  final VoidCallback? onSignOutTap;
  final bool useScaffold;

  @override
  Widget build(BuildContext context) {
    final body = ProfileTabBody(
      onMessageVenueTap: onMessageVenueTap,
      onEditTap: onEditTap,
      onSavedPitchesTap: onSavedPitchesTap,
      onSignOutTap: onSignOutTap,
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => getIt<AuthBloc>()),
        BlocProvider<ProfileBloc>(
          create: (_) => getIt<ProfileBloc>()..add(const GetProfileEvent()),
        ),
      ],
      child: useScaffold
          ? Scaffold(backgroundColor: AppColors.lightBackground, body: body)
          : body,
    );
  }
}
