import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../../core/error_widgets/generic_error_widget.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/network/app_state_service.dart';
import '../../../../generated/app_localizations.dart';
import '../../../property_details/presentation/pages/property_details_wrapper.dart';
import '../../../profile/presentation/my_package/cubit/my_package_cubit.dart';
import '../../../profile/presentation/my_package/cubit/my_package_state.dart';
import '../../../packages/presentation/pages/packages_page.dart';
import '../../../addons/presentation/pages/addons_page.dart';
import '../../data/models/chat_models.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import '../widgets/chat_background_pattern.dart';
import '../widgets/chat_message_bubble.dart';
import '../widgets/chat_input_field.dart';
import '../widgets/chat_empty_state.dart';
import '../widgets/unlock_chat_dialog.dart';

class ChatMessagesPage extends StatelessWidget {
  final ChatContact contact;

  const ChatMessagesPage({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    final contactIdForApi = contact.isGuest ? null : contact.userId;
    
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) {
            final cubit = getIt<ChatMessagesCubit>();
            if (contactIdForApi != null) {
              cubit.loadMessages(contactId: contactIdForApi);
            }
            return cubit;
          },
        ),
        BlocProvider(create: (_) => getIt<ConvertLeadCubit>()),
        BlocProvider(create: (_) => getIt<GuestChatSeenCubit>()),
      ],
      child: _ChatMessagesView(contact: contact),
    );
  }
}

class _ChatMessagesView extends StatefulWidget {
  final ChatContact contact;

  const _ChatMessagesView({required this.contact});

  @override
  State<_ChatMessagesView> createState() => _ChatMessagesViewState();
}

class _ChatMessagesViewState extends State<_ChatMessagesView> {
  final _scrollController = ScrollController();
  late ChatContact _contact;

  @override
  void initState() {
    super.initState();
    _contact = widget.contact;
    _scrollController.addListener(_onScroll);
    
    if (_contact.isGuest && !_contact.isLocked) {
      context.read<GuestChatSeenCubit>().markAsSeen(_contact.leadId);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // With reverse: true, scrolling UP (towards older messages) means position increases
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 100) {
      context.read<ChatMessagesCubit>().loadMoreMessages();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: _buildAppBar(context, loc),
      body: ChatBackgroundWithIcons(
        child: Column(
          children: [
            if (_contact.isLocked) _buildLockedBanner(context, loc),
            Expanded(
              child: _contact.isGuest 
                  ? _buildGuestMessageView()
                  : BlocConsumer<ChatMessagesCubit, ChatMessagesState>(
                listener: (context, state) {
                  if (state is ChatMessageSendError) {
                    CustomSnackbar.showError(
                      context: context,
                      message: state.message,
                    );
                  }
                  // With reverse: true, new messages automatically appear at bottom
                },
                builder: (context, state) {
                  if (state is ChatMessagesLoading) {
                    return const Center(child: CustomProgressIndicator());
                  }

                  if (state is ChatMessagesError) {
                    return GenericErrorWidget(
                      errorType: state.exception.errorType,
                      serverMessage: state.exception.message,
                      onRetry: () {
                        if (_contact.userId != null) {
                          context.read<ChatMessagesCubit>().loadMessages(
                            contactId: _contact.userId!,
                            refresh: true,
                          );
                        }
                      },
                    );
                  }

                  if (state is ChatMessagesLoaded) {
                    if (state.messages.isEmpty && state.pendingMessages.isEmpty) {
                      return const ChatEmptyState(isContactsList: false);
                    }
                    return _buildMessagesList(state);
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
            ChatInputField(
              onSend: _sendMessage,
              isEnabled: _contact.canReply && !_contact.isLocked,
              isSending: false, // Never show sending indicator
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, AppLocalizations loc) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 1,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary.withOpacity(0.2),
                width: 2,
              ),
            ),
            child: ClipOval(
              child: _contact.userImage != null && _contact.userImage!.isNotEmpty && !_contact.isLocked
                  ? CachedNetworkImage(
                      imageUrl: _contact.userImage!,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => _defaultAvatar(),
                      errorWidget: (_, __, ___) => _defaultAvatar(),
                    )
                  : _defaultAvatar(),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _contact.isLocked ? '••••••••' : _contact.userName,
                  style: getBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size15,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (_contact.isGuest)
                  Text(
                    loc.guest,
                    style: getRegularStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size11,
                      color: Colors.orange[700]!,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        if (_contact.isLocked)
          IconButton(
            icon: Icon(Icons.lock_open, color: Colors.amber[700], size: 22),
            onPressed: () => _showUnlockDialog(context),
          ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _defaultAvatar() {
    return Container(
      color: AppColors.primary.withOpacity(0.1),
      child: Icon(
        _contact.isGuest ? Icons.person_outline : Icons.person,
        color: AppColors.primary,
        size: 22,
      ),
    );
  }

  Widget _buildLockedBanner(BuildContext context, AppLocalizations loc) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: Colors.amber.withOpacity(0.15),
      child: Row(
        children: [
          Icon(Icons.lock, color: Colors.amber[700], size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              loc.chat_locked_banner,
              style: getMediumStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size12,
                color: Colors.amber[800]!,
              ),
            ),
          ),
          TextButton(
            onPressed: () => _showUnlockDialog(context),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              minimumSize: Size.zero,
            ),
            child: Text(
              loc.chat_unlock_button,
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size12,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestMessageView() {
    if (_contact.messageContent == null || _contact.messageContent!.isEmpty) {
      return const ChatEmptyState(isContactsList: false);
    }

    return ListView(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.75,
            ),
            margin: const EdgeInsetsDirectional.only(start: 12, end: 60),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_contact.propertySlug != null && _contact.propertySlug!.isNotEmpty)
                  _buildPropertyLinkWidget(),
                Text(
                  _contact.messageContent!,
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (_contact.phone != null && _contact.phone!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.phone, size: 14, color: Colors.green[700]),
                        const SizedBox(width: 4),
                        Text(
                          _contact.phone!,
                          style: getMediumStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size12,
                            color: Colors.green[700]!,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPropertyLinkWidget() {
    final hasLink = _contact.hasPropertyLink;
    
    return GestureDetector(
      onTap: hasLink ? () => _navigateToProperty() : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.home_outlined, size: 14, color: AppColors.primary),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                _contact.propertySlug!,
                style: getMediumStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size11,
                  color: AppColors.primary,
                ).copyWith(
                  decoration: hasLink ? TextDecoration.underline : null,
                  decorationColor: AppColors.primary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (hasLink) ...[
              const SizedBox(width: 4),
              Icon(Icons.open_in_new, size: 12, color: AppColors.primary),
            ],
          ],
        ),
      ),
    );
  }

  void _navigateToProperty() {
    if (_contact.propertyId == null) return;
    
    Navigator.push(
      context,
      PageRoutes.slideAuto(
        page: PropertyDetailsWrapper(propertyId: _contact.propertyId!),
        context: context,
      ),
    );
  }

  Widget _buildMessagesList(ChatMessagesLoaded state) {
    // Sort server messages: newest first (for reverse ListView)
    final serverMessages = List<ChatMessage>.from(state.messages)
      ..sort((a, b) {
        final aTime = a.dateTime ?? DateTime.now();
        final bTime = b.dateTime ?? DateTime.now();
        return bTime.compareTo(aTime); // Reversed: newest first
      });
    
    // Combine server messages with pending messages (pending at top in reversed list = bottom visually)
    final totalCount = serverMessages.length + 
                       state.pendingMessages.length + 
                       (state.isLoadingMore ? 1 : 0);
    
    return ListView.builder(
      controller: _scrollController,
      reverse: true, // Start from bottom like WhatsApp
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      itemCount: totalCount,
      itemBuilder: (context, index) {
        // Pending messages come first in reversed list (appear at bottom)
        if (index < state.pendingMessages.length) {
          final pendingIndex = state.pendingMessages.length - 1 - index;
          final pending = state.pendingMessages[pendingIndex];
          return _buildPendingMessageBubble(pending);
        }
        
        final adjustedIndex = index - state.pendingMessages.length;
        
        // Loading indicator at end (appears at top when scrolling up)
        if (state.isLoadingMore && adjustedIndex == serverMessages.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CustomProgressIndicator()),
          );
        }

        if (adjustedIndex >= serverMessages.length) {
          return const SizedBox.shrink();
        }

        final message = serverMessages[adjustedIndex];
        final showDate = _shouldShowDateReversed(serverMessages, adjustedIndex);
        final showTail = _shouldShowTailReversed(serverMessages, adjustedIndex, state.pendingMessages.isNotEmpty);

        return Column(
          children: [
            ChatMessageBubble(
              message: message,
              showTail: showTail,
            ),
            if (showDate && message.dateTime != null)
              ChatDateSeparator(date: message.dateTime!),
          ],
        );
      },
    );
  }

  bool _shouldShowDateReversed(List<ChatMessage> messages, int index) {
    // In reversed list, we show date separator AFTER the message (which appears above it)
    if (index == messages.length - 1) return true;
    
    final current = messages[index].dateTime;
    final next = messages[index + 1].dateTime; // Next in list = previous in time
    
    if (current == null || next == null) return false;
    
    return current.day != next.day ||
           current.month != next.month ||
           current.year != next.year;
  }

  bool _shouldShowTailReversed(List<ChatMessage> messages, int index, bool hasPending) {
    // First message in reversed list (newest) - check if there are pending messages
    if (index == 0 && hasPending) {
      return messages[index].messageDirection != 'sender';
    }
    
    if (index == 0) return true;
    
    final current = messages[index];
    final previous = messages[index - 1]; // Previous in list = next in time
    
    return current.messageDirection != previous.messageDirection;
  }

  Widget _buildPendingMessageBubble(PendingMessage pending) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        margin: const EdgeInsetsDirectional.only(start: 60, end: 12, top: 2, bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              pending.content,
              style: getRegularStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size14,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  DateFormat('h:mm a', 'ar').format(pending.createdAt),
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size10,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
                const SizedBox(width: 4),
                _buildStatusIcon(pending.status),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIcon(PendingStatus status) {
    switch (status) {
      case PendingStatus.sending:
        return SizedBox(
          width: 14,
          height: 14,
          child: CircularProgressIndicator(
            strokeWidth: 1.5,
            color: Colors.white.withOpacity(0.7),
          ),
        );
      case PendingStatus.sent:
        return Icon(
          Icons.done,
          size: 16,
          color: Colors.white.withOpacity(0.7),
        );
      case PendingStatus.failed:
        return Icon(
          Icons.error_outline,
          size: 16,
          color: Colors.red[300],
        );
    }
  }

  void _sendMessage(String text) {
    if (_contact.userId == null) return;
    
    context.read<ChatMessagesCubit>().sendMessage(
      userId: _contact.userId!,
      message: text,
    );
  }

  void _showUnlockDialog(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final appStateService = getIt<AppStateService>();
    
    // Check if user is logged in
    if (!appStateService.isLoggedIn()) {
      CustomSnackbar.showError(
        context: context,
        message: loc.login_required,
      );
      return;
    }
    
    // Check package availability
    final myPackageCubit = getIt<MyPackageCubit>();
    final packageState = myPackageCubit.state;
    
    // If package not loaded yet, load it first
    if (packageState is MyPackageInitial || packageState is MyPackageLoading) {
      myPackageCubit.loadPackage();
      // Show loading and wait
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => BlocProvider.value(
          value: myPackageCubit,
          child: BlocListener<MyPackageCubit, MyPackageState>(
            listener: (ctx, state) {
              Navigator.of(dialogContext).pop();
              if (state is MyPackageSuccess) {
                _checkPackageAndShowUnlock(context, state);
              } else if (state is MyPackageEmpty) {
                _showNoPackageDialog(context);
              } else if (state is MyPackageError) {
                CustomSnackbar.showError(
                  context: context,
                  message: state.message,
                );
              }
            },
            child: Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: const Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomProgressIndicator(),
                    SizedBox(height: 16),
                    Text('جاري التحقق من الباقة...'),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      return;
    }
    
    if (packageState is MyPackageEmpty) {
      _showNoPackageDialog(context);
      return;
    }
    
    if (packageState is MyPackageSuccess) {
      _checkPackageAndShowUnlock(context, packageState);
      return;
    }
    
    // Fallback - show unlock dialog anyway
    _showUnlockDialogInternal(context);
  }

  void _checkPackageAndShowUnlock(BuildContext context, MyPackageSuccess packageState) {
    final package = packageState.package;
    
    // Check if package is expired
    if (package.isExpired) {
      _showNoPackageDialog(context);
      return;
    }
    
    // Find messages quota in package usage details
    final messagesUsage = package.packageUsageDetails.firstWhere(
      (detail) => detail.titleEn.toLowerCase().contains('message') || 
                  detail.titleAr.contains('رسائل') ||
                  detail.titleAr.contains('رسالة'),
      orElse: () => package.packageUsageDetails.isNotEmpty 
          ? package.packageUsageDetails.first 
          : throw Exception('No usage details'),
    );
    
    // Check if messages quota is exhausted
    if (messagesUsage.isExhausted) {
      _showNoMessagesQuotaDialog(context);
      return;
    }
    
    // Package available and has messages quota - show unlock dialog
    _showUnlockDialogInternal(context);
  }

  void _showNoPackageDialog(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (dialogContext) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.card_membership_outlined,
                  size: 35,
                  color: Colors.red[700],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                loc.no_package_title,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                loc.no_package_for_chat,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        loc.cancelButton,
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const PackagesPage(),
                            context: context,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        loc.buy_package,
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: Colors.white,
                        ),
                      ),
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

  void _showNoMessagesQuotaDialog(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (dialogContext) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.message_outlined,
                  size: 35,
                  color: Colors.orange[700],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                loc.no_messages_quota_title,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                loc.no_messages_quota_description,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        loc.cancelButton,
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        Navigator.push(
                          context,
                          PageRoutes.slideAuto(
                            page: const AddonsPage(),
                            context: context,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        loc.buy_addons,
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size14,
                          color: Colors.white,
                        ),
                      ),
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

  void _showUnlockDialogInternal(BuildContext context) {
    UnlockChatDialog.show(
      context,
      leadId: _contact.leadId,
      userName: _contact.userName,
      onSuccess: () async {
        // Refresh contacts list to get updated data with real user info
        await getIt<ChatContactsCubit>().loadContacts(forceRefresh: true);
        
        // Check if widget is still mounted
        if (!mounted) return;
        
        // Get updated contact from refreshed list
        final contactsState = getIt<ChatContactsCubit>().state;
        if (contactsState is ChatContactsLoaded) {
          final updatedContact = contactsState.contacts.firstWhere(
            (c) => c.leadId == _contact.leadId,
            orElse: () => _contact,
          );
          
          // Update local contact state with fresh data from API
          setState(() {
            _contact = ChatContact(
              leadId: updatedContact.leadId,
              personPosition: updatedContact.personPosition,
              leadStatus: 'yes',
              userId: updatedContact.userId,
              userName: updatedContact.userName,
              userImage: updatedContact.userImage,
              unreadCount: updatedContact.unreadCount,
              messageContent: updatedContact.messageContent,
              propertySlug: updatedContact.propertySlug,
              propertyId: updatedContact.propertyId,
              phone: updatedContact.phone,
            );
          });
          
          // Load messages with the updated userId
          if (updatedContact.userId != null && mounted) {
            context.read<ChatMessagesCubit>().loadMessages(
              contactId: updatedContact.userId!,
              refresh: true,
            );
          }
        }
      },
    );
  }
}
