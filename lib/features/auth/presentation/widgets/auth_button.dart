import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';

class AuthButton extends StatefulWidget {
  final String text;
  final Function(BuildContext)? onPressedWithContext;
  final VoidCallback? onPressed;
  final bool isPrimary;
  final bool isLoading;
  final IconData? icon;
  final double? width;

  const AuthButton({
    super.key,
    required this.text,
    this.onPressed,
    this.onPressedWithContext,
    this.isPrimary = true,
    this.isLoading = false,
    this.icon,
    this.width,
  });

  @override
  State<AuthButton> createState() => _AuthButtonState();
}

class _AuthButtonState extends State<AuthButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
        _controller.forward();
      },
      onTapUp: (details) {
        setState(() => _isPressed = false);
        _controller.reverse();
        if (!widget.isLoading) {
          if (widget.onPressedWithContext != null) {
            widget.onPressedWithContext!(context);
          } else if (widget.onPressed != null) {
            widget.onPressed!();
          }
        }
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
        _controller.reverse();
      },
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: widget.width,
              height: 56,
              decoration: BoxDecoration(
                gradient: widget.isPrimary
                    ? LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          _isPressed
                              ? AppColors.primarySecondary
                              : AppColors.primary,
                          _isPressed
                              ? AppColors.primary
                              : AppColors.primarySecondary,
                        ],
                      )
                    : null,
                color: widget.isPrimary ? null : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: widget.isPrimary
                    ? null
                    : Border.all(
                        color: AppColors.primary,
                        width: 2,
                      ),
                boxShadow: widget.isPrimary
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha:0.4),
                          blurRadius: _isPressed ? 8 : 15,
                          offset: Offset(0, _isPressed ? 4 : 8),
                          spreadRadius: 0,
                        ),
                      ]
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha:0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                          spreadRadius: 0,
                        ),
                      ],
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.icon != null && !widget.isLoading) ...[
                      Icon(
                        widget.icon,
                        color: widget.isPrimary
                            ? Colors.white
                            : AppColors.primary,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                    ],
                    Text(
                      widget.text,
                      style: getSemiBoldStyle(
                        fontSize: FontSize.size16,
                        fontFamily: FontConstant.cairo,
                        color: widget.isPrimary
                            ? Colors.white
                            : AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class AuthButtonRow extends StatelessWidget {
  final String primaryText;
  final String secondaryText;
  final VoidCallback onPrimaryPressed;
  final VoidCallback onSecondaryPressed;
  final bool isPrimaryLoading;

  const AuthButtonRow({
    super.key,
    required this.primaryText,
    required this.secondaryText,
    required this.onPrimaryPressed,
    required this.onSecondaryPressed,
    this.isPrimaryLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AuthButton(
            text: primaryText,
            onPressed: onPrimaryPressed,
            isPrimary: true,
            isLoading: isPrimaryLoading,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: AuthButton(
            text: secondaryText,
            onPressed: onSecondaryPressed,
            isPrimary: false,
          ),
        ),
      ],
    );
  }
}
