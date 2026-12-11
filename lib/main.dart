import 'package:flutter/material.dart';
import 'package:malaeb/core/di/injection.dart';

import 'core/localization/generated/app_localizations.dart';
import 'core/responsive/screen_util_config.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  runApp(const MalaebApp());
}

class MalaebApp extends StatelessWidget {
  const MalaebApp({super.key, this.locale});

  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilConfig(
      builder: (context) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
