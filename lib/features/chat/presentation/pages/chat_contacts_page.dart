import 'package:amtalek_new/core/utils/navigation/custom_page_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/error_widgets/generic_error_widget.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../generated/app_localizations.dart';
import '../../data/models/chat_models.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import '../widgets/chat_contact_card.dart';
import '../widgets/chat_empty_state.dart';
import 'chat_messages_page.dart';

class ChatContactsPage extends StatefulWidget {
  const ChatContactsPage({super.key});

  @override
  State<ChatContactsPage> createState() => _ChatContactsPageState();
}

class _ChatContactsPageState extends State<ChatContactsPage> {
  @override
  void initState() {
    super.initState();
    // Load contacts using singleton cubit (will use cache if available)
    getIt<ChatContactsCubit>().loadContacts();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocProvider.value(
      value: getIt<ChatContactsCubit>(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            loc.chat_title,
            style: getBoldStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size18,
              color: AppColors.textPrimary,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 1,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: BlocBuilder<ChatContactsCubit, ChatContactsState>(
          builder: (context, state) {
            if (state is ChatContactsLoading) {
              return const Center(child: CustomProgressIndicator());
            }

            if (state is ChatContactsError) {
              return GenericErrorWidget(
                errorType: state.exception.errorType,
                serverMessage: state.exception.message,
                onRetry: () => context.read<ChatContactsCubit>().loadContacts(forceRefresh: true),
              );
            }

            if (state is ChatContactsLoaded) {
              if (state.contacts.isEmpty) {
                return const ChatEmptyState(isContactsList: true);
              }

              return Stack(
                children: [
                  RefreshIndicator(
                    onRefresh: () async {
                      context.read<ChatContactsCubit>().loadContacts(forceRefresh: true);
                    },
                    child: ListView.builder(
                      itemCount: state.contacts.length,
                      itemBuilder: (context, index) {
                        final contact = state.contacts[index];
                        return ChatContactCard(
                          contact: contact,
                          onTap: () => _openChat(context, contact),
                        );
                      },
                    ),
                  ),
                  // Show subtle loading indicator when refreshing
                  if (state.isRefreshing)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: LinearProgressIndicator(
                        backgroundColor: Colors.transparent,
                        color: AppColors.primary.withValues(alpha: 0.5),
                      ),
                    ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  void _openChat(BuildContext context, ChatContact contact) {
    Navigator.push(
      context,
      PageRoutes.slideAuto(
        page: ChatMessagesPage(contact: contact),
        context: context,
      ),
    ).then((_) {
      // Silent refresh when returning (no loading indicator)
      if (mounted) {
        getIt<ChatContactsCubit>().silentRefresh();
      }
    });
  }
}
