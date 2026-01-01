import '../../../../core/errors/api_exception.dart';
import '../../data/model/company_property_response.dart';

abstract class CompanyPropertiesState {}

class CompanyPropertiesInitial extends CompanyPropertiesState {}

class CompanyPropertiesLoading extends CompanyPropertiesState {}

class CompanyPropertiesLoaded extends CompanyPropertiesState {
  final List<CompanyProperty> properties;
  final PropertyMeta meta;

  CompanyPropertiesLoaded({
    required this.properties,
    required this.meta,
  });
}

class CompanyPropertiesError extends CompanyPropertiesState {
  final ApiException exception;

  CompanyPropertiesError(this.exception);
}
