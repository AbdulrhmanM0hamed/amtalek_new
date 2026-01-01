import 'package:amtalek_new/core/error_widgets/api_error_widget.dart';
import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/animations/custom_progress_indcator.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/features/profile/data/repo/profile_repository.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/received_offers_cubit.dart';
import '../cubit/received_offers_state.dart';
import '../widgets/offer_card.dart';

class ReceivedOffersPage extends StatelessWidget {
  const ReceivedOffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ReceivedOffersCubit(getIt<ProfileRepository>())..loadOffers(),
      child: const _ReceivedOffersPageContent(),
    );
  }
}

class _ReceivedOffersPageContent extends StatefulWidget {
  const _ReceivedOffersPageContent();

  @override
  State<_ReceivedOffersPageContent> createState() =>
      _ReceivedOffersPageContentState();
}

class _ReceivedOffersPageContentState
    extends State<_ReceivedOffersPageContent> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      context.read<ReceivedOffersCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      body: Column(
        children: [
          // Premium App Bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primary, AppColors.primarySecondary],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha:0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        loc.profile_received_offers,
                        style: getBoldStyle(
                          fontSize: FontSize.size20,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                // Stats Summary
                BlocBuilder<ReceivedOffersCubit, ReceivedOffersState>(
                  builder: (context, state) {
                    if (state is ReceivedOffersSuccess) {
                      // Count unique properties
                      final uniqueProperties = state.offers
                          .map((offer) => offer.propertyDetails.id)
                          .toSet()
                          .length;

                      return Container(
                        margin: const EdgeInsets.only(top: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha:0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withValues(alpha:0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _StatItem(
                              label: loc.offers_received_total,
                              value: '${state.meta.total}',
                            ),
                            Container(
                              width: 1,
                              height: 30,
                              color: Colors.white.withValues(alpha:0.3),
                            ),
                            _StatItem(
                              label: loc.offers_your_properties,
                              value: '$uniqueProperties',
                            ),
                          ],
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),

          // Offers List
          Expanded(
            child: BlocBuilder<ReceivedOffersCubit, ReceivedOffersState>(
              builder: (context, state) {
                if (state is ReceivedOffersLoading) {
                  return Center(child: CustomProgressIndicator());
                }

                if (state is ReceivedOffersError) {
                  return ApiErrorWidget(
                    exception: state.exception,
                    onRetry: () => context.read<ReceivedOffersCubit>().loadOffers(),
                    onGoBack: () => Navigator.pop(context),
                  );
                }

                if (state is ReceivedOffersSuccess) {
                  if (state.offers.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_rounded,
                            size: 80,
                            color: AppColors.textSecondary.withValues(alpha:0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            loc.offers_received_empty_title,
                            style: getBoldStyle(
                              fontSize: FontSize.size18,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            loc.offers_received_empty_message,
                            style: getRegularStyle(
                              fontSize: FontSize.size14,
                              fontFamily: FontConstant.cairo,
                              color: AppColors.textSecondary.withValues(alpha:0.7),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount:
                        state.offers.length + (state.isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == state.offers.length) {
                        return Padding(
                          padding: const EdgeInsets.all(16),
                          child: Center(child: CustomProgressIndicator()),
                        );
                      }

                      return OfferCard(
                        offer: state.offers[index],
                        accentColor: AppColors.primary,
                        onConvertLead: (id) {
                          context.read<ReceivedOffersCubit>().convertOffer(id);
                        },
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: getBoldStyle(
            fontSize: FontSize.size20,
            fontFamily: FontConstant.cairo,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: getRegularStyle(
            fontSize: FontSize.size12,
            fontFamily: FontConstant.cairo,
            color: Colors.white.withValues(alpha:0.9),
          ),
        ),
      ],
    );
  }
}
