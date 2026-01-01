import 'package:equatable/equatable.dart';

abstract class WishlistState extends Equatable {
  const WishlistState();

  @override
  List<Object?> get props => [];
}

class WishlistInitial extends WishlistState {}

class WishlistToggling extends WishlistState {
  final int propertyId;

  const WishlistToggling(this.propertyId);

  @override
  List<Object?> get props => [propertyId];
}

class WishlistAdded extends WishlistState {
  final int propertyId;
  final String message;

  const WishlistAdded({required this.propertyId, required this.message});

  @override
  List<Object?> get props => [propertyId, message];
}

class WishlistRemoved extends WishlistState {
  final int propertyId;
  final String message;

  const WishlistRemoved({required this.propertyId, required this.message});

  @override
  List<Object?> get props => [propertyId, message];
}

class WishlistError extends WishlistState {
  final int propertyId;
  final String message;

  const WishlistError({required this.propertyId, required this.message});

  @override
  List<Object?> get props => [propertyId, message];
}

/// State for syncing guest favorites to server
class WishlistSyncing extends WishlistState {
  final int totalCount;

  const WishlistSyncing({required this.totalCount});

  @override
  List<Object?> get props => [totalCount];
}

/// State when sync is complete
class WishlistSyncComplete extends WishlistState {
  final int successCount;
  final int failCount;

  const WishlistSyncComplete({
    required this.successCount,
    required this.failCount,
  });

  @override
  List<Object?> get props => [successCount, failCount];
}
