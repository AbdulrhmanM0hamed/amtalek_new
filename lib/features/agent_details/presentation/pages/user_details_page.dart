import 'package:amtalek_new/core/error_widgets/api_error_widget.dart';
import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/animations/custom_progress_indcator.dart';
import 'package:amtalek_new/features/agent_details/presentation/cubit/company_details_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../agents/data/models/agents.dart';
import '../cubit/company_details_state.dart';
import '../widgets/agent_hero_header.dart';
import '../widgets/agent_about_section.dart';
import '../widgets/user_properties_section.dart';
import 'package:amtalek_new/generated/app_localizations.dart';

class UserDetailsPage extends StatelessWidget {
  final int userId;
  final Agent? initialAgent;

  const UserDetailsPage({
    super.key,
    required this.userId,
    this.initialAgent,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = getIt<CompanyDetailsCubit>();
        cubit.fetchUserDetails(userId);
        return cubit;
      },
      child: _UserDetailsContent(initialAgent: initialAgent, userId: userId),
    );
  }
}

class _UserDetailsContent extends StatefulWidget {
  final Agent? initialAgent;
  final int userId;

  const _UserDetailsContent({this.initialAgent, required this.userId});

  @override
  State<_UserDetailsContent> createState() => _UserDetailsPageState();
}

class _UserDetailsPageState extends State<_UserDetailsContent>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final ScrollController _scrollController = ScrollController();
  bool _isAppBarExpanded = true;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _fadeController.forward();
    _slideController.forward();

    _scrollController.addListener(() {
      if (_scrollController.offset > 100 && _isAppBarExpanded) {
        setState(() => _isAppBarExpanded = false);
      } else if (_scrollController.offset <= 100 && !_isAppBarExpanded) {
        setState(() => _isAppBarExpanded = true);
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CompanyDetailsCubit, CompanyDetailsState>(
      builder: (context, state) {
        if (state is CompanyDetailsLoading) {
          return Scaffold(body: const CustomProgressIndicator(size: 100));
        }

        if (state is CompanyDetailsError) {
          return Scaffold(
            body: ApiErrorWidget(
              exception: state.exception,
              onRetry: () => context.read<CompanyDetailsCubit>().fetchUserDetails(widget.userId),
            ),
          );
        }

        final agent = state is CompanyDetailsLoaded
            ? state.company
            : widget.initialAgent;

        if (agent == null) {
          return Scaffold(
            body: Center(
              child: Text(AppLocalizations.of(context)!.no_data_available),
            ),
          );
        }

        return Scaffold(
          backgroundColor: Colors.grey[50],
          body: CustomScrollView(
            controller: _scrollController,
            slivers: [
              _buildSliverAppBar(agent),
              SliverToBoxAdapter(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Column(
                      children: [
                        AgentAboutSection(agent: agent, isUser: true),
                        UserPropertiesSection(userId: widget.userId, userName: agent.companyName),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSliverAppBar(Agent agent) {
    return SliverAppBar(
      backgroundColor: AppColors.white,
      foregroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      actions: const [],
      leading: _isAppBarExpanded
          ? null
          : IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: () => Navigator.pop(context),
            ),
      title: _isAppBarExpanded
          ? null
          : Text(
              agent.companyName,
              style: getBoldStyle(
                fontFamily: FontConstant.cairo,
                fontSize: FontSize.size20,
                color: AppColors.black,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
      expandedHeight: 300,
      floating: false,
      pinned: true,
      snap: false,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            AgentHeroHeader(agent: agent),
            PositionedDirectional(
              top: 20,
              start: 16,
              child: SafeArea(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: .4),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              top: 20,
              end: 16,
              child: SafeArea(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: .4),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: () {
                      // Share functionality
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
        centerTitle: true,
        titlePadding: const EdgeInsets.only(left: 16, right: 72, bottom: 16),
        collapseMode: CollapseMode.parallax,
      ),
    );
  }
}
