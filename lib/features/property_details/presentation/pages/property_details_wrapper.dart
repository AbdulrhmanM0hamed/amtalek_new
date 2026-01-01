import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/error_widgets/api_error_widget.dart';
import '../cubit/property_details_cubit.dart';
import '../cubit/property_details_state.dart';
import '../cubit/wishlist_cubit.dart';
import 'property_details_page.dart';

/// Wrapper page that loads property details from API using Cubit
/// and passes the data to PropertyDetailsPage
class PropertyDetailsWrapper extends StatelessWidget {
  final int propertyId;

  const PropertyDetailsWrapper({super.key, required this.propertyId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PropertyDetailsCubit>(
          create: (context) => getIt<PropertyDetailsCubit>()..loadPropertyDetails(propertyId),
        ),
        BlocProvider<WishlistCubit>.value(
          value: getIt<WishlistCubit>(),
        ),
      ],
      child: BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
        buildWhen: (previous, current) {
          // Don't rebuild for offer-related or message-related states
          return current is! PropertyOfferSubmitting &&
              current is! PropertyOfferSuccess &&
              current is! PropertyOfferError &&
              current is! PropertyMessageSubmitting &&
              current is! PropertyMessageSuccess &&
              current is! PropertyMessageError;
        },
        builder: (context, state) {
          if (state is PropertyDetailsLoading) {
            return _buildLoadingState(context);
          }

          if (state is PropertyDetailsError) {
            return Scaffold(
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                iconTheme: const IconThemeData(color: AppColors.textPrimary),
              ),
              body: ApiErrorWidget(
                exception: state.exception,
                onRetry: () => context.read<PropertyDetailsCubit>().retry(),
                onGoBack: () => Navigator.pop(context),
              ),
            );
          }

          if (state is PropertyDetailsLoaded) {
            return PropertyDetailsPage(property: state.property);
          }

          return _buildLoadingState(context);
        },
      ),
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Image slider shimmer
              Shimmer.fromColors(
                baseColor: AppColors.shimmerBase,
                highlightColor: AppColors.shimmerHighlight,
                child: Container(
                  height: 300,
                  width: double.infinity,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              // Price card shimmer
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Shimmer.fromColors(
                  baseColor: AppColors.shimmerBase,
                  highlightColor: AppColors.shimmerHighlight,
                  child: Container(
                    height: 80,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Title shimmer
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Shimmer.fromColors(
                  baseColor: AppColors.shimmerBase,
                  highlightColor: AppColors.shimmerHighlight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 24,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 18,
                        width: 200,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Specs shimmer
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Shimmer.fromColors(
                  baseColor: AppColors.shimmerBase,
                  highlightColor: AppColors.shimmerHighlight,
                  child: Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Features shimmer
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Shimmer.fromColors(
                  baseColor: AppColors.shimmerBase,
                  highlightColor: AppColors.shimmerHighlight,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(
                      6,
                      (index) => Container(
                        height: 36,
                        width: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Description shimmer
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Shimmer.fromColors(
                  baseColor: AppColors.shimmerBase,
                  highlightColor: AppColors.shimmerHighlight,
                  child: Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Owner card shimmer
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Shimmer.fromColors(
                  baseColor: AppColors.shimmerBase,
                  highlightColor: AppColors.shimmerHighlight,
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
