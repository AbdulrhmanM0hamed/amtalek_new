import '../../../../core/errors/api_exception.dart';
import '../../data/model/company_property_response.dart';

abstract class CompanyAllPropertiesState {}

class CompanyAllPropertiesInitial extends CompanyAllPropertiesState {}

class CompanyAllPropertiesLoading extends CompanyAllPropertiesState {}

class CompanyAllPropertiesLoaded extends CompanyAllPropertiesState {
  final List<CompanyProperty> properties;
  final PropertyMeta meta;
  final bool isLoadingMore;

  CompanyAllPropertiesLoaded({
    required this.properties,
    required this.meta,
    this.isLoadingMore = false,
  });

  CompanyAllPropertiesLoaded copyWith({
    List<CompanyProperty>? properties,
    PropertyMeta? meta,
    bool? isLoadingMore,
  }) {
    return CompanyAllPropertiesLoaded(
      properties: properties ?? this.properties,
      meta: meta ?? this.meta,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class CompanyAllPropertiesError extends CompanyAllPropertiesState {
  final ApiException exception;

  CompanyAllPropertiesError(this.exception);
}
