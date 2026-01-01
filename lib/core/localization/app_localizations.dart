// import 'package:flutter/material.dart';

// class AppLocalizations {
//   final Locale locale;

//   AppLocalizations(this.locale);

//   static AppLocalizations? of(BuildContext context) {
//     return Localizations.of<AppLocalizations>(context, AppLocalizations);
//   }

//   static const LocalizationsDelegate<AppLocalizations> delegate =
//       _AppLocalizationsDelegate();

//   // Check if current locale is RTL
//   bool get isRTL => locale.languageCode == 'ar';

//   // Get text direction based on locale
//   TextDirection get textDirection =>
//       isRTL ? TextDirection.rtl : TextDirection.ltr;

//   // Common strings
//   String get appTitle => isRTL ? 'أمتلك - عقارات' : 'Amtalek - Real Estate';
//   String get search => isRTL ? 'ابحث عن عقار، موقع، أو مطور...' : 'Search for property, location, or developer...';
//   String get featuredProperties => isRTL ? 'عقارات مميزة' : 'Featured Properties';
//   String get seeAll => isRTL ? 'عرض الكل' : 'See All';
//   String get forSale => isRTL ? 'للبيع' : 'For Sale';
//   String get forRent => isRTL ? 'للإيجار' : 'For Rent';
//   String get contact => isRTL ? 'تواصل مع الوكالة' : 'Contact Agency';
//   String get call => isRTL ? 'اتصال' : 'Call';
//   String get email => isRTL ? 'بريد' : 'Email';
//   String get whatsapp => isRTL ? 'واتساب' : 'WhatsApp';
// }

// class _AppLocalizationsDelegate
//     extends LocalizationsDelegate<AppLocalizations> {
//   const _AppLocalizationsDelegate();

//   @override
//   bool isSupported(Locale locale) {
//     return ['ar', 'en'].contains(locale.languageCode);
//   }

//   @override
//   Future<AppLocalizations> load(Locale locale) async {
//     return AppLocalizations(locale);
//   }

//   @override
//   bool shouldReload(_AppLocalizationsDelegate old) => false;
// }
