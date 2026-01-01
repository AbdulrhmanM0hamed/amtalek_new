import 'package:flutter/material.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../../../home/bottom_nav_bar/layout_screen.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late AnimationController _logoSlideController;
  late AnimationController _fadeController;
  late Animation<Offset> _logoSlideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _navigateToHome();
  }

  void _initAnimations() {
    // Logo slide animation (from right to center)
    _logoSlideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _logoSlideAnimation =
        Tween<Offset>(
          begin: const Offset(2.0, 0.0), // Start from right
          end: Offset.zero, // End at center
        ).animate(
          CurvedAnimation(
            parent: _logoSlideController,
            curve: Curves.easeOutBack,
          ),
        );

    // Fade and scale animation for overall effect
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOutBack),
    );

    // Start animations with slight delay
    Future.delayed(const Duration(milliseconds: 100), () {
      _fadeController.forward();
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      _logoSlideController.forward();
    });
  }

  void _navigateToHome() {
    Future.delayed(const Duration(milliseconds: 3100), () {
      if (mounted) {
        Navigator.of(
          context,
        ).pushReplacement(PageRoutes.fade(page: const LayoutScreen()));
      }
    });
  }

  @override
  void dispose() {
    _logoSlideController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
            'assets/images/backgound_image_splash.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          // Gradient overlay for better visibility
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.1),
                ],
              ),
            ),
          ),

          // Logo section
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 2),

                // Animated Logo Row
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Animated Text Logo (slides from right)
                        const SizedBox(width: 8),

                        // GIF Logo (stationary, the text slides to meet it)
                        Image.asset(
                          'assets/images/logo_animation_gif.gif',
                          height: 80,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 8),
                        SlideTransition(
                          position: _logoSlideAnimation,
                          child: Image.asset(
                            'assets/images/splash_logo.png',
                            height: 80,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const Spacer(flex: 5),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
