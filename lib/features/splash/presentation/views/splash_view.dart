import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/splash_destination.dart';
import '../manager/splash_bloc.dart';
import '../manager/splash_state.dart';
import '../widgets/splash_brand_content.dart';

/// Full-bleed startup splash screen navigating dynamically once checks complete.
class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state is SplashNavigate) {
          final route = switch (state.destination) {
            SplashDestination.onboard => AppRoutes.onboard,
            SplashDestination.login => AppRoutes.login,
            SplashDestination.home => AppRoutes.home,
          };
          context.go(route);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(AppAssets.splashBackground, fit: BoxFit.cover),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.screenHorizontalPadding.w,
                      vertical: AppDimensions.spaceLg.h,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight:
                            constraints.maxHeight -
                            (AppDimensions.spaceLg.h * 2),
                      ),
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.only(
                            bottom: AppDimensions.spaceXl.h,
                          ),
                          child: const SplashBrandContent(),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
