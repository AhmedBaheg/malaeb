import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/onboard_destination.dart';
import '../manager/onboard_bloc.dart';
import '../manager/onboard_event.dart';
import '../manager/onboard_state.dart';
import '../widgets/onboard_actions_section.dart';
import '../widgets/onboard_brand_header.dart';
import '../widgets/onboard_hero_copy.dart';
import '../widgets/onboard_scrim_background.dart';

/// Main onboarding view matching the Malaeb hero welcome screen.
class OnboardView extends StatelessWidget {
  const OnboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bloc = context.read<OnboardBloc>();

    return BlocListener<OnboardBloc, OnboardState>(
      listener: (context, state) {
        if (state is OnboardNavigate) {
          final route = switch (state.destination) {
            OnboardDestination.getStarted => AppRoutes.register,
            OnboardDestination.existingAccount => AppRoutes.login,
          };
          context.push(route);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            const Positioned.fill(child: OnboardScrimBackground()),
            SafeArea(
              minimum: EdgeInsets.only(
                top: AppDimensions.topHeaderPadding.h,
                bottom: AppDimensions.bottomSectionPadding.h,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.screenHorizontalPadding.w,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          OnboardBrandHeader(brandTitle: l10n.appName),
                          SizedBox(height: AppDimensions.spaceLg.h),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              OnboardHeroCopy(
                                badgeLabel: l10n.onboardBadge,
                                headline: l10n.onboardHeadline,
                                subtitle: l10n.onboardSubtitle,
                              ),
                              SizedBox(height: AppDimensions.spaceLg.h),
                              OnboardActionsSection(
                                getStartedLabel: l10n.onboardGetStarted,
                                existingAccountLabel:
                                    l10n.onboardAlreadyHaveAccount,
                                onGetStartedPressed: () =>
                                    bloc.add(const OnboardGetStartedPressed()),
                                onExistingAccountPressed: () => bloc.add(
                                  const OnboardExistingAccountPressed(),
                                ),
                              ),
                            ],
                          ),
                        ],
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
