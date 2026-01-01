import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:math' as math;
import '../../../../core/utils/theme/app_colors.dart';

/// WhatsApp-style chat background with real estate icons pattern
class ChatBackgroundPattern extends StatelessWidget {
  final Widget child;

  const ChatBackgroundPattern({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background pattern
        Positioned.fill(
          child: CustomPaint(
            painter: _RealEstatePatternPainter(),
          ),
        ),
        // Content
        child,
      ],
    );
  }
}

class _RealEstatePatternPainter extends CustomPainter {
  final List<_PatternIcon> _icons = [
    _PatternIcon(FontAwesomeIcons.house, 0),
    _PatternIcon(FontAwesomeIcons.building, 15),
    _PatternIcon(FontAwesomeIcons.key, -10),
    _PatternIcon(FontAwesomeIcons.bed, 25),
    _PatternIcon(FontAwesomeIcons.bath, -20),
    _PatternIcon(FontAwesomeIcons.couch, 30),
    _PatternIcon(FontAwesomeIcons.doorOpen, -15),
    _PatternIcon(FontAwesomeIcons.mapLocationDot, 10),
    _PatternIcon(FontAwesomeIcons.rulerCombined, -25),
    _PatternIcon(FontAwesomeIcons.city, 20),
    _PatternIcon(FontAwesomeIcons.houseChimney, -5),
    _PatternIcon(FontAwesomeIcons.buildingColumns, 35),
    _PatternIcon(FontAwesomeIcons.warehouse, -30),
    _PatternIcon(FontAwesomeIcons.hotel, 5),
    _PatternIcon(FontAwesomeIcons.treeCity, -35),
    _PatternIcon(FontAwesomeIcons.houseLaptop, 40),
    _PatternIcon(FontAwesomeIcons.houseUser, -40),
    _PatternIcon(FontAwesomeIcons.buildingUser, 45),
    _PatternIcon(FontAwesomeIcons.landmark, -45),
    _PatternIcon(FontAwesomeIcons.store, 50),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.03)
      ..style = PaintingStyle.fill;

    // Draw background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFFF5F5F5),
    );

    // Draw pattern grid
    const spacing = 80.0;
    const iconSize = 23.0;
    
    int iconIndex = 0;
    for (double y = 0; y < size.height + spacing; y += spacing) {
      for (double x = 0; x < size.width + spacing; x += spacing) {
        final icon = _icons[iconIndex % _icons.length];
        final rotation = icon.rotation * math.pi / 180;
        
        canvas.save();
        canvas.translate(x + spacing / 2, y + spacing / 2);
        canvas.rotate(rotation);
        
        // Draw icon placeholder (circle with icon color)
        canvas.drawCircle(
          Offset.zero,
          iconSize / 2,
          paint,
        );
        
        canvas.restore();
        iconIndex++;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PatternIcon {
  final IconData icon;
  final double rotation;

  const _PatternIcon(this.icon, this.rotation);
}

/// Widget version with actual icons
class ChatBackgroundWithIcons extends StatelessWidget {
  final Widget child;

  const ChatBackgroundWithIcons({super.key, required this.child});

  static const List<IconData> _realEstateIcons = [
    FontAwesomeIcons.house,
    FontAwesomeIcons.building,
    FontAwesomeIcons.key,
    FontAwesomeIcons.bed,
    FontAwesomeIcons.bath,
    FontAwesomeIcons.couch,
    FontAwesomeIcons.doorOpen,
    FontAwesomeIcons.mapLocationDot,
    FontAwesomeIcons.rulerCombined,
    FontAwesomeIcons.city,
    FontAwesomeIcons.houseChimney,
    FontAwesomeIcons.buildingColumns,
    FontAwesomeIcons.warehouse,
    FontAwesomeIcons.hotel,
    FontAwesomeIcons.treeCity,
    FontAwesomeIcons.houseLaptop,
    FontAwesomeIcons.houseUser,
    FontAwesomeIcons.buildingUser,
    FontAwesomeIcons.landmark,
    FontAwesomeIcons.store,
    FontAwesomeIcons.houseCircleCheck,
    FontAwesomeIcons.buildingCircleCheck,
    FontAwesomeIcons.houseMedical,
    FontAwesomeIcons.buildingWheat,
    
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background color
        Container(color: const Color(0xFFF0F0F0)),
        // Icons pattern
        Positioned.fill(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return _buildIconsGrid(constraints);
            },
          ),
        ),
        // Content
        child,
      ],
    );
  }

  Widget _buildIconsGrid(BoxConstraints constraints) {
    const spacing = 70.0;
    const iconSize = 24.0;
    
    final cols = (constraints.maxWidth / spacing).ceil() + 1;
    final rows = (constraints.maxHeight / spacing).ceil() + 1;
    
    final random = math.Random(42); // Fixed seed for consistent pattern
    
    return Stack(
      children: List.generate(rows * cols, (index) {
        final row = index ~/ cols;
        final col = index % cols;
        final iconIndex = (row * cols + col) % _realEstateIcons.length;
        final rotation = (random.nextDouble() - 0.5) * 0.8; // -0.4 to 0.4 radians
        final offsetX = (random.nextDouble() - 0.5) * 20;
        final offsetY = (random.nextDouble() - 0.5) * 20;
        
        return Positioned(
          left: col * spacing + offsetX,
          top: row * spacing + offsetY,
          child: Transform.rotate(
            angle: rotation,
            child: FaIcon(
              _realEstateIcons[iconIndex],
              size: iconSize,
              color: AppColors.primary.withValues(alpha: 0.099),
            ),
          ),
        );
      }),
    );
  }
}
