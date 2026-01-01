import '../../data/model/company_comments_response.dart';

abstract class CompanyReviewsState {}

class CompanyReviewsInitial extends CompanyReviewsState {}

class CompanyReviewsLoading extends CompanyReviewsState {}

class CompanyReviewsLoadingMore extends CompanyReviewsState {
  final List<CompanyComment> currentComments;
  
  CompanyReviewsLoadingMore(this.currentComments);
}

class CompanyReviewsLoaded extends CompanyReviewsState {
  final List<CompanyComment> comments;
  final CommentMeta? meta;
  final bool hasMorePages;
  final dynamic error;

  CompanyReviewsLoaded({
    required this.comments,
    this.meta,
    required this.hasMorePages,
    this.error,
  });
}

class CompanyReviewsError extends CompanyReviewsState {
  final dynamic exception;

  CompanyReviewsError(this.exception);
}

class CompanyReviewsSubmitting extends CompanyReviewsState {
  final List<CompanyComment> currentComments;

  CompanyReviewsSubmitting(this.currentComments);
}

class CompanyReviewsSubmitted extends CompanyReviewsState {
  final List<CompanyComment> comments;
  final String successMessage;

  CompanyReviewsSubmitted({
    required this.comments,
    required this.successMessage,
  });
}
