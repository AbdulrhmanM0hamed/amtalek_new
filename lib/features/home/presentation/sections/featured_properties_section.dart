import 'package:flutter/material.dart';
import '../../../../core/models/property_card_model.dart';
import '../../data/models/property_model.dart';
import '../widgets/section_header.dart';
import '../widgets/property_card_new.dart';

class FeaturedPropertiesSection extends StatelessWidget {
  final List<PropertyModel> featuredProperties;

  const FeaturedPropertiesSection({
    super.key,
    required this.featuredProperties,
  });

  @override
  Widget build(BuildContext context) {
    // التحقق من وجود بيانات
    if (featuredProperties.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        SectionHeader(
          title: 'عقارات مميزة',
          subtitle: 'اختيارات خاصة لك',
          onSeeAllTap: () {},
        ),
        
        // Properties List
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: featuredProperties.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: PropertyCardNew(
                  property: PropertyCardModel.fromPropertyModel(featuredProperties[index]),
                ),
              );
            },
          ),
        ),
        

      ],
    );
  }
}
