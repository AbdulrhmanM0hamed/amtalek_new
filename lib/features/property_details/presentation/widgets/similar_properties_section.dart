import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../generated/app_localizations.dart';
import '../../../home/presentation/widgets/property_card_new.dart';
import '../../data/repo/property_details_repository.dart';
import '../cubit/similar_properties_cubit.dart';
import '../cubit/similar_properties_state.dart';
import 'package:get_it/get_it.dart';

class SimilarPropertiesSection extends StatelessWidget {
  final int propertyId;

  const SimilarPropertiesSection({
    super.key,
    required this.propertyId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SimilarPropertiesCubit(
        GetIt.I<PropertyDetailsRepository>(),
      )..getSimilarProperties(propertyId),
      child: const _SimilarPropertiesView(),
    );
  }
}

class _SimilarPropertiesView extends StatelessWidget {
  const _SimilarPropertiesView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarPropertiesCubit, SimilarPropertiesState>(
      builder: (context, state) {
        if (state is SimilarPropertiesLoaded && state.properties.isNotEmpty) {
          final l10n = AppLocalizations.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary,
                            AppColors.primary.withValues(alpha: 0.7),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.home_work,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      l10n?.similarProperties ?? 'عقارات مشابهة',
                      style: getBoldStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size18,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 300, // Adjusted height for PropertyCardNew
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.properties.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: 310, // Fixed width for horizontal cards
                      child: PropertyCardNew(
                        property: state.properties[index],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        } else if (state is SimilarPropertiesLoading) {
          return const _ShimmerLoading();
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _ShimmerLoading extends StatelessWidget {
  const _ShimmerLoading();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: 150,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 310,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: 280,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
