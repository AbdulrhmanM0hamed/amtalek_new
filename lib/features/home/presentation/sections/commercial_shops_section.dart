import 'package:flutter/material.dart';
import '../../data/models/property_model.dart';
import '../widgets/section_header.dart';
import '../widgets/property_card_grid.dart';

class CommercialShopsSection extends StatelessWidget {
  final List<PropertyModel> properties;

  const CommercialShopsSection({
    super.key,
    required this.properties,
  });

  @override
  Widget build(BuildContext context) {
    final shops = properties.where((p) => p.propertyType == 'محل').toList();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        SectionHeader(
          title: 'محلات تجارية',
          subtitle: 'فرص استثمارية مميزة',
          onSeeAllTap: () {},
        ),
        
        // Commercial Shops Grid
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.53,
            ),
            itemCount: shops.length >= 4 ? 4 : shops.length,
            itemBuilder: (context, index) {
              if (shops.length >= 4) {
                return PropertyCardGrid(property: shops[index]);
              }
              return PropertyCardGrid(property: properties[index]);
            },
          ),
        ),
  
      ],
    );
  }
}
