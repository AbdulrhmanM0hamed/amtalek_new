import 'package:amtalek_new/features/home/data/models/property_model.dart';
import 'package:amtalek_new/features/home/presentation/widgets/property_card_new.dart';
import 'package:flutter/material.dart';
import '../../../../core/models/property_card_model.dart';
import '../widgets/section_header.dart';

class LatestPropertiesSection extends StatelessWidget {
  final List<PropertyModel> properties;

  const LatestPropertiesSection({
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
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Section Header
        SectionHeader(
          title: 'احدث الشقق العقارية',
          subtitle: 'أحدث الشقق العقارية',
          onSeeAllTap: () {},
        ),
        
        // Projects List
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: properties.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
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
