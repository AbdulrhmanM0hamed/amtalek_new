import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' as developer;
import '../../data/repo/packages_repository.dart';
import '../../data/models/package_model.dart';
import 'packages_state.dart';

class PackagesCubit extends Cubit<PackagesState> {
  final PackagesRepository _repository;

  PackagesCubit(this._repository) : super(PackagesInitial());

  List<PackageModel> _brokerPackages = [];
  List<PackageModel> _userPackages = [];

  Future<void> loadAllPackages() async {
    developer.log('[PackagesCubit] Starting to load packages...', name: 'PackagesCubit');
    emit(PackagesLoading());

    // Load both package types in parallel, handling errors gracefully
    final results = await Future.wait([
      _loadBrokerPackages(),
      _loadUserPackages(),
    ]);

    final brokerLoaded = results[0];
    final userLoaded = results[1];

    // If both failed, show error
    if (!brokerLoaded && !userLoaded) {
      developer.log('[PackagesCubit] Both package types failed to load', name: 'PackagesCubit');
      // Don't emit error, just show empty state
      emit(PackagesLoaded(
        companyPackages: [],
        individualPackages: [],
      ));
      return;
    }

    // Emit loaded state with whatever packages we got
    developer.log('[PackagesCubit] Emitting PackagesLoaded - brokers: ${_brokerPackages.length}, users: ${_userPackages.length}', name: 'PackagesCubit');
    emit(PackagesLoaded(
      companyPackages: _brokerPackages,
      individualPackages: _userPackages,
    ));
  }

  Future<bool> _loadBrokerPackages() async {
    developer.log('[PackagesCubit] Loading broker packages...', name: 'PackagesCubit');
    final result = await _repository.getPackages(packageType: 'broker');
    
    bool success = false;
    result.when(
      success: (response) {
        _brokerPackages = response.data.companies.packages;
        developer.log('[PackagesCubit] Broker packages loaded: ${_brokerPackages.length}', name: 'PackagesCubit');
        success = true;
      },
      failure: (exception) {
        developer.log('[PackagesCubit] Error loading broker packages: ${exception.message}', name: 'PackagesCubit');
        _brokerPackages = []; // Reset to empty on error
      },
    );
    return success;
  }

  Future<bool> _loadUserPackages() async {
    developer.log('[PackagesCubit] Loading user packages...', name: 'PackagesCubit');
    final result = await _repository.getPackages(packageType: 'user');
    
    bool success = false;
    result.when(
      success: (response) {
        _userPackages = response.data.individuals.packages;
        developer.log('[PackagesCubit] User packages loaded: ${_userPackages.length}', name: 'PackagesCubit');
        success = true;
      },
      failure: (exception) {
        developer.log('[PackagesCubit] Error loading user packages: ${exception.message}', name: 'PackagesCubit');
        _userPackages = []; // Reset to empty on error
      },
    );
    return success;
  }

  void retry() {
    loadAllPackages();
  }
}
