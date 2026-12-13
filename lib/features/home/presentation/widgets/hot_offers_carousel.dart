import 'dart:async';

import 'package:flutter/material.dart';
import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';

import 'hot_offer_banner_indicators.dart';
import 'hot_offers_banner_track.dart';

/// Auto-sliding banner carousel spotlighting the active [HotOfferEntity] with indicator dots.
class HotOffersCarousel extends StatefulWidget {
  const HotOffersCarousel({
    super.key,
    required this.offers,
    required this.bookDealLabel,
    required this.onBookDealTap,
  });

  final List<HotOfferEntity> offers;
  final String bookDealLabel;
  final ValueChanged<HotOfferEntity> onBookDealTap;

  @override
  State<HotOffersCarousel> createState() => _HotOffersCarouselState();
}

class _HotOffersCarouselState extends State<HotOffersCarousel> {
  late PageController _pageController = _createController();
  Timer? _autoScrollTimer;
  int _currentIndex = 0;

  PageController _createController() =>
      PageController(viewportFraction: widget.offers.length > 1 ? 0.84 : 1.0);

  @override
  void initState() {
    super.initState();
    _restartAutoScroll();
  }

  @override
  void didUpdateWidget(covariant HotOffersCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.offers.length == widget.offers.length) return;
    _pageController.dispose();
    _currentIndex = 0;
    _pageController = _createController();
    _restartAutoScroll();
  }

  void _animateToPage(int index) {
    if (!mounted || !_pageController.hasClients) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  void _restartAutoScroll() {
    _autoScrollTimer?.cancel();
    if (widget.offers.length <= 1) return;
    _autoScrollTimer = Timer.periodic(
      const Duration(seconds: 4),
      (_) => _animateToPage((_currentIndex + 1) % widget.offers.length),
    );
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        HotOffersBannerTrack(
          controller: _pageController,
          offers: widget.offers,
          currentIndex: _currentIndex,
          bookDealLabel: widget.bookDealLabel,
          onPageChanged: (i) {
            setState(() => _currentIndex = i);
            _restartAutoScroll();
          },
          onBookDealTap: widget.onBookDealTap,
        ),
        HotOfferBannerIndicators(
          count: widget.offers.length,
          activeIndex: _currentIndex,
          onSelect: _animateToPage,
        ),
      ],
    );
  }
}
