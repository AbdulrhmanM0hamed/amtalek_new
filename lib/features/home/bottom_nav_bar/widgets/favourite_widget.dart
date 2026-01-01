import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../data/models/property_model.dart';

class FavouriteWidget extends StatefulWidget {
  final PropertyModel model;

  const FavouriteWidget({super.key, required this.model});

  @override
  State<FavouriteWidget> createState() => _FavouriteWidgetState();
}

class _FavouriteWidgetState extends State<FavouriteWidget> {
  bool isFavourite = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          isFavourite = !isFavourite;
        });
        // يمكن إضافة منطق حفظ المفضلة هنا لاحقاً
      },
      child: Icon(
        isFavourite ? Icons.favorite : Icons.favorite_border,
        size: 24,
        color: isFavourite ? AppColors.primary : AppColors.textLight,
      ),
    );
  }
}
