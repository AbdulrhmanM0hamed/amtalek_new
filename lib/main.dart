import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'generated/app_localizations.dart';
import 'core/utils/theme/app_theme.dart';
import 'core/cubit/language_cubit.dart';
import 'features/splash/presentation/pages/splash_page.dart';
import 'core/services/service_locator.dart';
import 'core/utils/helper/on_genrated_routes.dart';

void main() async {
  await setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LanguageCubit>(
      create: (context) => getIt<LanguageCubit>(),
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, languageState) {
          return MaterialApp(
            title: "Amtalek",
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('ar', 'EG'),
              Locale('en', 'US'),
            ],
            locale: languageState.locale,
            localeResolutionCallback: (locale, supportedLocales) {
              // استخدام اللغة من LanguageCubit
              return languageState.locale;
            },
            onGenerateRoute: OnGeneratedRoutes.onGenerateRoute,
            home: const SplashPage(),
          );
        },
      ),
    );
  }
}
