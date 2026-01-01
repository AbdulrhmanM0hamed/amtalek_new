import 'package:amtalek_new/features/home/presentation/widgets/property_card_horizontal.dart';
import 'package:flutter/material.dart';
import '../../data/models/property_model.dart';
import '../widgets/section_header.dart';

class VillasGridSection extends StatelessWidget {
  final List<PropertyModel> villas;

  const VillasGridSection({
    super.key,
    required this.villas,
  });

  @override
  Widget build(BuildContext context) {
    // التحقق من وجود بيانات
    if (villas.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Section Header
        SectionHeader(
          title: ' احدث الشقق السكنية',
          subtitle: 'فيلات بتصميمات عصرية',
          onSeeAllTap: () {},
        ),
        
        // Villas Grid
        SizedBox(
          height: 384,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildVillasGrid(villas),
            ),
          ),
        ),
        
      ],
    );
  }

  List<Widget> _buildVillasGrid(List<PropertyModel> villas) {
    // تقسيم الفيلات إلى 3 صفوف
    List<List<PropertyModel>> rows = [[], [], []];

    for (int i = 0; i < villas.length; i++) {
      rows[i % 3].add(villas[i]);
    }

    // بناء الأعمدة
    List<Widget> columns = [];

    int maxLength = rows
        .map((row) => row.length)
        .reduce((a, b) => a > b ? a : b);

    for (int colIndex = 0; colIndex < maxLength; colIndex++) {
      columns.add(
        Column(
          children: [
            // Row 1
            if (rows[0].length > colIndex)
              SizedBox(
                width: 340,
                height: 120,
                child: PropertyCardHorizontal(property: rows[0][colIndex]),
              )
            else
              const SizedBox(width: 340, height: 120),
            const SizedBox(height: 12),

            // Row 2
            if (rows[1].length > colIndex)
              SizedBox(
                width: 340,
                height: 120,
                child: PropertyCardHorizontal(property: rows[1][colIndex]),
              )
            else
              const SizedBox(width: 340, height: 120),
            const SizedBox(height: 12),

            // Row 3
            if (rows[2].length > colIndex)
              SizedBox(
                width: 340,
                height: 120,
                child: PropertyCardHorizontal(property: rows[2][colIndex]),
              )
            else
              const SizedBox(width: 340, height: 120),
          ],
        ),
      );

      if (colIndex < maxLength - 1) {
        columns.add(const SizedBox(width: 12));
      }
    }

    return columns;
  }
}
