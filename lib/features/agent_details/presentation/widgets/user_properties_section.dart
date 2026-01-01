import 'package:amtalek_new/core/utils/navigation/custom_page_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/animations/custom_progress_indcator.dart';
import '../../../../core/utils/widgets/empty_state_widget_property.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/models/property_card_model.dart';
import '../cubit/company_properties_cubit.dart';
import '../cubit/company_properties_state.dart';
import '../../../home/presentation/widgets/property_card_new.dart';
import '../../../../generated/app_localizations.dart';
import '../pages/company_all_properties_page.dart';

class UserPropertiesSection extends StatelessWidget {
  final int userId;
  final String userName;

  const UserPropertiesSection({
    super.key,
    required this.userId,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<CompanyPropertiesCubit>()
            ..fetchProperties(userId: userId, limit: 10),
      child: Padding(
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
                          colors: [
                            AppColors.primary,
                            AppColors.primarySecondary,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const FaIcon(
                        FontAwesomeIcons.houseChimney,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      AppLocalizations.of(context)!.owner_properties,
                      style: getBoldStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size18,
                        color: AppColors.charcoalGray,
                      ),
                    ),
                  ],
                ),
                BlocBuilder<CompanyPropertiesCubit, CompanyPropertiesState>(
                  builder: (context, state) {
                    if (state is CompanyPropertiesLoaded &&
                        state.meta.total > 0) {
                      return TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            PageRoutes.slideAuto(
                              page: CompanyAllPropertiesPage(
                                userId: userId,
                                companyName: userName,
                              ),
                              context: context,
                            ),
                          );
                        },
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
            BlocBuilder<CompanyPropertiesCubit, CompanyPropertiesState>(
              builder: (context, state) {
                if (state is CompanyPropertiesLoading) {
                  return const SizedBox(
                    height: 300,
                    child: CustomProgressIndicator(size: 80),
                  );
                } else if (state is CompanyPropertiesError) {
                  return EmptyStateWidget(
                    icon: FontAwesomeIcons.triangleExclamation,
                    title: AppLocalizations.of(context)!.error_occurred,
                    message: AppLocalizations.of(
                      context,
                    )!.failed_load_properties,
                    iconColor: Colors.red,
                    height: 300,
                  );
                } else if (state is CompanyPropertiesLoaded) {
                  if (state.properties.isEmpty) {
                    return EmptyStateWidget(
                      icon: FontAwesomeIcons.houseChimney,
                      title: AppLocalizations.of(context)!.no_properties,
                      message: AppLocalizations.of(
                        context,
                      )!.no_properties_available,
                      height: 300,
                    );
                  }
                  return SizedBox(
                    height: 310,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.properties.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: PropertyCardNew(
                            property: PropertyCardModel.fromCompanyProperty(
                              state.properties[index],
                            ),
                          ),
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
      ),
    );
  }
}
