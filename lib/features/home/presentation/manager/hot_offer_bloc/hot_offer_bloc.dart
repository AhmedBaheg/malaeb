import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';
import 'package:malaeb/features/home/domain/use_cases/get_feature_offer_use_case.dart';

import 'hot_offer_event.dart';
import 'hot_offer_state.dart';

@injectable
class HotOfferBloc extends Bloc<HotOfferEvent, HotOfferState> {
  final GetFeatureOfferUseCase _getFeatureOfferUseCase;

  HotOfferBloc({required GetFeatureOfferUseCase getFeatureOfferUseCase})
      : _getFeatureOfferUseCase = getFeatureOfferUseCase,
        super(const HotOfferInitial()) {
    on<HotOffersStarted>(_onStarted);
  }

  Future<void> _onStarted(
    HotOffersStarted event,
    Emitter<HotOfferState> emit,
  ) async {
    emit(const HotOfferLoading());

    final result = await _getFeatureOfferUseCase();

    if (emit.isDone) return;

    if (result is Success<List<HotOfferEntity>>) {
      emit(HotOfferLoaded(offers: result.data));
    } else if (result is Failure<List<HotOfferEntity>>) {
      emit(HotOfferError(errorMessage: result.errorMessage));
    }
  }
}
