import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:amtalek_new/core/utils/navigation/custom_page_route.dart';
import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/widgets/custom_search_bar.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/cubit/language_cubit.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../search/presentation/pages/advanced_search_page.dart';
import '../../../location/presentation/cubit/location_cubit.dart';
import '../../../location/presentation/widgets/location_bottom_sheet.dart';
import '../../../chat/presentation/cubit/chat_cubit.dart';
import '../../../chat/presentation/cubit/chat_state.dart';
import '../../../chat/presentation/pages/chat_contacts_page.dart';

class HomeAppBar extends StatefulWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  State<HomeAppBar> createState() => _CustomAppBarHomeState();

  @override
  Size get preferredSize => const Size.fromHeight(125);
}

class _CustomAppBarHomeState extends State<HomeAppBar> {
  @override
  void initState() {
    super.initState();
    // Fetch unread count if user is logged in
    _fetchUnreadCount();
  }

  void _fetchUnreadCount() {
    final appState = getIt<AppStateService>();
    if (appState.isLoggedIn()) {
      getIt<UnreadCountCubit>().fetchUnreadCount();
    }
  }

  void _onLocationSelected(String _) {
    // Just trigger rebuild, as LocationCubit has already saved the new values
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // AppBar Section
          _buildAppBarContent(context),
          // Search Bar Section
          _buildSearchBar(context),
        ],
      ),
    );
  }

  Widget _buildAppBarContent(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 65,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            // Menu Icon (Left)
            _buildSimpleActionIcon(
              icon: "assets/icons/menu.svg",
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
            ),
            // Location Selector (Center)
            Expanded(
              child: Center(
                child: GestureDetector(
                  onTap: () => LocationBottomSheet.show(
                    context,
                    onLocationSelected: _onLocationSelected,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.location_on,
                          color: AppColors.primary,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        BlocBuilder<LanguageCubit, LanguageState>(
                          builder: (context, state) {
                            final savedCity = getIt<LocationCubit>()
                                .getSavedCityNameLocalized(
                                  languageCode: state.locale.languageCode,
                                );
                            return Text(
                              savedCity != null && savedCity.isNotEmpty
                                  ? savedCity
                                  : AppLocalizations.of(
                                      context,
                                    )!.location_select_location,
                              style: getSemiBoldStyle(
                                fontSize: FontSize.size14,
                                fontFamily: FontConstant.cairo,
                                color: AppColors.primary,
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Right Side Icons
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildChatIcon(context),
                const SizedBox(width: 10),
                _buildSimpleActionIcon(
                  icon: "assets/icons/notification.svg",
                  hasNotification: true,
                  notificationCount: '3',
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatIcon(BuildContext context) {
    return BlocBuilder<UnreadCountCubit, UnreadCountState>(
      bloc: getIt<UnreadCountCubit>(),
      builder: (context, state) {
        final count = state.count;
        return _buildSimpleActionIcon(
          icon: "assets/icons/message.svg",
          hasNotification: count > 0,
          notificationCount: count > 0 ? (count > 99 ? '99+' : '$count') : null,
          onTap: () => _openChat(context),
        );
      },
    );
  }

  void _openChat(BuildContext context) {
    final appState = getIt<AppStateService>();
    if (!appState.isLoggedIn()) {
      // Navigate to login page
      Navigator.pushNamed(context, '/login');
      return;
    }

    Navigator.push(
      context,
      PageRoutes.slideAuto(page: const ChatContactsPage(), context: context),
    ).then((_) {
      // Refresh unread count when returning
      _fetchUnreadCount();
    });
  }

  Widget _buildSimpleActionIcon({
    required String icon,
    bool hasNotification = false,
    String? notificationCount,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.grey[20],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.grey.withValues(alpha: 0.15),
            width: 1,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(
                AppColors.textPrimary,
                BlendMode.srcIn,
              ),
            ),
            if (hasNotification)
              Positioned(
                right: 3,
                bottom: 16,
                child: Container(
                  padding: notificationCount != null
                      ? const EdgeInsets.all(5)
                      : EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 13,
                    minHeight: 13,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                  child: notificationCount != null
                      ? Text(
                          notificationCount,
                          style: getSemiBoldStyle(
                            fontSize: FontSize.size9,
                            fontFamily: FontConstant.cairo,
                            color: AppColors.white,
                          ),
                          textAlign: TextAlign.center,
                        )
                      : null,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return CustomSearchBar(
      hintText: 'ابحث عن عقار، موقع، أو مطور...',
      readOnly: true,
      onTap: () => _openAdvancedSearchSheet(context),
      onFilterTap: () => _openAdvancedSearchSheet(context),
    );
  }

  void _openAdvancedSearchSheet(BuildContext context) {
    Navigator.push(
      context,
      PageRoutes.slideAuto(
        page: AdvancedSearchPage(openBottomSheetOnLoad: true),
        context: context,
      ),
    );
  }
}
