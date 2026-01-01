import 'package:equatable/equatable.dart';
import '../../../../core/errors/api_exception.dart';
import '../../data/models/agents.dart';
import '../../data/models/agents_response.dart';

abstract class AgentsState extends Equatable {
  const AgentsState();

  @override
  List<Object?> get props => [];
}

class AgentsInitial extends AgentsState {}

class AgentsLoading extends AgentsState {}

class AgentsLoadingMore extends AgentsState {
  final List<Agent> currentAgents;

  const AgentsLoadingMore(this.currentAgents);

  @override
  List<Object?> get props => [currentAgents];
}

class AgentsLoaded extends AgentsState {
  final List<Agent> agents;
  final PaginationMeta meta;
  final bool hasMore;

  const AgentsLoaded({
    required this.agents,
    required this.meta,
    required this.hasMore,
  });

  @override
  List<Object?> get props => [agents, meta, hasMore];

  AgentsLoaded copyWith({
    List<Agent>? agents,
    PaginationMeta? meta,
    bool? hasMore,
  }) {
    return AgentsLoaded(
      agents: agents ?? this.agents,
      meta: meta ?? this.meta,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

class AgentsError extends AgentsState {
  final ApiException exception;

  const AgentsError(this.exception);

  @override
  List<Object?> get props => [exception];
}
