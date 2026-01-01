import 'package:amtalek_new/core/utils/constant/font_manger.dart';
import 'package:amtalek_new/core/utils/constant/styles_manger.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';

class AuthHeaderWidget extends StatelessWidget {
  final String subtitle;

  const AuthHeaderWidget({super.key, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return SizedBox(
      height: screenHeight * 0.38,
      width: double.infinity,
      child: Stack(
        children: [
          // Property Image Background (behind the curve)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: screenHeight * 0.18,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: const NetworkImage(
                    'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800&q=80',
                  ),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withValues(alpha:0.1),
                    BlendMode.darken,
                  ),
                ),
              ),
            ),
          ),

          // Main Gradient Container with Curved Bottom
          Positioned(
            top: screenHeight * 0.15,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: _CurvedBottomClipper(),
              child: Container(
                height: screenHeight * 0.23,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primarySecondary,
                      AppColors.primary,
                      AppColors.primary.withValues(alpha:0.9),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo
                      Image.asset(
                        isArabic
                            ? 'assets/images/logo-ar-white.png'
                            : 'assets/images/logo-en-white.png',
                        height: 60,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.home_work_rounded,
                                  size: 32,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'AMTALEK',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      // Subtitle Container
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha:0.15),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.white.withValues(alpha:0.2),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          subtitle,
                          style: getBoldStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontFamily: FontConstant.cairo,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Clipper for Curved Bottom
class _CurvedBottomClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Start from top-left
    path.lineTo(0, size.height - 60);

    // Create curved bottom
    path.quadraticBezierTo(
      size.width / 2, // Control point X (center)
      size.height +
          20, // Control point Y (below the container for deeper curve)
      size.width, // End point X
      size.height - 60, // End point Y
    );

    // Complete the rectangle
    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
