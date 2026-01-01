import 'dart:io';
import 'package:amtalek_new/core/utils/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/utils/widgets/login_prompt_widget.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_stats_grid.dart';
import '../widgets/profile_info_section.dart';
import '../widgets/profile_action_buttons.dart';
import '../widgets/dashboard_banner.dart';
import '../../../../generated/app_localizations.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
          ),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadImage(BuildContext context) async {
    try {
      // Show picker options
      final ImageSource? source = await showModalBottomSheet<ImageSource>(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (BuildContext context) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: Text(
                      AppLocalizations.of(context)!.profile_pick_from_gallery,
                      style: getSemiBoldStyle(
                        fontSize: FontSize.size16,
                        fontFamily: FontConstant.cairo,
                      ),
                    ),
                    onTap: () => Navigator.pop(context, ImageSource.gallery),
                  ),
                  ListTile(
                    leading: const Icon(Icons.camera_alt),
                    title: Text(
                      AppLocalizations.of(context)!.profile_take_photo,
                      style: getSemiBoldStyle(
                        fontSize: FontSize.size16,
                        fontFamily: FontConstant.cairo,
                      ),
                    ),
                    onTap: () => Navigator.pop(context, ImageSource.camera),
                  ),
                ],
              ),
            ),
          );
        },
      );

      if (source == null) return;

      // Pick image
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (pickedFile == null) return;

      // Upload image
      if (!mounted) return;

      final file = File(pickedFile.path);
      await context.read<ProfileCubit>().updateProfile({}, profileImage: file);

      if (!mounted) return;

      CustomSnackbar.showSuccess(
        context: context,
        message: AppLocalizations.of(context)!.profile_image_updated,
      );
    } catch (e) {
      if (!mounted) return;

      CustomSnackbar.showError(context: context, message: e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final appStateService = getIt<AppStateService>();
    final isLoggedIn = appStateService.isLoggedIn();

    // Show login prompt if not logged in
    if (!isLoggedIn) {
      return const LoginPromptWidget();
    }

    // Check if user is developer or broker from local storage
    final isDeveloperOrBroker = appStateService.isDeveloperOrBroker();

    // For developer/broker, show dashboard banner only (no profile API needed)
    if (isDeveloperOrBroker) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: const DashboardBanner(),
              ),
            ),
          ),
        ),
      );
    }

    // For regular users, load profile from API
    return BlocProvider(
      create: (_) => getIt<ProfileCubit>()..loadProfile(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) {
              return Center(child: CustomProgressIndicator(size: 80));
            }

            if (state is ProfileError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: getRegularStyle(
                        fontSize: FontSize.size16,
                        fontFamily: FontConstant.cairo,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<ProfileCubit>().loadProfile(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Retry',
                        style: getSemiBoldStyle(
                          fontSize: FontSize.size14,
                          fontFamily: FontConstant.cairo,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            if (state is ProfileSuccess) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: CustomScrollView(
                    slivers: [
                      // Header with profile image and name
                      SliverAppBar(
                        leadingWidth: 70,
                        leading: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha:0.25),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_ios_new),
                              color: Colors.white,
                              iconSize: 20,
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        expandedHeight: 220,
                        pinned: true,
                        backgroundColor: Colors.white,
                        elevation: 0,
                        flexibleSpace: FlexibleSpaceBar(
                          background: ProfileHeader(
                            profile: state.profile,
                            onImageTap: () => _pickAndUploadImage(context),
                          ),
                        ),
                      ),

                      // Main content
                      SliverToBoxAdapter(
                        child: Column(
                          children: [
                            // Stats Grid
                            ProfileStatsGrid(
                              myFavouriteProperties:
                                  state.myFavouriteProperties,
                              myFavouriteProjects: state.myFavouriteProjects,
                              myFavouriteVendors: state.myFavouriteVendors,
                              currentPackage: state.currentPackage,
                            ),

                            // Profile Info Section
                            ProfileInfoSection(profile: state.profile),

                            const SizedBox(height: 8),

                            // Action Buttons
                            ProfileActionButtons(profile: state.profile),

                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
