import 'package:amtalek_new/core/errors/api_exception.dart';

import '../../../data/models/offer_model.dart';
import '../../../data/models/pagination_meta.dart';

abstract class ReceivedOffersState {
  const ReceivedOffersState();
}

class ReceivedOffersInitial extends ReceivedOffersState {
  const ReceivedOffersInitial();
}

class ReceivedOffersLoading extends ReceivedOffersState {
  const ReceivedOffersLoading();
}

class ReceivedOffersSuccess extends ReceivedOffersState {
  final List<OfferModel> offers;
  final PaginationMeta meta;
  final bool isLoadingMore;

  const ReceivedOffersSuccess({
    required this.offers,
    required this.meta,
    this.isLoadingMore = false,
  });

  ReceivedOffersSuccess copyWith({
    List<OfferModel>? offers,
    PaginationMeta? meta,
    bool? isLoadingMore,
  }) {
    return ReceivedOffersSuccess(
      offers: offers ?? this.offers,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class ReceivedOffersError extends ReceivedOffersState {
  final ApiException exception;

  const ReceivedOffersError(this.exception);
}
