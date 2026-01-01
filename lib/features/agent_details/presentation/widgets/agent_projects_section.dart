import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/utils/widgets/empty_state_widget_property.dart';
import '../../../agents/data/models/agents.dart';
import '../cubit/company_projects_cubit.dart';
import '../cubit/company_projects_state.dart';
import '../cubit/project_regions_cubit.dart';
import '../cubit/project_regions_state.dart';
import 'agent_project_card.dart';
import '../../../../generated/app_localizations.dart';

class AgentProjectsSection extends StatefulWidget {
  final Agent agent;

  const AgentProjectsSection({super.key, required this.agent});

  @override
  State<AgentProjectsSection> createState() => _AgentProjectsSectionState();
}

class _AgentProjectsSectionState extends State<AgentProjectsSection> {
  int? _selectedRegionId;
  String? _selectedForWhat;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    child: const FaIcon(FontAwesomeIcons.building, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    AppLocalizations.of(context)!.developer_projects,
                    style: getBoldStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size18,
                      color: AppColors.charcoalGray,
                    ),
                  ),
                ],
              ),
                BlocBuilder<CompanyProjectsCubit, CompanyProjectsState>(
                  builder: (context, state) {
                    if (state is CompanyProjectsLoaded && state.meta.total > 0) {
                      return TextButton(
                        onPressed: () {},
                        child: Text(
                          '${AppLocalizations.of(context)!.view_all} (${state.meta.total})',
                          style: getBoldStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: AppColors.primary,
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Filters
            _buildFilters(),
            
            const SizedBox(height: 16),
            
            BlocBuilder<CompanyProjectsCubit, CompanyProjectsState>(
              builder: (context, state) {
                if (state is CompanyProjectsLoading) {
                  return const SizedBox(
                    height: 300,
                    child: CustomProgressIndicator(size: 80),
                  );
                } else if (state is CompanyProjectsError) {
                  return EmptyStateWidget(
                    icon: FontAwesomeIcons.triangleExclamation,
                    title: AppLocalizations.of(context)!.error_occurred,
                    message: AppLocalizations.of(context)!.failed_load_projects,
                    iconColor: Colors.red,
                    height: 300,
                  );
                } else if (state is CompanyProjectsLoaded) {
                  if (state.projects.isEmpty) {
                    return EmptyStateWidget(
                      icon: FontAwesomeIcons.building,
                      title: AppLocalizations.of(context)!.no_projects,
                      message: AppLocalizations.of(context)!.no_projects_available,
                      height: 300,
                    );
                  }
                  return SizedBox(
                    height: 300,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.projects.length,
                      itemBuilder: (context, index) {
                        return CompanyProjectCard(
                          project: state.projects[index],
                        );
                      },
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      );
   
  }

  Widget _buildFilters() {
    return Row(
      children: [
        Expanded(
          child: BlocBuilder<ProjectRegionsCubit, ProjectRegionsState>(
            builder: (context, state) {
              if (state is ProjectRegionsLoaded) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                  ),
                  child: DropdownButton<int?>(
                    value: _selectedRegionId,
                    isExpanded: true,
                    underline: const SizedBox(),
                    hint: Text(
                      AppLocalizations.of(context)!.choose_region,
                      style: getRegularStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size14,
                        color: Colors.grey[600]!,
                      ),
                    ),
                    items: [
                      DropdownMenuItem<int?>(
                        value: null,
                        child: Text(
                          AppLocalizations.of(context)!.all_regions,
                          style: getRegularStyle(
                            fontFamily: FontConstant.cairo,
                            fontSize: FontSize.size14,
                            color: AppColors.charcoalGray,
                          ),
                        ),
                      ),
                      ...state.regions.map((region) {
                        return DropdownMenuItem<int?>(
                          value: region.id,
                          child: Text(
                            Localizations.localeOf(context).languageCode == 'ar' 
                                ? region.titleAr 
                                : region.titleEn,
                            style: getRegularStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: FontSize.size14,
                              color: AppColors.charcoalGray,
                            ),
                          ),
                        );
                      }),
                    ],
                    onChanged: (value) {
                      setState(() => _selectedRegionId = value);
                      _applyFilters();
                    },
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
            ),
            child: DropdownButton<String?>(
              value: _selectedForWhat,
              isExpanded: true,
              underline: const SizedBox(),
              hint: Text(
                AppLocalizations.of(context)!.property_type,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: Colors.grey[600]!,
                ),
              ),
              items: [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text(
                    AppLocalizations.of(context)!.all_label,
                    style: getRegularStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: AppColors.charcoalGray,
                    ),
                  ),
                ),
                DropdownMenuItem<String?>(
                  value: 'for_sale',
                  child: Text(
                    AppLocalizations.of(context)!.for_sale_label,
                    style: getRegularStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: AppColors.charcoalGray,
                    ),
                  ),
                ),
                DropdownMenuItem<String?>(
                  value: 'for_rent',
                  child: Text(
                    AppLocalizations.of(context)!.for_rent_label,
                    style: getRegularStyle(
                      fontFamily: FontConstant.cairo,
                      fontSize: FontSize.size14,
                      color: AppColors.charcoalGray,
                    ),
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() => _selectedForWhat = value);
                _applyFilters();
              },
            ),
          ),
        ),
      ],
    );
  }

  void _applyFilters() {
    context.read<CompanyProjectsCubit>().fetchProjects(
          vendorId: widget.agent.id,
          forWhat: _selectedForWhat,
          regionId: _selectedRegionId,
          limit: 10,
        );
  }
}
