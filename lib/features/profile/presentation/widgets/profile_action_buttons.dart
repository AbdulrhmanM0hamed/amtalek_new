import 'package:amtalek_new/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/navigation/custom_page_route.dart';
import '../pages/edit_profile_page.dart';
import '../pages/security_page.dart';
import '../../../../core/utils/widgets/logout_confirmation_dialog.dart';
import '../../data/models/profile_response_model.dart';

class ProfileActionButtons extends StatelessWidget {
  final ProfileResponseModel profile;

  const ProfileActionButtons({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Primary Actions
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  icon: Icons.edit_rounded,
                  label: AppLocalizations.of(context)!.profile_edit_profile,
                  color: AppColors.primary,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRoutes.slideAuto(
                        page: EditProfilePage(profile: profile),
                        context: context,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 12),
              Expanded(
                child: _ActionButton(
                  icon: Icons.security_rounded,
                  label: AppLocalizations.of(context)!.profile_security,
                  color: AppColors.primary,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRoutes.slideAuto(
                        page: const SecurityPage(),
                        context: context,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Secondary Actions
          Row(children: [const SizedBox(width: 12)]),

          // Danger Zone
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                LogoutConfirmationDialog.show(context);
              },
              icon: Icon(Icons.logout_rounded, size: 20),
              label: Text(
                AppLocalizations.of(context)!.profile_logout,
                style: getSemiBoldStyle(
                  fontSize: FontSize.size14,
                  fontFamily: FontConstant.cairo,
                  color: AppColors.errorRed,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.errorRed,
                side: BorderSide(
                  color: AppColors.errorRed.withValues(alpha:0.5),
                  width: 1.5,
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ActionButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: widget.color.withValues(alpha:0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.color.withValues(alpha:0.1),
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: widget.color.withValues(alpha:0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(widget.icon, color: widget.color, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                widget.label,
                textAlign: TextAlign.center,
                style: getSemiBoldStyle(
                  fontSize: FontSize.size12,
                  fontFamily: FontConstant.cairo,
                  color: widget.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
