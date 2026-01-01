import 'package:amtalek_new/core/utils/common/custom_dialog_button.dart';
import 'package:amtalek_new/core/utils/widgets/login_prompt_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../generated/app_localizations.dart';
import '../../../location/data/repo/location_repository.dart';
import '../../../packages/presentation/pages/packages_page.dart';
import '../../../addons/presentation/pages/addons_page.dart';
import '../../../profile/presentation/my_package/cubit/my_package_cubit.dart';
import '../../../profile/presentation/my_package/cubit/my_package_state.dart';
import '../../data/repo/submit_property_repository.dart';
import '../cubit/submit_property_cubit.dart';
import '../cubit/submit_property_state.dart';
import '../widgets/step_progress_indicator.dart';
import '../widgets/steps/purpose_step.dart';
import '../widgets/steps/category_step.dart';
import '../widgets/steps/property_type_step.dart';
import '../widgets/steps/location_step.dart';
import '../widgets/steps/details_step.dart';
import '../widgets/steps/inputs_step.dart';
import '../widgets/steps/finishing_step.dart';
import '../widgets/steps/amenities_step.dart';
import '../widgets/steps/images_step.dart';
import '../widgets/steps/pricing_step.dart';
import '../widgets/steps/review_step.dart';
import '../widgets/property_success_dialog.dart';

class SubmitPropertyPage extends StatelessWidget {
  const SubmitPropertyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appStateService = getIt<AppStateService>();
    final isLoggedIn = appStateService.isLoggedIn();
    
    // If not logged in, show guest page
    if (!isLoggedIn) {
      return const LoginPromptWidget();
    }
    
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => SubmitPropertyCubit(
            getIt<SubmitPropertyRepository>(),
            getIt<LocationRepository>(),
          )..initialize(),
        ),
        BlocProvider.value(
          value: getIt<MyPackageCubit>()..loadPackage(),
        ),
      ],
      child: const _SubmitPropertyView(),
    );
  }
}



class _SubmitPropertyView extends StatefulWidget {
  const _SubmitPropertyView();

  @override
  State<_SubmitPropertyView> createState() => _SubmitPropertyViewState();
}

class _SubmitPropertyViewState extends State<_SubmitPropertyView> {
  bool _hasShownQuotaDialog = false;

  @override
  void initState() {
    super.initState();
  }

  /// Check if user has any available quota (normal or featured)
  bool _hasAvailableQuota(MyPackageState state) {
    if (state is! MyPackageSuccess) return true; // Allow if loading or error
    
    final usageDetails = state.package.packageUsageDetails;
    int normalRemaining = 0;
    int featuredRemaining = 0;
    
    for (final detail in usageDetails) {
      final titleLower = detail.titleEn.toLowerCase();
      if (titleLower.contains('normal') || titleLower.contains('عادي')) {
        normalRemaining = detail.remaining;
      } else if (titleLower.contains('featured') || titleLower.contains('مميز')) {
        featuredRemaining = detail.remaining;
      }
    }
    
    return normalRemaining > 0 || featuredRemaining > 0;
  }

  /// Show quota exhausted dialog
  /// [isPackageExpired] - true if package days are finished, false if only quota is exhausted
  void _showQuotaExhaustedDialog(BuildContext context, {bool isPackageExpired = false}) {
    final l10n = AppLocalizations.of(context);
    
    // Determine button text based on package status
    // If package is still valid (days remaining) -> "Buy Addons"
    // If package is expired (days finished) -> "Buy Package"
    final actionButtonText = isPackageExpired 
        ? (l10n?.buy_package ?? 'Buy Package')
        : (l10n?.buy_addons ?? 'Buy Addons');
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Warning Icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha:0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.error,
                  size: 48,
                ),
              ),
              const SizedBox(height: 20),
              // Title
              Text(
                l10n?.quota_exhausted_title ?? 'Property Quota Exhausted',
                style: getBoldStyle(
                  fontSize: FontSize.size18,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              // Message
              Text(
                l10n?.quota_exhausted_message ?? 'You have used all available properties in your current package. Upgrade your package to add more properties.',
                style: getRegularStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // Buttons
              Row(
                children: [
                  Expanded(
                    child: CustomDialogButton(
                      text: l10n?.go_back ?? 'Go Back',
                      onPressed: () {
                        Navigator.pop(ctx);
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomDialogButton(
                      text: actionButtonText,
                      backgroundColor: AppColors.primary,
                      textColor: Colors.white,
                      onPressed: () {
                        Navigator.pop(ctx);
                        // Navigate to Addons page if package is still valid, otherwise to Packages page
                        if (isPackageExpired) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const PackagesPage()),
                          );
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const AddonsPage()),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerStatsBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha:0.15),
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.white.withValues(alpha:0.2),
        highlightColor: Colors.white.withValues(alpha:0.4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildShimmerStatItem(),
            Container(
              width: 1,
              height: 30,
              color: Colors.white.withValues(alpha:0.3),
            ),
            _buildShimmerStatItem(),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerStatItem() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 10,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: 30,
              height: 14,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPackageStatsBar(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocConsumer<MyPackageCubit, MyPackageState>(
      listener: (context, state) {
        // Show dialog when package loads and quota is exhausted
        if (state is MyPackageSuccess && !_hasShownQuotaDialog) {
          if (!_hasAvailableQuota(state)) {
            _hasShownQuotaDialog = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _showQuotaExhaustedDialog(context);
            });
          }
        }
      },
      builder: (context, state) {
        // Show shimmer while loading
        if (state is MyPackageLoading) {
          return _buildShimmerStatsBar();
        }
        
        if (state is MyPackageSuccess) {
          final package = state.package;
          final usageDetails = package.packageUsageDetails;
          
          // Find normal and featured property counts
          int normalRemaining = 0;
          int featuredRemaining = 0;
          int normalTotal = 0;
          int featuredTotal = 0;
          
          for (final detail in usageDetails) {
            final titleLower = detail.titleEn.toLowerCase();
            if (titleLower.contains('normal') || titleLower.contains('عادي')) {
              normalRemaining = detail.remaining;
              normalTotal = detail.quantityInt;
            } else if (titleLower.contains('featured') || titleLower.contains('مميز')) {
              featuredRemaining = detail.remaining;
              featuredTotal = detail.quantityInt;
            }
          }
          
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:0.15),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem(
                  context,
                  icon: Icons.home_outlined,
                  label: l10n?.normal_properties ?? 'Normal',
                  value: '$normalRemaining/$normalTotal',
                  isAvailable: normalRemaining > 0,
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.white.withValues(alpha:0.3),
                ),
                _buildStatItem(
                  context,
                  icon: Icons.star_outline,
                  label: l10n?.featured_properties ?? 'Featured',
                  value: '$featuredRemaining/$featuredTotal',
                  isAvailable: featuredRemaining > 0,
                ),
              ],
            ),
          );
        }
        
        // No package or error - show message
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha:0.15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info_outline, color: Colors.white.withValues(alpha:0.8), size: 18),
              const SizedBox(width: 8),
              Text(
                l10n?.no_active_package ?? 'No active package',
                style: getRegularStyle(
                  fontSize: FontSize.size12,
                  fontFamily: FontConstant.cairo,
                  color: Colors.white.withValues(alpha:0.9),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required bool isAvailable,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: isAvailable 
                ? Colors.white.withValues(alpha:0.2) 
                : Colors.red.withValues(alpha:0.3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 18,
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: getRegularStyle(
                fontSize: FontSize.size10,
                fontFamily: FontConstant.cairo,
                color: Colors.white.withValues(alpha:0.8),
              ),
            ),
            Text(
              value,
              style: getBoldStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: isAvailable ? Colors.white : Colors.red.shade200,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          l10n?.add_property ?? 'Add Property',
          style: getBoldStyle(
            fontSize: FontSize.size18,
            fontFamily: FontConstant.cairo,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: _buildPackageStatsBar(context),
        ),
      ),
      body: BlocConsumer<SubmitPropertyCubit, SubmitPropertyState>(
        listener: (context, state) {
          if (state is SubmitPropertySuccess) {
            PropertySuccessDialog.show(
              context,
              message: state.message,
              onDone: () {
                Navigator.pop(context);
              },
            );
          } else if (state is SubmitPropertyError) {
            CustomSnackbar.showError(
              context: context,
              message: state.exception.message,
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              // Progress Indicator
              StepProgressIndicator(
                currentStep: state.stepIndex,
                totalSteps: state.totalSteps,
                progress: state.progress,
              ),
              
              // Content
              Expanded(
                child: _buildStepContent(context, state),
              ),
              
              // Navigation Buttons
              _buildNavigationButtons(context, state),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStepContent(BuildContext context, SubmitPropertyState state) {
   final ln10 = AppLocalizations.of(context) ; 
    if (state is SubmitPropertyLoading) {
      return const Center(child: CustomProgressIndicator(size: 60));
    }
    
    if (state is SubmitPropertySubmitting) {
      return const Center(child: CustomProgressIndicator(size: 60));
    }
    
    if (state is SubmitPropertyError) {
      return _buildErrorWidget(context, state , ln10);
    }
    
    if (state is SubmitPropertyStepLoaded) {
      return _buildStepWidget(context, state);
    }
    
    return const SizedBox.shrink();
  }

  Widget _buildStepWidget(BuildContext context, SubmitPropertyStepLoaded state) {
    switch (state.currentStep) {
      case SubmitPropertyStep.purpose:
        return PurposeStep(purposes: state.purposes, formData: state.formData);
      case SubmitPropertyStep.category:
        return CategoryStep(categories: state.categories, formData: state.formData);
      case SubmitPropertyStep.propertyType:
        return PropertyTypeStep(propertyTypes: state.propertyTypes, formData: state.formData);
      case SubmitPropertyStep.location:
        return LocationStep(state: state);
      case SubmitPropertyStep.details:
        return DetailsStep(formData: state.formData);
      case SubmitPropertyStep.inputs:
        return InputsStep(inputs: state.inputs, formData: state.formData);
      case SubmitPropertyStep.finishing:
        return FinishingStep(
          finishingTypes: state.finishingTypes,
          receptionTypes: state.receptionTypes,
          formData: state.formData,
        );
      case SubmitPropertyStep.amenities:
        return AmenitiesStep(amenities: state.amenities, formData: state.formData);
      case SubmitPropertyStep.images:
        return ImagesStep(formData: state.formData);
      case SubmitPropertyStep.pricing:
        return PricingStep(currencies: state.currencies, formData: state.formData);
      case SubmitPropertyStep.review:
        return ReviewStep(formData: state.formData);
    }
  }

  Widget _buildErrorWidget(BuildContext context, SubmitPropertyError state, dynamic l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: AppColors.error),
            const SizedBox(height: 16),
            Text(
              state.exception.message,
              textAlign: TextAlign.center,
              style: getRegularStyle(
                fontSize: FontSize.size14,
                fontFamily: FontConstant.cairo,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => context.read<SubmitPropertyCubit>().retry(),
              icon: const Icon(Icons.refresh),
              label: Text(l10n?.retry ?? 'Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButtons(BuildContext context, SubmitPropertyState state) {
    final cubit = context.read<SubmitPropertyCubit>();
    final isFirstStep = state.stepIndex == 0;
    final isLastStep = state.currentStep == SubmitPropertyStep.review;
    final isSubmitting = state is SubmitPropertySubmitting;
    final l10n = AppLocalizations.of(context);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            if (!isFirstStep)
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: isSubmitting ? null : () => cubit.previousStep(),
                  icon: const Icon(Icons.arrow_back),
                  label: Text(l10n?.back ?? 'Back'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            if (!isFirstStep) const SizedBox(width: 12),
            Expanded(
              flex: isFirstStep ? 1 : 1,
              child: ElevatedButton.icon(
                onPressed: isSubmitting ? null : () => _handleNext(context, state),
                icon: isSubmitting 
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Icon(isLastStep ? Icons.check : Icons.arrow_forward),
                label: Text(isLastStep 
                    ? (l10n?.submit ?? 'Submit')
                    : (l10n?.next ?? 'Next')),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleNext(BuildContext context, SubmitPropertyState state) {
    final cubit = context.read<SubmitPropertyCubit>();
    final formData = state.formData;
    final l10n = AppLocalizations.of(context);
    
    // Validate current step based on new order:
    // 1-details, 2-location, 3-purpose, 4-category, 5-propertyType, 
    // 6-inputs, 7-finishing, 8-amenities, 9-images, 10-pricing, 11-review
    switch (state.currentStep) {
      case SubmitPropertyStep.details:
        if (!formData.isStep5Complete) {
          CustomSnackbar.showError(context: context, message: l10n?.fill_all_details ?? 'Fill all details');
          return;
        }
        // Check validation errors
        if (!formData.isStep5Valid) {
          String errorMsg;
          if (formData.validateTitleAr != null || formData.validateTitleEn != null) {
            errorMsg = l10n?.check_title_validity ?? 'Check title validity';
          } else if (formData.validateAddressAr != null || formData.validateAddressEn != null) {
            errorMsg = l10n?.check_address_validity ?? 'Check address validity';
          } else {
            errorMsg = l10n?.check_description_validity ?? 'Check description validity';
          }
          CustomSnackbar.showError(context: context, message: errorMsg);
          return;
        }
      case SubmitPropertyStep.location:
        if (formData.countryId == null || formData.cityId == null || formData.regionId == null) {
          CustomSnackbar.showError(context: context, message: l10n?.select_location_error ?? 'Select location');
          return;
        }
      case SubmitPropertyStep.purpose:
        if (formData.purpose == null) {
          CustomSnackbar.showError(context: context, message: l10n?.select_purpose_error ?? 'Select purpose');
          return;
        }
      case SubmitPropertyStep.category:
        if (formData.category == null) {
          CustomSnackbar.showError(context: context, message: l10n?.select_category_error ?? 'Select category');
          return;
        }
      case SubmitPropertyStep.propertyType:
        if (formData.propertyType == null) {
          CustomSnackbar.showError(context: context, message: l10n?.select_property_type_error ?? 'Select property type');
          return;
        }
      case SubmitPropertyStep.inputs:
        // Inputs step - optional, no validation required
        break;
      case SubmitPropertyStep.finishing:
        if (formData.finishing == null) {
          CustomSnackbar.showError(context: context, message: l10n?.select_finishing_error ?? 'Select finishing');
          return;
        }
      case SubmitPropertyStep.amenities:
        // Amenities step - optional, no validation required
        break;
      case SubmitPropertyStep.images:
        if (formData.primaryImage == null) {
          CustomSnackbar.showError(context: context, message: l10n?.select_primary_image_error ?? 'Select primary image');
          return;
        }
      case SubmitPropertyStep.pricing:
        if (!formData.isStep10Complete) {
          CustomSnackbar.showError(context: context, message: l10n?.fill_pricing_error ?? 'Fill pricing');
          return;
        }
      case SubmitPropertyStep.review:
        cubit.submitProperty();
        return;
    }
    
    cubit.nextStep();
  }
}
