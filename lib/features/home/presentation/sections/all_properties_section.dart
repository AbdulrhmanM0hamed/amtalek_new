import 'package:flutter/material.dart';
import '../../../../core/models/property_card_model.dart';
import '../../data/models/property_model.dart';
import '../widgets/section_header.dart';
import '../widgets/property_card_new.dart';

class AllPropertiesSection extends StatelessWidget {
  final List<PropertyModel> properties;

  const AllPropertiesSection({
    super.key,
    required this.properties,
  });

  @override
  Widget build(BuildContext context) {
    // التحقق من وجود بيانات
    if (properties.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        SectionHeader(
          title: 'جميع العقارات',
          subtitle: 'تصفح كل العقارات المتاحة',
          onSeeAllTap: () {},
        ),
        
        // All Properties List
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: properties.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: PropertyCardNew(
                  property: PropertyCardModel.fromPropertyModel(properties[index]),
                ),
              );
            },
          ),
        ),
        
      ],
    );
  }
}
