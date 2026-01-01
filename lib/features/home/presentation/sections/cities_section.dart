import 'package:flutter/material.dart';
import '../../data/models/city_model.dart';
import '../widgets/section_header.dart';
import '../widgets/city_card_new.dart';

class CitiesSection extends StatelessWidget {
  final List<CityModel> cities;

  const CitiesSection({
    super.key,
    required this.cities,
  });

  @override
  Widget build(BuildContext context) {
    // التحقق من وجود بيانات
    if (cities.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        SectionHeader(
          title: 'عقارات حسب المدينة',
          subtitle: 'اكتشف العقارات في مدينتك',
          onSeeAllTap: () {},
        ),
        
        // Cities List
        SizedBox(
          height: 240,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: cities.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: 8),
                child: CityCardNew(city: cities[index]),
              );
            },
          ),
        ),
        

      ],
    );
  }
}
