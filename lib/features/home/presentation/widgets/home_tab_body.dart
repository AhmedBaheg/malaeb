import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../manager/home_bloc.dart';
import '../manager/home_event.dart';
import '../manager/home_state.dart';
import 'browse_pitches_section.dart';
import 'home_loading_shimmer.dart';
import 'home_top_header.dart';
import 'hot_offers_section.dart';

/// Main Home tab content displaying the sticky header, hot offers, and pitches.
class HomeTabBody extends StatelessWidget {
  const HomeTabBody({super.key, required this.onProfileTap});

  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      bottom: false,
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading || state is HomeInitial) {
            return const HomeLoadingShimmer();
          }
          if (state is HomeError) {
            return Center(child: Text(state.message));
          }
          final loaded = state as HomeLoaded;
          return Column(
            children: [
              HomeTopHeader(
                brandTitle: l10n.appName,
                cityLabel: loaded.data.cityLabel,
                onProfileTap: onProfileTap,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    AppDimensions.screenHorizontalPadding.w,
                    AppDimensions.spaceMd.h,
                    AppDimensions.screenHorizontalPadding.w,
                    AppDimensions.spaceLg.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HotOffersSection(
                        dealsCount: loaded.data.dealsCount,
                        featuredOffer: loaded.data.featuredOffer,
                        onBookDealTap: () => context.push(AppRoutes.bookDeal),
                      ),
                      SizedBox(height: AppDimensions.spaceLg.h),
                      BrowsePitchesSection(
                        totalPitchesCount: loaded.data.pitches.length,
                        selectedCategory: loaded.selectedCategory,
                        pitches: loaded.filteredPitches,
                        onCategorySelected: (category) => context
                            .read<HomeBloc>()
                            .add(HomeCategorySelected(category)),
                        onPitchTap: (pitch) => context.push(
                          AppRoutes.pitchDetails,
                          extra: pitch,
                        ),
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
