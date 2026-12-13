/// Base event class for [HotOfferBloc].
sealed class HotOfferEvent {
  const HotOfferEvent();
}

/// Requests loading featured hot offer banners from the repository.
final class HotOffersStarted extends HotOfferEvent {
  const HotOffersStarted();
}
