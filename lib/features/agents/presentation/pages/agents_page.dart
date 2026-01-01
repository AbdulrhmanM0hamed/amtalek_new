import 'package:amtalek_new/core/error_widgets/api_error_widget.dart';
import 'package:amtalek_new/core/services/service_locator.dart';
import 'package:amtalek_new/core/utils/common/custom_app_bar.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../widgets/agent_card.dart';
import '../widgets/developer_card.dart';
import '../widgets/agents_shimmer.dart';
import '../widgets/agents_search_bar.dart';
import '../widgets/empty_agents_widget.dart';
import '../cubit/agents_cubit.dart';
import '../cubit/agents_state.dart';
import '../../data/models/agents.dart';
import '../../../../generated/app_localizations.dart';
import '../../../location/presentation/cubit/location_cubit.dart';

class AgentsPage extends StatelessWidget {
  const AgentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get saved country ID from LocationCubit
    final locationCubit = getIt<LocationCubit>();
    final countryId = locationCubit.getSavedCountryId();
    
    return BlocProvider(
      create: (context) => getIt<AgentsCubit>()..fetchAgents(countryId: countryId),
      child: const _AgentsPageContent(),
    );
  }
}

class _AgentsPageContent extends StatefulWidget {
  const _AgentsPageContent();

  @override
  State<_AgentsPageContent> createState() => _AgentsPageContentState();
}

class _AgentsPageContentState extends State<_AgentsPageContent>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late ScrollController _scrollController;

  // Filter Variables
  String? _vendorTypeFilter; // 'broker' or 'developer' or null for all

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _scrollController = ScrollController();
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));
    
    _animationController.forward();
    
    // Listen to scroll for pagination
    _scrollController.addListener(_onScroll);
    
    // Listen to tab changes
    _tabController.addListener(_onTabChanged);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      final cubit = context.read<AgentsCubit>();
      cubit.fetchMoreAgents();
    }
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging) return;
    
    String? vendorType;
    switch (_tabController.index) {
      case 0:
        vendorType = null; // All
        break;
      case 1:
        vendorType = 'broker'; // Agents only
        break;
      case 2:
        vendorType = 'developer'; // Developers only
        break;
    }
    
    // Update local filter for UI
    setState(() {
      _vendorTypeFilter = vendorType;
    });
    
    // Call API with vendor_type filter
    context.read<AgentsCubit>().setVendorType(vendorType);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _animationController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.agents_developers,
        automaticallyImplyLeading: false,
      ),
      body: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: SafeArea(
              child: Column(
                children: [
                  _buildSearchSection(),
                  _buildTabBar(),
                  Expanded(
                    child: BlocBuilder<AgentsCubit, AgentsState>(
                      builder: (context, state) {
                        // عرض shimmer للحالة الأولية والتحميل
                        if (state is AgentsInitial || state is AgentsLoading) {
                          return const AgentsShimmer();
                        } else if (state is AgentsError) {
                          return ApiErrorWidget(
                            exception: state.exception,
                            onRetry: () => context.read<AgentsCubit>().retry(),
                          );
                        } else if (state is AgentsLoaded || state is AgentsLoadingMore) {
                          final agents = state is AgentsLoaded
                              ? state.agents
                              : (state as AgentsLoadingMore).currentAgents;
                          
                          // عرض Empty State إذا لم توجد نتائج
                          if (agents.isEmpty) {
                            final cubit = context.read<AgentsCubit>();
                            return EmptyAgentsWidget(
                              searchKeyword: cubit.currentKeyword,
                              onClearSearch: () => cubit.clearSearch(),
                            );
                          }
                          
                          return _buildAgentsList(
                            agents,
                            state is AgentsLoaded && state.hasMore,
                            state is AgentsLoadingMore,
                          );
                        }
                        return const AgentsShimmer();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
    );
  }

  Widget _buildSearchSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: AgentsSearchBar(
        onSearch: (keyword) {
          context.read<AgentsCubit>().fetchAgents(keyword: keyword);
        },
        onFilterTap: () {
          // TODO: Add filter functionality
        },
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: const LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.primarySecondary,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.grey[600],
        labelStyle: const TextStyle(
          fontFamily: FontConstant.cairo,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: FontConstant.cairo,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        tabs: [
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FaIcon(FontAwesomeIcons.users, size: 16),
                const SizedBox(width: 6),
                Text(AppLocalizations.of(context)!.all_label),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FaIcon(FontAwesomeIcons.userTie, size: 16),
                const SizedBox(width: 6),
                Text(AppLocalizations.of(context)!.agents_label),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FaIcon(FontAwesomeIcons.building, size: 16),
                const SizedBox(width: 6),
                Text(AppLocalizations.of(context)!.developers_label),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAgentsList(List<Agent> allAgents, bool hasMore, bool isLoadingMore) {
    // API returns filtered results based on vendor_type, no local filtering needed
    // Separate brokers and developers for display
    final brokers = allAgents.where((a) => a.isBroker).toList();
    final developers = allAgents.where((a) => a.isDeveloper).toList();

    return RefreshIndicator(
      onRefresh: () async {
        context.read<AgentsCubit>().fetchAgents(refresh: true);
      },
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Show brokers if in "All" or "Agents" tab
          if (_vendorTypeFilter == null || _vendorTypeFilter == 'broker') ...[
            if (brokers.isNotEmpty) ...[
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                sliver: SliverToBoxAdapter(
                  child: _buildSectionTitle(AppLocalizations.of(context)!.featured_agents, FontAwesomeIcons.userTie),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.71,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => AgentCard(agent: brokers[index]),
                    childCount: brokers.length,
                  ),
                ),
              ),
            ],
          ],

          // Show developers if in "All" or "Developers" tab
          if (_vendorTypeFilter == null || _vendorTypeFilter == 'developer') ...[
            if (developers.isNotEmpty) ...[
              SliverPadding(
                padding: EdgeInsets.fromLTRB(20, _vendorTypeFilter == null ? 32 : 20, 20, 16),
                sliver: SliverToBoxAdapter(
                  child: _buildSectionTitle(AppLocalizations.of(context)!.featured_developers, FontAwesomeIcons.building),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.71,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => DeveloperCard(developer: developers[index]),
                    childCount: developers.length,
                  ),
                ),
              ),
            ],
          ],

          // Loading more indicator
          if (isLoadingMore)
            const SliverToBoxAdapter(
              child: LoadingMoreShimmer(),
            ),

          // Bottom spacing
          const SliverToBoxAdapter(
            child: SizedBox(height: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: FaIcon(
            icon,
            size: 16,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontFamily: FontConstant.cairo,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.charcoalGray,
          ),
        ),
      ],
    );
  }
}
