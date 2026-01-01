import 'package:equatable/equatable.dart';

abstract class ProjectWishlistState extends Equatable {
  const ProjectWishlistState();

  @override
  List<Object?> get props => [];
}

class ProjectWishlistInitial extends ProjectWishlistState {}

class ProjectWishlistToggling extends ProjectWishlistState {
  final int projectId;

  const ProjectWishlistToggling(this.projectId);

  @override
  List<Object?> get props => [projectId];
}

class ProjectWishlistAdded extends ProjectWishlistState {
  final int projectId;
  final String message;

  const ProjectWishlistAdded({required this.projectId, required this.message});

  @override
  List<Object?> get props => [projectId, message];
}

class ProjectWishlistRemoved extends ProjectWishlistState {
  final int projectId;
  final String message;

  const ProjectWishlistRemoved({required this.projectId, required this.message});

  @override
  List<Object?> get props => [projectId, message];
}

class ProjectWishlistError extends ProjectWishlistState {
  final int projectId;
  final String message;

  const ProjectWishlistError({required this.projectId, required this.message});

  @override
  List<Object?> get props => [projectId, message];
}

/// State for syncing guest favorites to server
class ProjectWishlistSyncing extends ProjectWishlistState {
  final int totalCount;

  const ProjectWishlistSyncing({required this.totalCount});

  @override
  List<Object?> get props => [totalCount];
}

/// State when sync is complete
class ProjectWishlistSyncComplete extends ProjectWishlistState {
  final int successCount;
  final int failCount;

  const ProjectWishlistSyncComplete({
    required this.successCount,
    required this.failCount,
  });

  @override
  List<Object?> get props => [successCount, failCount];
}
