import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';

import '../../../../core/constants/app_dimensions.dart';
import 'hot_offer_card.dart';

/// Horizontal [PageView] track spotlighting the active offer card over neighbors.
class HotOffersBannerTrack extends StatelessWidget {
  const HotOffersBannerTrack({
    super.key,
    required this.controller,
    required this.offers,
    required this.currentIndex,
    required this.bookDealLabel,
    required this.onPageChanged,
    required this.onBookDealTap,
  });

  final PageController controller;
  final List<HotOfferEntity> offers;
  final int currentIndex;
  final String bookDealLabel;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<HotOfferEntity> onBookDealTap;

  double _pageDistance(int index) {
    final ready = controller.hasClients && controller.position.haveDimensions;
    final page = ready
        ? (controller.page ?? currentIndex.toDouble())
        : currentIndex.toDouble();
    return (page - index).abs().clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final hasMultiple = offers.length > 1;
    return SizedBox(
      height: AppDimensions.offerBannerHeight.h,
      child: PageView.builder(
        controller: controller,
        clipBehavior: Clip.none,
        itemCount: offers.length,
        onPageChanged: onPageChanged,
        itemBuilder: (context, index) => AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            final d = _pageDistance(index);
            final scale = hasMultiple ? 1.0 - (d * 0.12) : 1.0;
            final opacity = hasMultiple ? 1.0 - (d * 0.28) : 1.0;
            return Transform.scale(
              scale: scale,
              child: Opacity(opacity: opacity, child: child),
            );
          },
          child: Padding(
            padding: EdgeInsets.only(bottom: AppDimensions.spaceSm.h),
            child: HotOfferCard(
              offer: offers[index],
              bookDealLabel: bookDealLabel,
              isFocused: index == currentIndex,
              onBookDealTap: () => onBookDealTap(offers[index]),
            ),
          ),
        ),
      ),
    );
  }
}
