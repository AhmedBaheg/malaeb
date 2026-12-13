import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../manager/home_bloc/home_bloc.dart';
import '../manager/home_bloc/home_event.dart';
import '../manager/home_bloc/home_state.dart';
import '../manager/hot_offer_bloc/hot_offer_bloc.dart';
import '../manager/hot_offer_bloc/hot_offer_event.dart';
import '../manager/hot_offer_bloc/hot_offer_state.dart';
import 'browse_pitches_section.dart';
import 'home_loading_shimmer.dart';
import 'home_top_header.dart';
import 'hot_offers_section.dart';

class HomeTabBody extends StatefulWidget {
  const HomeTabBody({super.key, required this.onProfileTap});

  final VoidCallback onProfileTap;

  @override
  State<HomeTabBody> createState() => _HomeTabBodyState();
}

class _HomeTabBodyState extends State<HomeTabBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final homeBloc = context.read<HomeBloc>();
      if (homeBloc.state is HomeInitialState) {
        homeBloc.add(const HomeStarted());
      }

      final hotOfferBloc = context.read<HotOfferBloc>();
      if (hotOfferBloc.state is HotOfferInitial) {
        hotOfferBloc.add(const HotOffersStarted());
      }
    });
  }

  Widget _buildHomeError(BuildContext context, HomeErrorState state) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.spaceMd.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              state.message,
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.spaceXs.h),
            IconButton(
              onPressed: () => context.read<HomeBloc>().add(
                HomeStarted(category: state.category),
              ),
              icon: const Icon(
                Icons.refresh_rounded,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      bottom: false,
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, homeState) {
          return BlocBuilder<HotOfferBloc, HotOfferState>(
            builder: (context, offerState) {
              final isPitchesRequestPending =
                  homeState is HomeInitialState || homeState is HomeLoadingState;
              final isOffersRequestPending =
                  offerState is HotOfferInitial || offerState is HotOfferLoading;

              // The full-page skeleton remains visible until both initial API
              // requests have completed (successfully or with an error).
              // No timer or artificial delay controls this transition.
              if (isPitchesRequestPending || isOffersRequestPending) {
                return const HomeLoadingShimmer();
              }

              if (homeState is HomeErrorState) {
                return _buildHomeError(context, homeState);
              }

              final loaded = homeState as HomeLoadedState;

              return Column(
                children: [
                  HomeTopHeader(
                    brandTitle: l10n.appName,
                    cityLabel: l10n.homeDefaultCity,
                    onProfileTap: widget.onProfileTap,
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
                            onBookDealTap: (offer) => context.push(
                              AppRoutes.bookDeal,
                              extra: offer,
                            ),
                          ),
                          SizedBox(height: AppDimensions.spaceLg.h),
                          BrowsePitchesSection(
                            totalPitchesCount: loaded.totalCount,
                            selectedCategory: loaded.selectedCategory,
                            pitches: loaded.filteredPitches,
                            isLoading: loaded.isLoadingCategory,
                            onCategorySelected: (category) => context
                                .read<HomeBloc>()
                                .add(HomeCategorySelected(category)),
                            onPitchTap: (pitch) => context.push(
                              '${AppRoutes.pitchDetails}/${pitch.id}',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
