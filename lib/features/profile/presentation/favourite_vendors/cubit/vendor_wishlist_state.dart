import 'package:equatable/equatable.dart';

abstract class VendorWishlistState extends Equatable {
  const VendorWishlistState();

  @override
  List<Object?> get props => [];
}

class VendorWishlistInitial extends VendorWishlistState {}

class VendorWishlistToggling extends VendorWishlistState {
  final int vendorId;

  const VendorWishlistToggling(this.vendorId);

  @override
  List<Object?> get props => [vendorId];
}

class VendorWishlistAdded extends VendorWishlistState {
  final int vendorId;
  final String message;

  const VendorWishlistAdded({required this.vendorId, required this.message});

  @override
  List<Object?> get props => [vendorId, message];
}

class VendorWishlistRemoved extends VendorWishlistState {
  final int vendorId;
  final String message;

  const VendorWishlistRemoved({required this.vendorId, required this.message});

  @override
  List<Object?> get props => [vendorId, message];
}

class VendorWishlistError extends VendorWishlistState {
  final int vendorId;
  final String message;

  const VendorWishlistError({required this.vendorId, required this.message});

  @override
  List<Object?> get props => [vendorId, message];
}

/// State for syncing guest favorites to server
class VendorWishlistSyncing extends VendorWishlistState {
  final int totalCount;

  const VendorWishlistSyncing({required this.totalCount});

  @override
  List<Object?> get props => [totalCount];
}

/// State when sync is complete
class VendorWishlistSyncComplete extends VendorWishlistState {
  final int successCount;
  final int failCount;

  const VendorWishlistSyncComplete({
    required this.successCount,
    required this.failCount,
  });

  @override
  List<Object?> get props => [successCount, failCount];
}
