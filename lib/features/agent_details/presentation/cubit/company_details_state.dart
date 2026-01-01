import 'package:equatable/equatable.dart';
import '../../../../core/errors/api_exception.dart';
import '../../../agents/data/models/agents.dart';

abstract class CompanyDetailsState extends Equatable {
  const CompanyDetailsState();

  @override
  List<Object?> get props => [];
}

class CompanyDetailsInitial extends CompanyDetailsState {}

class CompanyDetailsLoading extends CompanyDetailsState {}

class CompanyDetailsLoaded extends CompanyDetailsState {
  final Agent company;

  const CompanyDetailsLoaded(this.company);

  @override
  List<Object?> get props => [company];
}

class CompanyDetailsError extends CompanyDetailsState {
  final ApiException exception;

  const CompanyDetailsError(this.exception);

  @override
  List<Object?> get props => [exception];
}
