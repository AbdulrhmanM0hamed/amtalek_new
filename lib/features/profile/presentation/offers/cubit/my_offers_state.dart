import 'package:amtalek_new/core/errors/api_exception.dart';

import '../../../data/models/offer_model.dart';
import '../../../data/models/pagination_meta.dart';

abstract class MyOffersState {
  const MyOffersState();
}

class MyOffersInitial extends MyOffersState {
  const MyOffersInitial();
}

class MyOffersLoading extends MyOffersState {
  const MyOffersLoading();
}

class MyOffersSuccess extends MyOffersState {
  final List<OfferModel> offers;
  final PaginationMeta meta;
  final bool isLoadingMore;

  const MyOffersSuccess({
    required this.offers,
    required this.meta,
    this.isLoadingMore = false,
  });

  MyOffersSuccess copyWith({
    List<OfferModel>? offers,
    PaginationMeta? meta,
    bool? isLoadingMore,
  }) {
    return MyOffersSuccess(
      offers: offers ?? this.offers,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class MyOffersError extends MyOffersState {
  final ApiException exception;

  const MyOffersError(this.exception);
}
