import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../manager/hot_offer_bloc/hot_offer_bloc.dart';
import '../manager/hot_offer_bloc/hot_offer_state.dart';
import 'hot_offers_carousel.dart';
import 'hot_offers_status_view.dart';

/// Displays the Hot Offers header and auto-sliding banner carousel from [HotOfferBloc].
class HotOffersSection extends StatelessWidget {
  const HotOffersSection({super.key, required this.onBookDealTap});

  final ValueChanged<HotOfferEntity> onBookDealTap;

  Widget _buildHeader(AppLocalizations l10n, int dealsCount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Expanded(
          child: Text(
            l10n.homeHotOffersTitle,
            style: AppTextStyles.brandTitleDark,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(width: AppDimensions.spaceXs.w),
        Text(l10n.homeDealsToday(dealsCount), style: AppTextStyles.linkSmall),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<HotOfferBloc, HotOfferState>(
      builder: (context, state) {
        if (state is HotOfferLoading || state is HotOfferInitial) {
          return const HotOffersStatusView.loading();
        }
        if (state is HotOfferError) {
          return HotOffersStatusView.error(errorMessage: state.errorMessage);
        }
        final offers = (state as HotOfferLoaded).offers;
        if (offers.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(l10n, offers.length),
            SizedBox(height: AppDimensions.spaceSm.h),
            HotOffersCarousel(
              offers: offers,
              bookDealLabel: l10n.homeBookDeal,
              onBookDealTap: onBookDealTap,
            ),
          ],
        );
      },
    );
  }
}
