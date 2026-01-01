import 'package:flutter/material.dart';
import '../../../../core/models/property_card_model.dart';
import '../../data/models/property_model.dart';
import '../widgets/section_header.dart';
import '../widgets/property_card_new.dart';

class RentPropertiesSection extends StatelessWidget {
  final List<PropertyModel> rentProperties;

  const RentPropertiesSection({
    super.key,
    required this.rentProperties,
  });

  @override
  Widget build(BuildContext context) {
    // التحقق من وجود بيانات
    if (rentProperties.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Section Header
        SectionHeader(
          title: 'عقارات للإيجار',
          subtitle: 'أفضل العروض الإيجارية',
          onSeeAllTap: () {},
        ),
        
        // Rent Properties List
        SizedBox(
          height: 300,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: rentProperties.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: 8),
                child: PropertyCardNew(
                  property: PropertyCardModel.fromPropertyModel(rentProperties[index]),
                ),
              );
            },
          ),
        ),
        

      ],
    );
  }
}
