import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../generated/app_localizations.dart';
import '../../data/models/project_specs_response.dart';

class InstallmentPlansSection extends StatelessWidget {
  final List<PaymentPlan> paymentPlans;

  const InstallmentPlansSection({
    super.key,
    required this.paymentPlans,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withValues(alpha:0.7),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const FaIcon(
                    FontAwesomeIcons.creditCard,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  loc.payment_plans,
                  style: getBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size16,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Horizontal Scrollable Plans
          SizedBox(
            height: 141,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: paymentPlans.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: _buildPlanCard(context, paymentPlans[index], index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(BuildContext context, PaymentPlan plan, int index) {
    final loc = AppLocalizations.of(context)!;
    
    // Get localized plan name based on index
    String getPlanName(int idx) {
      switch (idx) {
        case 0: return loc.installment_plan_1;
        case 1: return loc.installment_plan_2;
        case 2: return loc.installment_plan_3;
        case 3: return loc.installment_plan_4;
        case 4: return loc.installment_plan_5;
        case 5: return loc.installment_plan_6;
        case 6: return loc.installment_plan_7;
        case 7: return loc.installment_plan_8;
        case 8: return loc.installment_plan_9;
        case 9: return loc.installment_plan_10;
        default: return '${loc.payment_plans} ${idx + 1}';
      }
    }
    
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withValues(alpha:0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha:0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Corner decoration
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    AppColors.primary.withValues(alpha:0.9),
                    AppColors.primary.withValues(alpha:0.7),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(14),
                  bottomLeft: Radius.circular(40),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha:0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(
                Icons.star,
                color: Colors.white.withValues(alpha:0.4),
                size: 22,
              ),
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title Row
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary.withValues(alpha:0.9),
                            AppColors.primary.withValues(alpha:0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha:0.15),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const FaIcon(
                        FontAwesomeIcons.fileInvoiceDollar,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        getPlanName(index),
                        style: getBoldStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size15,
                          color: AppColors.primary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Details Row
                Row(
                  children: [
                    // Down Payment
                    Expanded(
                      child: _buildDetailItem(
                        icon: FontAwesomeIcons.percent,
                        label: loc.down_payment,
                        value: '${plan.downPaymentPercentage.toInt()}%',
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Years
                    Expanded(
                      child: _buildDetailItem(
                        icon: FontAwesomeIcons.calendar,
                        label: loc.installment_period,
                        value: '${plan.years} ${loc.years}',
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha:0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FaIcon(
                icon,
                color: color,
                size: 10,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size10,
                  color: AppColors.textLight70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: getBoldStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size13,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
