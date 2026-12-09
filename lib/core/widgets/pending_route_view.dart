import 'package:flutter/material.dart';

import '../localization/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Fallback placeholder screen for routes or tabs belonging to upcoming features.
class PendingRouteView extends StatelessWidget {
  const PendingRouteView({super.key, this.showAppBar = true});

  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: showAppBar
          ? AppColors.background
          : AppColors.lightBackground,
      appBar: showAppBar ? AppBar() : null,
      body: Center(
        child: Text(
          l10n.routeNotImplemented,
          style: showAppBar
              ? AppTextStyles.bodyLarge
              : AppTextStyles.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
