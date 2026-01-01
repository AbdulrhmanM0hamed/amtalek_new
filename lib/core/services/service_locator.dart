import 'package:amtalek_new/features/agent_details/data/repo/agents_details_repos.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/company_details_cubit.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/company_properties_cubit.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/company_projects_cubit.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/project_regions_cubit.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/company_reviews_cubit.dart';
import 'package:amtalek_new/features/projects/presentation/cubit/project_wishlist_cubit.dart';
import 'package:amtalek_new/features/property_details/presentation/cubit/wishlist_cubit.dart';
import 'package:amtalek_new/features/profile/presentation/favourite_vendors/cubit/vendor_wishlist_cubit.dart';
import 'package:amtalek_new/features/submit_property/data/repo/submit_property_repository.dart';
import 'package:amtalek_new/features/submit_property/presentation/cubit/submit_property_cubit.dart';
import 'package:amtalek_new/features/jobs/data/repo/jobs_repository.dart';
import 'package:amtalek_new/features/jobs/presentation/cubit/jobs_cubit.dart';
import 'package:amtalek_new/features/job_details/data/repo/job_details_repository.dart';
import 'package:amtalek_new/features/job_details/presentation/cubit/job_details_cubit.dart';
import '../../features/chat/data/repo/chat_repository.dart';
import '../../features/chat/presentation/cubit/chat_cubit.dart';
import '../../features/search/data/repo/property_search_repository.dart';
import '../../features/search/presentation/cubit/property_search_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/interceptors/language_interceptor.dart' as network;
import '../network/api_service.dart';
import '../network/app_state_service.dart';
import '../network/dio_client.dart';
import '../cubit/language_cubit.dart';
import '../../features/agents/data/repo/agents_repository.dart';
import '../../features/agents/presentation/cubit/agents_cubit.dart';
import '../../features/auth/data/repo/auth_repository.dart';
import '../../features/auth/presentation/cubit/login_cubit.dart';
import '../../features/auth/presentation/cubit/register_cubit.dart';
import '../../features/auth/presentation/cubit/otp_cubit.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/data/repo/forgot_password_repository.dart';
import '../../features/auth/presentation/cubit/forgot_password_cubit.dart';
import '../../features/locations_for_register/data/repo/locations_repository.dart';
import '../../features/locations_for_register/presentation/cubit/locations_cubit.dart';
import '../../features/profile/data/repo/profile_repository.dart';
import '../../features/profile/presentation/cubit/profile_cubit.dart';
import '../../features/profile/presentation/favourite_properties/cubit/my_favourite_properties_cubit.dart';
import '../../features/profile/presentation/favourite_vendors/cubit/favourite_vendors_cubit.dart';
import '../../features/profile/presentation/favourite_projects/cubit/favourite_projects_cubit.dart';
import '../../features/profile/presentation/my_package/cubit/my_package_cubit.dart';
import '../../features/location/data/repo/location_repository.dart';
import '../../features/location/presentation/cubit/location_cubit.dart';
import '../../features/packages/data/repo/packages_repository.dart';
import '../../features/packages/presentation/cubit/packages_cubit.dart';
import '../../features/packages/presentation/cubit/checkout_cubit.dart';
import '../../features/addons/data/repo/addons_repository.dart';
import '../../features/property_offers/data/repo/property_offers_repository.dart';
import '../../features/property_offers/presentation/cubit/property_offers_cubit.dart';
import '../../features/property_details/data/repo/property_details_repository.dart';
import '../../features/property_details/presentation/cubit/property_details_cubit.dart';
import '../../features/property_details/presentation/cubit/similar_properties_cubit.dart';
import '../../features/projects/data/repo/projects_repository.dart';
import '../../features/projects/presentation/cubit/projects_cubit.dart';
import '../../features/project_details/data/repo/project_details_repository.dart' as project_details;
import '../../features/project_details/presentation/cubit/project_details_cubit.dart' as project_details_cubit;
import '../../features/project_details/presentation/cubit/project_properties_cubit.dart';
import 'lead_management_service.dart';
final getIt = GetIt.instance;

/// تهيئة جميع الـ dependencies
Future<void> setupServiceLocator() async {
  // تهيئة Flutter bindings
  WidgetsFlutterBinding.ensureInitialized();

  // تسجيل SharedPreferences أولاً
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // تسجيل Core Services (async for cache initialization)
  await _registerCoreServices();

  // تسجيل Interceptors
  _registerInterceptors();

  // تسجيل Repositories
  _registerRepositories();

  // تسجيل Cubits
  _registerCubits();
}

/// تسجيل Core Services
Future<void> _registerCoreServices() async {
  // تسجيل AppStateService
  getIt.registerLazySingleton<AppStateService>(
    () => AppStateService(getIt<SharedPreferences>()),
  );

  // تهيئة DioClient مع AppStateService (async for cache initialization)
  await DioClient.initialize(getIt<AppStateService>());

  // تسجيل LanguageCubit كـ singleton
  getIt.registerLazySingleton<LanguageCubit>(
    () => LanguageCubit(getIt<SharedPreferences>()),
  );

  // تسجيل ApiService
  getIt.registerLazySingleton<ApiService>(() => ApiService());

  // تسجيل LeadManagementService
  getIt.registerLazySingleton<LeadManagementService>(
    () => LeadManagementService(getIt<ApiService>()),
  );
}

/// تسجيل الـ Interceptors
void _registerInterceptors() {
  // تسجيل LanguageInterceptor من core/network/interceptors
  getIt.registerLazySingleton<network.LanguageInterceptor>(
    () => network.LanguageInterceptor(),
  );
}

/// تسجيل Repositories
void _registerRepositories() {
  // تسجيل AgentsRepository
  getIt.registerLazySingleton<AgentsRepository>(
    () => AgentsRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل AgentsDetailsRepository
  getIt.registerLazySingleton<AgentsDetailsRepository>(
    () => AgentsDetailsRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل AuthRepository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل ForgotPasswordRepository
  getIt.registerLazySingleton<ForgotPasswordRepository>(
    () => ForgotPasswordRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل LocationsRepository
  getIt.registerLazySingleton<LocationsRepository>(
    () => LocationsRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل ProfileRepository
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل LocationRepository (for countries/cities selection)
  getIt.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل PackagesRepository
  getIt.registerLazySingleton<PackagesRepository>(
    () => PackagesRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل PropertyOffersRepository
  getIt.registerLazySingleton<PropertyOffersRepository>(
    () => PropertyOffersRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل PropertyDetailsRepository
  getIt.registerLazySingleton<PropertyDetailsRepository>(
    () => PropertyDetailsRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل ProjectsRepository
  getIt.registerLazySingleton<ProjectsRepository>(
    () => ProjectsRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل ProjectDetailsRepository
  getIt.registerLazySingleton<project_details.ProjectDetailsRepository>(
    () => project_details.ProjectDetailsRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل SubmitPropertyRepository
  getIt.registerLazySingleton<SubmitPropertyRepository>(
    () => SubmitPropertyRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل AddonsRepository
  getIt.registerLazySingleton<AddonsRepository>(
    () => AddonsRepository(getIt<ApiService>()),
  );

  // تسجيل JobsRepository
  getIt.registerLazySingleton<JobsRepository>(
    () => JobsRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل JobDetailsRepository
  getIt.registerLazySingleton<JobDetailsRepository>(
    () => JobDetailsRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل ChatRepository
  getIt.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(getIt<ApiService>()),
  );

  // تسجيل PropertySearchRepository
  getIt.registerLazySingleton<PropertySearchRepository>(
    () => PropertySearchRepositoryImpl(getIt<ApiService>()),
  );
}

/// تسجيل Cubits
void _registerCubits() {
  // تسجيل AgentsCubit
  getIt.registerFactory<AgentsCubit>(
    () => AgentsCubit(getIt<AgentsRepository>()),
  );

  // تسجيل CompanyDetailsCubit
  getIt.registerFactory<CompanyDetailsCubit>(
    () => CompanyDetailsCubit(getIt<AgentsDetailsRepository>()),
  );

  // تسجيل CompanyPropertiesCubit
  getIt.registerFactory<CompanyPropertiesCubit>(
    () => CompanyPropertiesCubit(getIt<AgentsDetailsRepository>()),
  );

  // تسجيل CompanyProjectsCubit
  getIt.registerFactory<CompanyProjectsCubit>(
    () => CompanyProjectsCubit(getIt<AgentsDetailsRepository>()),
  );

  // تسجيل ProjectRegionsCubit
  getIt.registerFactory<ProjectRegionsCubit>(
    () => ProjectRegionsCubit(getIt<AgentsDetailsRepository>()),
  );

  // تسجيل CompanyReviewsCubit
  getIt.registerFactory<CompanyReviewsCubit>(
    () => CompanyReviewsCubit(getIt<AgentsDetailsRepository>()),
  );

  // Auth Cubits
  // تسجيل LoginCubit
  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(getIt<AuthRepository>(), getIt<AppStateService>()),
  );

  // تسجيل RegisterCubit
  getIt.registerFactory<RegisterCubit>(
    () => RegisterCubit(getIt<AuthRepository>()),
  );

  // تسجيل OtpCubit
  getIt.registerFactory<OtpCubit>(() => OtpCubit(
    getIt<AuthRepository>(),
    getIt<AppStateService>(),
  ));

  // تسجيل AuthCubit
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(getIt<AuthRepository>(), getIt<AppStateService>()),
  );

  // تسجيل ForgotPasswordCubit
  getIt.registerFactory<ForgotPasswordCubit>(
    () => ForgotPasswordCubit(getIt<ForgotPasswordRepository>()),
  );

  // Locations Cubit
  // تسجيل LocationsCubit
  getIt.registerFactory<LocationsCubit>(
    () => LocationsCubit(getIt<LocationsRepository>()),
  );

  // Profile Cubit
  // تسجيل ProfileCubit
  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(getIt<ProfileRepository>()),
  );

  // تسجيل MyFavouritePropertiesCubit
  getIt.registerFactory<MyFavouritePropertiesCubit>(
    () => MyFavouritePropertiesCubit(getIt<ProfileRepository>()),
  );

  // تسجيل FavouriteVendorsCubit
  getIt.registerFactory<FavouriteVendorsCubit>(
    () => FavouriteVendorsCubit(getIt<ProfileRepository>()),
  );

  // تسجيل FavouriteProjectsCubit
  getIt.registerFactory<FavouriteProjectsCubit>(
    () => FavouriteProjectsCubit(getIt<ProfileRepository>()),
  );

  // تسجيل MyPackageCubit
  getIt.registerFactory<MyPackageCubit>(
    () => MyPackageCubit(getIt<ProfileRepository>()),
  );

  // Location Cubit (for countries/cities selection)
  getIt.registerLazySingleton<LocationCubit>(
    () =>
        LocationCubit(getIt<LocationRepository>(), getIt<SharedPreferences>()),
  );

  // تسجيل PackagesCubit
  getIt.registerFactory<PackagesCubit>(
    () => PackagesCubit(getIt<PackagesRepository>()),
  );

  // تسجيل CheckoutCubit
  getIt.registerFactory<CheckoutCubit>(
    () => CheckoutCubit(getIt<PackagesRepository>()),
  );

  // تسجيل PropertyOffersCubit
  getIt.registerFactory<PropertyOffersCubit>(
    () => PropertyOffersCubit(getIt<PropertyOffersRepository>()),
  );

  // تسجيل PropertyDetailsCubit
  getIt.registerFactory<PropertyDetailsCubit>(
    () => PropertyDetailsCubit(getIt<PropertyDetailsRepository>()),
  );

  // تسجيل SimilarPropertiesCubit
  getIt.registerFactory<SimilarPropertiesCubit>(
    () => SimilarPropertiesCubit(getIt<PropertyDetailsRepository>()),
  );

  // تسجيل ProjectsCubit
  getIt.registerFactory<ProjectsCubit>(
    () => ProjectsCubit(getIt<ProjectsRepository>()),
  );

  // تسجيل ProjectWishlistCubit
  getIt.registerLazySingleton<ProjectWishlistCubit>(
    () => ProjectWishlistCubit(getIt<ApiService>(), getIt<AppStateService>()),
  );

  // تسجيل WishlistCubit
  getIt.registerLazySingleton<WishlistCubit>(
    () => WishlistCubit(getIt<ApiService>(), getIt<AppStateService>()),
  );

  // تسجيل VendorWishlistCubit
  getIt.registerLazySingleton<VendorWishlistCubit>(
    () => VendorWishlistCubit(getIt<AgentsRepository>(), getIt<AppStateService>()),
  );

  // تسجيل ProjectDetailsCubit (for project details feature)
  getIt.registerFactory<project_details_cubit.ProjectDetailsCubit>(
    () => project_details_cubit.ProjectDetailsCubit(getIt<project_details.ProjectDetailsRepository>()),
  );

  // تسجيل ProjectPropertiesCubit
  getIt.registerFactory<ProjectPropertiesCubit>(
    () => ProjectPropertiesCubit(getIt<project_details.ProjectDetailsRepository>()),
  );

  // تسجيل SubmitPropertyCubit
  getIt.registerFactory<SubmitPropertyCubit>(
    () => SubmitPropertyCubit(
      getIt<SubmitPropertyRepository>(),
      getIt<LocationRepository>(),
    ),
  );

  // تسجيل JobsCubit
  getIt.registerFactory<JobsCubit>(
    () => JobsCubit(getIt<JobsRepository>(), getIt<LocationRepository>()),
  );

  // تسجيل JobDetailsCubit
  getIt.registerFactory<JobDetailsCubit>(
    () => JobDetailsCubit(getIt<JobDetailsRepository>()),
  );

  // Chat Cubits
  // تسجيل ChatContactsCubit (singleton for caching)
  getIt.registerLazySingleton<ChatContactsCubit>(
    () => ChatContactsCubit(getIt<ChatRepository>()),
  );

  // تسجيل ChatMessagesCubit
  getIt.registerFactory<ChatMessagesCubit>(
    () => ChatMessagesCubit(getIt<ChatRepository>()),
  );

  // تسجيل ConvertLeadCubit
  getIt.registerFactory<ConvertLeadCubit>(
    () => ConvertLeadCubit(getIt<ChatRepository>()),
  );

  // تسجيل UnreadCountCubit (singleton for global access)
  getIt.registerLazySingleton<UnreadCountCubit>(
    () => UnreadCountCubit(getIt<ChatRepository>()),
  );

  // تسجيل GuestChatSeenCubit
  getIt.registerFactory<GuestChatSeenCubit>(
    () => GuestChatSeenCubit(getIt<ChatRepository>()),
  );

  // تسجيل PropertySearchCubit - singleton to share state between page and sheet
  getIt.registerLazySingleton<PropertySearchCubit>(
    () => PropertySearchCubit(getIt<PropertySearchRepository>()),
  );
}
