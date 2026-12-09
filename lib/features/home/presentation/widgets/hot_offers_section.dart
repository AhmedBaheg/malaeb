import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/hot_offer.dart';
import 'hot_offer_card.dart';

/// Displays the Hot Offers section header and featured deal card.
class HotOffersSection extends StatelessWidget {
  const HotOffersSection({
    super.key,
    required this.dealsCount,
    required this.featuredOffer,
    required this.onBookDealTap,
  });

  final int dealsCount;
  final HotOffer featuredOffer;
  final VoidCallback onBookDealTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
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
            Text(
              l10n.homeDealsToday(dealsCount),
              style: AppTextStyles.linkSmall,
            ),
          ],
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        HotOfferCard(
          offer: featuredOffer,
          bookDealLabel: l10n.homeBookDeal,
          onBookDealTap: onBookDealTap,
        ),
      ],
    );
  }
}
