import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../../../../core/utils/constant/font_manger.dart';
import '../../../../core/utils/constant/styles_manger.dart';
import '../../../../core/cubit/language_cubit.dart';

class LanguageToggleWidget extends StatelessWidget {
  const LanguageToggleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        final isArabic = state.locale.languageCode == 'ar';
        
        return DefaultTextStyle.merge(
          child: IconTheme.merge(
            data: const IconThemeData(color: Colors.white),
            child: Directionality(
              textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
              child: AnimatedToggleSwitch<bool>.dual(
                current: isArabic,
                first: false,
                second: true,
                customTextBuilder: (context, local, global) => isArabic
                    ? Text(
                        "العربية",
                        style: getSemiBoldStyle(
                          fontSize: FontSize.size13,
                          fontFamily: FontConstant.cairo,
                        ),
                      )
                    : Text(
                        "English",
                        style: getSemiBoldStyle(
                          fontSize: FontSize.size13,
                          fontFamily: FontConstant.cairo,
                        ),
                      ),
                spacing: 14.0,
                style: ToggleStyle(
                  borderColor: AppColors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      spreadRadius: 1,
                      blurRadius: 3,
                    ),
                  ],
                  backgroundColor: Colors.white,
                ),
                animationCurve: Curves.easeInOut,
                animationDuration: const Duration(milliseconds: 600),
                styleBuilder: (value) => ToggleStyle(
                  backgroundColor: Colors.white,
                  indicatorColor: AppColors.white,
                  
                ),
                height: 42,
                borderWidth: 2,
                onChanged: (value) {
                  if (value) {
                    context.read<LanguageCubit>().changeLanguage('ar');
                  } else {
                    context.read<LanguageCubit>().changeLanguage('en');
                  }
                },
                iconBuilder: (value) => SvgPicture.asset(
                  value ? "assets/icons/egypt.svg" : "assets/icons/united.svg",
                  width: 40,
                  height: 40,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
