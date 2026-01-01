import 'package:flutter/material.dart';
import 'custom_image_view.dart';

/// A customizable icon button widget with background, shadow, and various styling options.
/// 
/// This widget provides a consistent icon button implementation with support for:
/// - Custom background colors and shadows
/// - Flexible sizing (24x24 to 32x32)
/// - Rounded corners with configurable border radius
/// - Selected/unselected states with different icons
/// - Tap handling with onPressed callback
/// 
/// @param iconPath - Path to the icon asset (SVG, PNG, etc.)
/// @param onPressed - Callback function triggered when button is pressed
/// @param size - Size of the button (width and height will be equal)
/// @param borderRadius - Corner radius for the button background
/// @param backgroundColor - Background color of the button
/// @param padding - Internal padding around the icon
/// @param isSelected - Whether the button is in selected state
/// @param selectedIconPath - Alternative icon path for selected state
class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    super.key,
    required this.iconPath,
    this.onPressed,
    this.size,
    this.borderRadius,
    this.backgroundColor,
    this.padding,
    this.isSelected,
    this.selectedIconPath,
  });

  /// Path to the icon asset (required)
  final String iconPath;

  /// Callback function when button is pressed
  final VoidCallback? onPressed;

  /// Size of the button (both width and height)
  final double? size;

  /// Border radius for rounded corners
  final double? borderRadius;

  /// Background color of the button
  final Color? backgroundColor;

  /// Internal padding around the icon
  final EdgeInsetsGeometry? padding;

  /// Whether button is in selected state
  final bool? isSelected;

  /// Alternative icon path for selected state
  final String? selectedIconPath;

  @override
  Widget build(BuildContext context) {
    final buttonSize = size ?? 40.0;
    final buttonBorderRadius = borderRadius ?? 16.0;
    final buttonBackgroundColor = backgroundColor ?? Color(0xA3FFFFFF);
    final buttonPadding = padding ?? EdgeInsets.all(2.0);
    final isButtonSelected = isSelected ?? false;

    final currentIconPath = isButtonSelected && selectedIconPath != null
        ? selectedIconPath!
        : iconPath;

    return Container(
      padding: EdgeInsets.all(4),
      width: buttonSize,
      height: buttonSize,
      decoration: BoxDecoration(
        color: buttonBackgroundColor,
        borderRadius: BorderRadius.circular(buttonBorderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha:0.3),
            offset: Offset(0, 4.0),
            blurRadius: 8.0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(buttonBorderRadius),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(buttonBorderRadius),
          child: Container(
            padding: buttonPadding,
            child: Center(
              child: CustomImageView(
                imagePath: currentIconPath,
                height: buttonSize - (buttonPadding.horizontal / 3),
                width: buttonSize - (buttonPadding.horizontal / 3),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
