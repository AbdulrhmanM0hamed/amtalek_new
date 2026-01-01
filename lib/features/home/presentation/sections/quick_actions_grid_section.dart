import 'package:amtalek_new/core/utils/navigation/custom_page_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import '../widgets/section_header.dart';
import '../../../search/presentation/pages/advanced_search_page.dart';

class QuickActionsGridSection extends StatelessWidget {
  const QuickActionsGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _QuickActionItem(
        icon: FontAwesomeIcons.magnifyingGlass,
        title: 'ابحث عن عقارك',
        subtitle: 'ابحث حسب الموقع، السعر، والمساحة',
        color: AppColors.primary,
        isPrimary: true,
      ),
      _QuickActionItem(
        icon: FontAwesomeIcons.city,
        title: 'مشاريع عقارية',
        subtitle: 'أحدث المشاريع السكنية والاستثمارية',
        color: const Color(0xFF10B981),
      ),
      _QuickActionItem(
        icon: FontAwesomeIcons.buildingUser,
        title: 'كمبوندات سكنية',
        subtitle: 'حياة متكاملة داخل مجمعات سكنية',
        color: const Color(0xFFF59E0B),
      ),
      _QuickActionItem(
        icon: FontAwesomeIcons.store,
        title: 'عقارات تجارية',
        subtitle: 'محلات ومكاتب وفرص استثمارية',
        color: const Color(0xFF06B6D4),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'اكتشف العقارات',
          subtitle: 'اختر نوع العقار الذي تبحث عنه',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 2.1,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return _QuickActionCard(item: item);
            },
          ),
        ),
      ],
    );
  }
}

class _QuickActionItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool isPrimary;

  const _QuickActionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    this.isPrimary = false,
  });
}

class _QuickActionCard extends StatelessWidget {
  final _QuickActionItem item;

  const _QuickActionCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final bool isPrimary = item.isPrimary;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: isPrimary
          ? () => _openSearchBottomSheet(context)
          : null,
      child: Container(
        decoration: BoxDecoration(
          gradient: isPrimary
              ? LinearGradient(
                  colors: [
                    item.color,
                    item.color.withValues(alpha: 0.85),
                  ],
                )
              : null,
          color: isPrimary ? null : AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: isPrimary
              ? null
              : Border.all(
                  color: item.color.withValues(alpha: 0.25),
                  width: 1,
                ),
          boxShadow: [
            BoxShadow(
              color: isPrimary
                  ? item.color.withValues(alpha: 0.35)
                  : AppColors.black.withValues(alpha: 0.12),
              blurRadius: isPrimary ? 10 : 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isPrimary
                      ? Colors.white.withValues(alpha: 0.2)
                      : item.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: FaIcon(
                  item.icon,
                  color: isPrimary ? Colors.white : item.color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.title,
                      style: getBoldStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size13,
                        color:
                            isPrimary ? Colors.white : AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.subtitle,
                      style: getRegularStyle(
                        fontFamily: FontConstant.cairo,
                        fontSize: FontSize.size11,
                        color: isPrimary
                            ? Colors.white.withValues(alpha: 0.9)
                            : AppColors.textLight70,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Open advanced search page with bottom sheet
  void _openSearchBottomSheet(BuildContext context) {
    Navigator.push(
      context,
      PageRoutes.slideAuto(
        page:  AdvancedSearchPage(openBottomSheetOnLoad: true) , context: context,
      ),
    );
  }
}
