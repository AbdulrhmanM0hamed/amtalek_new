import 'package:amtalek_new/core/utils/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/widgets/custom_image_view.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/widgets/login_required_dialog.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../agents/data/models/agents.dart';
import '../cubit/company_reviews_cubit.dart';
import '../cubit/company_reviews_state.dart';
import '../../data/model/company_comments_response.dart';
import '../../../../generated/app_localizations.dart';

class AgentReviewsSection extends StatefulWidget {
  final Agent agent;

  const AgentReviewsSection({super.key, required this.agent});

  @override
  State<AgentReviewsSection> createState() => _AgentReviewsSectionState();
}

class _AgentReviewsSectionState extends State<AgentReviewsSection> {
  double _userRating = 0;
  final TextEditingController _commentController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  @override
  void initState() {
    super.initState();
    // Load initial comments
    context.read<CompanyReviewsCubit>().loadComments(
      vendorId: widget.agent.id,
      refresh: true,
    );
    
    // Setup pagination listener
    _scrollController.addListener(_onScroll);
  }
  
  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // Load more when near bottom
      context.read<CompanyReviewsCubit>().loadComments(
        vendorId: widget.agent.id,
        refresh: false,
      );
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primarySecondary],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const FaIcon(
                  FontAwesomeIcons.star,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                AppLocalizations.of(context)!.customer_reviews,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.charcoalGray,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.previous_customer_ratings,
            style: getRegularStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size14,
              color: Colors.grey[600]!,
            ),
          ),
          const SizedBox(height: 16),

          // Add Review Section - Hidden for developer/broker
          if (!getIt<AppStateService>().isDeveloperOrBroker())
            _buildAddReviewSection(),

          const SizedBox(height: 20),

          // Reviews List
          BlocConsumer<CompanyReviewsCubit, CompanyReviewsState>(
            listener: (context, state) {
              if (state is CompanyReviewsSubmitted) {
                // Show success snackbar
                CustomSnackbar.showSuccess(
                  context: context,
                  message: state.successMessage,
                );
                // Clear form
                setState(() {
                  _userRating = 0;
                  _commentController.clear();
                });
              } else if (state is CompanyReviewsLoaded && state.error != null) {
                // Show error snackbar
                CustomSnackbar.showError(
                  context: context,
                  message: state.error.toString(),
                );
              } else if (state is CompanyReviewsError) {
                // Show error snackbar
                CustomSnackbar.showError(
                  context: context,
                  message: state.exception.toString(),
                );
              }
            },
            builder: (context, state) {
              if (state is CompanyReviewsLoading) {
                return _buildReviewsShimmer();
              } else if (state is CompanyReviewsError) {
                return _buildErrorWidget(state.exception.toString());
              } else if (state is CompanyReviewsLoaded || 
                         state is CompanyReviewsLoadingMore ||
                         state is CompanyReviewsSubmitting ||
                         state is CompanyReviewsSubmitted) {
                List<CompanyComment> comments = [];
                bool isLoadingMore = false;
                
                if (state is CompanyReviewsLoaded) {
                  comments = state.comments;
                } else if (state is CompanyReviewsLoadingMore) {
                  comments = state.currentComments;
                  isLoadingMore = true;
                } else if (state is CompanyReviewsSubmitting) {
                  comments = state.currentComments;
                } else if (state is CompanyReviewsSubmitted) {
                  comments = state.comments;
                }
                
                return _buildReviewsList(comments, isLoadingMore);
              }
              
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAddReviewSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.add_your_rating,
            style: getBoldStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size14,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),

          // Rating Stars
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _userRating = index + 1.0;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    index < _userRating ? Icons.star : Icons.star_border,
                    color: index < _userRating
                        ? Colors.amber
                        : Colors.grey[300],
                    size: 32,
                  ),
                ),
              );
            }),
          ),
          if (_userRating > 0) ...[
            const SizedBox(height: 6),
            Center(
              child: Text(
                _getRatingText(_userRating),
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size11,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],

          const SizedBox(height: 12),
          TextField(
            controller: _commentController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.share_your_experience,
              hintStyle: getRegularStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size13,
                color: Colors.grey[400]!,
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: 1.5,
                ),
              ),
              contentPadding: const EdgeInsets.all(12),
              isDense: true,
            ),
            style: getRegularStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size13,
              color: AppColors.charcoalGray,
            ),
          ),

          const SizedBox(height: 12),

          // Submit Button
          SizedBox(
            width: double.infinity,
            height: 42,
            child: CustomButton(
              text: AppLocalizations.of(context)!.send_rating,
              onPressed: () async {
              
                // Validation checks
                if (_userRating <= 0) {
                  CustomSnackbar.showError(
                    context: context,
                    message: AppLocalizations.of(context)!.please_select_rating,
                  );
                  return;
                }
                
                if (_commentController.text.trim().isEmpty) {
                  CustomSnackbar.showError(
                    context: context,
                    message: AppLocalizations.of(context)!.please_write_comment,
                  );
                  return;
                }
                
                try {
                  // Check if user is logged in
                  final appStateService = getIt<AppStateService>();
                  final isLoggedIn = appStateService.isLoggedIn();
                  
                  if (!isLoggedIn) {
                    // Show login required dialog
                    await LoginRequiredDialog.show(
                      context: context,
                      title: AppLocalizations.of(context)!.login_required_title,
                      message: AppLocalizations.of(context)!.login_required_for_rating,
                      onLoginPressed: () {
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const LoginPage(),
                            context: context,
                          ),
                        );
                      },
                    );
                    return;
                  }
                  
              
                  // User is logged in, proceed with rating submission
                  context.read<CompanyReviewsCubit>().addRating(
                    companyId: widget.agent.id,
                    starsCount: _userRating.toInt(),
                    message: _commentController.text.trim(),
                  );
                  
                } catch (e) {
                  CustomSnackbar.showError(
                    context: context,
                    message: '${AppLocalizations.of(context)!.rating_submission_error}: $e',
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  String _getRatingText(double rating) {
    if (rating == 5) return AppLocalizations.of(context)!.excellent_five_stars;
    if (rating == 4) return AppLocalizations.of(context)!.excellent_thumbs_up;
    if (rating == 3) return AppLocalizations.of(context)!.good_ok_sign;
    if (rating == 2) return AppLocalizations.of(context)!.acceptable_neutral;
    return AppLocalizations.of(context)!.poor_thumbs_down;
  }

  Widget _buildReviewsList(List<CompanyComment> comments, bool isLoadingMore) {
    if (comments.isEmpty) {
      return _buildEmptyState();
    }
    
    return Column(
      children: [
        ListView.separated(
          controller: _scrollController,
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: comments.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return _buildReviewCard(comments[index]);
          },
        ),
        if (isLoadingMore) ...[
          const SizedBox(height: 16),
          _buildLoadMoreShimmer(),
        ],
      ],
    );
  }
  
  Widget _buildReviewCard(CompanyComment comment) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipOval(
                child: CustomImageView(
                  imagePath: comment.userInfo.logo,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            comment.userInfo.companyName,
                            style: getBoldStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: FontSize.size14,
                              color: AppColors.charcoalGray,
                            ),
                          ),
                        ),
                        if (comment.userInfo.isPremium)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              AppLocalizations.of(context)!.featured_label,
                              style: getBoldStyle(
                                fontFamily: FontConstant.cairo,
                                fontSize: FontSize.size9,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        ...List.generate(5, (starIndex) {
                          final rating = comment.ratingDouble;
                          if (starIndex < rating.floor()) {
                            return const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 14,
                            );
                          } else if (starIndex < rating) {
                            return const Icon(
                              Icons.star_half,
                              color: Colors.amber,
                              size: 14,
                            );
                          } else {
                            return Icon(
                              Icons.star_border,
                              color: Colors.grey[400],
                              size: 14,
                            );
                          }
                        }),
                        const SizedBox(width: 8),
                        Text(
                          comment.formattedDate,
                          style: getRegularStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size10,
                            color: Colors.grey[500]!,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            comment.message,
            style: getRegularStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size13,
              color: Colors.grey[700]!,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildReviewsShimmer() {
    return Column(
      children: List.generate(3, (index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 16,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          height: 12,
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                height: 14,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                height: 14,
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
  
  Widget _buildLoadMoreShimmer() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 16,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 12,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildEmptyState() {
    return SizedBox(
      width: double.infinity,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.rate_review_outlined,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                AppLocalizations.of(context)!.no_reviews_yet,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size16,
                  color: Colors.grey[600]!,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.be_first_to_review,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: Colors.grey[500]!,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildErrorWidget(String error) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red[400],
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.error_loading_reviews,
            style: getBoldStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size16,
              color: Colors.red[600]!,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: getRegularStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size12,
              color: Colors.grey[500]!,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              context.read<CompanyReviewsCubit>().retry(widget.agent.id);
            },
            child: Text(AppLocalizations.of(context)!.retry_button),
          ),
        ],
      ),
    );
  }
}
