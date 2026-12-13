import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';

/// Base state class for [HotOfferBloc].
sealed class HotOfferState {
  const HotOfferState();
}

/// Initial state before hot offer loading begins.
final class HotOfferInitial extends HotOfferState {
  const HotOfferInitial();
}

/// Loading state while fetching promotional offer banners.
final class HotOfferLoading extends HotOfferState {
  const HotOfferLoading();
}

/// Loaded state carrying the available [offers] banners.
final class HotOfferLoaded extends HotOfferState {
  const HotOfferLoaded({required this.offers});

  final List<HotOfferEntity> offers;
}

/// Error state when loading hot offers fails.
final class HotOfferError extends HotOfferState {
  const HotOfferError({required this.errorMessage});

  final String errorMessage;
}
