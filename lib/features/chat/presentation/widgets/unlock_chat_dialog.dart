import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/common/custom_button.dart';
import '../../../../core/utils/widgets/custom_snackbar.dart';
import '../../../../generated/app_localizations.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';

class UnlockChatDialog extends StatelessWidget {
  final int leadId;
  final String userName;
  final VoidCallback onSuccess;

  const UnlockChatDialog({
    super.key,
    required this.leadId,
    required this.userName,
    required this.onSuccess,
  });

  static Future<void> show(
    BuildContext context, {
    required int leadId,
    required String userName,
    required VoidCallback onSuccess,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => BlocProvider.value(
        value: context.read<ConvertLeadCubit>(),
        child: UnlockChatDialog(
          leadId: leadId,
          userName: userName,
          onSuccess: onSuccess,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocListener<ConvertLeadCubit, ConvertLeadState>(
      listener: (context, state) {
        if (state is ConvertLeadSuccess) {
          Navigator.pop(context);
          onSuccess();
          CustomSnackbar.showSuccess(
            context: context,
            message: loc.chat_unlocked_success,
          );
        } else if (state is ConvertLeadError) {
          Navigator.pop(context);
          CustomSnackbar.showError(
            context: context,
            message: state.message,
          );
        }
      },
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Lock icon
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_open_rounded,
                  size: 35,
                  color: Colors.amber[700],
                ),
              ),
              const SizedBox(height: 20),
              // Title
              Text(
                loc.chat_unlock_title,
                style: getBoldStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size18,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              // Description
              Text(
                loc.chat_unlock_description,
                style: getRegularStyle(
                  fontFamily: FontConstant.cairo,
                  fontSize: FontSize.size14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              // Warning
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.orange[700], size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        loc.chat_unlock_warning,
                        style: getMediumStyle(
                          fontFamily: FontConstant.cairo,
                          fontSize: FontSize.size12,
                          color: Colors.orange[700]!,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Buttons
              BlocBuilder<ConvertLeadCubit, ConvertLeadState>(
                builder: (context, state) {
                  final isLoading = state is ConvertLeadLoading;
                  return Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isLoading ? null : () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            loc.cancelButton,
                            style: getMediumStyle(
                              fontFamily: FontConstant.cairo,
                              fontSize: FontSize.size14,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomButton(
                          text: loc.chat_unlock_button,
                          isLoading: isLoading,
                          onPressed: () {
                            context.read<ConvertLeadCubit>().convertToLead(leadId);
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
