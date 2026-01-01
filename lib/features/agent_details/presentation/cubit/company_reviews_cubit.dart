import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/agents_details_repos.dart';
import '../../data/model/company_comments_response.dart';
import 'company_reviews_state.dart';

class CompanyReviewsCubit extends Cubit<CompanyReviewsState> {
  final AgentsDetailsRepository _repository;
  
  CompanyReviewsCubit(this._repository) : super(CompanyReviewsInitial());

  int _currentPage = 1;
  List<CompanyComment> _allComments = [];
  bool _hasMorePages = true;

  Future<void> loadComments({
    required int vendorId,
    bool refresh = false,
  }) async {
    if (refresh) {
      _currentPage = 1;
      _allComments.clear();
      _hasMorePages = true;
      emit(CompanyReviewsLoading());
    } else {
      if (!_hasMorePages) return;
      emit(CompanyReviewsLoadingMore(_allComments));
    }

    try {
      final result = await _repository.getCompanyComments(
        vendorId: vendorId,
        page: _currentPage,
      );

      result.when(
        success: (response) {
          if (refresh) {
            _allComments = response.data;
          } else {
            _allComments.addAll(response.data);
          }

          _hasMorePages = response.meta.hasNextPage;
          _currentPage++;

          emit(CompanyReviewsLoaded(
            comments: List.from(_allComments),
            meta: response.meta,
            hasMorePages: _hasMorePages,
          ));
        },
        failure: (exception) {
          if (refresh || _allComments.isEmpty) {
            emit(CompanyReviewsError(exception));
          } else {
            // Show error but keep existing data
            emit(CompanyReviewsLoaded(
              comments: List.from(_allComments),
              meta: null,
              hasMorePages: false,
              error: exception,
            ));
          }
        },
      );
    } catch (e) {
      if (refresh || _allComments.isEmpty) {
        emit(CompanyReviewsError(e.toString()));
      } else {
        emit(CompanyReviewsLoaded(
          comments: List.from(_allComments),
          meta: null,
          hasMorePages: false,
          error: e.toString(),
        ));
      }
    }
  }

  Future<void> addRating({
    required int companyId,
    required int starsCount,
    required String message,
  }) async {
    emit(CompanyReviewsSubmitting(List.from(_allComments)));

    try {
      final request = AddRatingRequest(
        starsCount: starsCount,
        companyId: companyId,
        message: message,
      );

      final result = await _repository.addRatingToVendor(request: request);

      result.when(
        success: (response) {
          if (response.isSuccess) {
            emit(CompanyReviewsSubmitted(
              comments: List.from(_allComments),
              successMessage: response.message,
            ));
            // Refresh comments after successful submission
            loadComments(vendorId: companyId, refresh: true);
          } else {
            emit(CompanyReviewsLoaded(
              comments: List.from(_allComments),
              meta: null,
              hasMorePages: _hasMorePages,
              error: response.message,
            ));
          }
        },
        failure: (exception) {
          emit(CompanyReviewsLoaded(
            comments: List.from(_allComments),
            meta: null,
            hasMorePages: _hasMorePages,
            error: exception.message,
          ));
        },
      );
    } catch (e) {
      emit(CompanyReviewsLoaded(
        comments: List.from(_allComments),
        meta: null,
        hasMorePages: _hasMorePages,
        error: e.toString(),
      ));
    }
  }

  void retry(int vendorId) {
    loadComments(vendorId: vendorId, refresh: true);
  }
}
