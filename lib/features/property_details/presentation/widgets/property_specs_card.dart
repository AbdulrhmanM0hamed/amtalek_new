import 'package:flutter/material.dart';
import '../../../../generated/app_localizations.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../data/models/property_details_model.dart';

class PropertySpecsCard extends StatelessWidget {
  final List<PropertyInput>? inputs;
  final PropertyCategory? category;
  final PropertyType? propertyType;

  const PropertySpecsCard({
    super.key,
    this.inputs,
    this.category,
    this.propertyType,
  });

  // Get icon for input key
  IconData _getIconForKey(String key) {
    final lowerKey = key.toLowerCase();
    if (lowerKey.contains('bedroom') || lowerKey.contains('bed')) {
      return Icons.bed;
    } else if (lowerKey.contains('bathroom') || lowerKey.contains('bath')) {
      return Icons.bathtub;
    } else if (lowerKey.contains('size') || lowerKey.contains('area')) {
      return Icons.square_foot;
    } else if (lowerKey.contains('floor')) {
      return Icons.layers;
    } else if (lowerKey.contains('kitchen')) {
      return Icons.kitchen;
    } else if (lowerKey.contains('living') || lowerKey.contains('room')) {
      return Icons.living;
    } else if (lowerKey.contains('garage')) {
      return Icons.garage;
    } else if (lowerKey.contains('apartment')) {
      return Icons.apartment;
    }
    return Icons.info_outline;
  }

  // Get color for input key
  Color _getColorForKey(String key) {
    final lowerKey = key.toLowerCase();
    if (lowerKey.contains('bedroom') || lowerKey.contains('bed')) {
      return const Color(0xFF6366F1);
    } else if (lowerKey.contains('bathroom') || lowerKey.contains('bath')) {
      return const Color(0xFFEC4899);
    } else if (lowerKey.contains('size') || lowerKey.contains('area')) {
      return const Color(0xFF10B981);
    } else if (lowerKey.contains('floor')) {
      return const Color(0xFFF59E0B);
    } else if (lowerKey.contains('kitchen')) {
      return const Color(0xFF8B5CF6);
    } else if (lowerKey.contains('living') || lowerKey.contains('room')) {
      return const Color(0xFF06B6D4);
    } else if (lowerKey.contains('garage')) {
      return const Color(0xFFFFD700);
    } else if (lowerKey.contains('apartment')) {
      return const Color(0xFF14B8A6);
    }
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) {
      return const Center(child: CircularProgressIndicator());
    }

    // Build list of spec items from inputs
    final List<Widget> specItems = [];
    
    // Add category if available
    if (category != null) {
      specItems.add(_buildSpecItem(
        icon: Icons.category,
        label: l10n.propertyType,
        value: category!.name,
        color: const Color(0xFF06B6D4),
      ));
    }

    // Add property type if available
    if (propertyType != null) {
      specItems.add(_buildSpecItem(
        icon: Icons.home,
        label: propertyType!.type,
        value: propertyType!.name,
        color: const Color(0xFF8B5CF6),
      ));
    }

    // Add inputs from API
    if (inputs != null) {
      for (final input in inputs!) {
        specItems.add(_buildSpecItem(
          icon: _getIconForKey(input.key),
          label: input.key,
          value: input.value,
          color: _getColorForKey(input.key),
        ));
      }
    }

    if (specItems.isEmpty) {
      return const SizedBox.shrink();
    }
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      padding: const EdgeInsets.all(20),
    
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.home_work,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                l10n.propertySpecs,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.8,
            children: specItems,
          ),
        ],
      ),
    );
  }

  Widget _buildSpecItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha:0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha:0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: getRegularStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: getBoldStyle(
                    fontFamily: FontConstant.cairo,
                    fontSize: FontSize.size14,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
