import 'package:amtalek_new/core/utils/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';

class BottomNavigationItemWidget extends StatelessWidget {
  final String title;
  final Function() onClick;
  final Widget icon;
  final Color color;
  final bool isSelected;

  const BottomNavigationItemWidget({
    super.key,
    required this.title,
    required this.onClick,
    required this.icon,
    required this.color,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: onClick,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(height: 2),
          Text(
            title,
            style: getBoldStyle(
              fontFamily: FontConstant.cairo,
              fontSize: FontSize.size12,
              color: isSelected ? AppColors.primary : Colors.grey[600]!,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
