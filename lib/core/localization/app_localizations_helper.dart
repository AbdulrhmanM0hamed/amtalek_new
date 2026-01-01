// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class AppLocalizationsHelper {
//   final Locale locale;
//   late Map<String, String> _localizedStrings;

//   AppLocalizationsHelper(this.locale);

//   static AppLocalizationsHelper? of(BuildContext context) {
//     return Localizations.of<AppLocalizationsHelper>(context, AppLocalizationsHelper);
//   }

//   static const LocalizationsDelegate<AppLocalizationsHelper> delegate =
//       _AppLocalizationsHelperDelegate();

//   Future<bool> load() async {
//     String jsonString = await rootBundle.loadString('lib/l10n/intl_${locale.languageCode}.arb');
//     Map<String, dynamic> jsonMap = json.decode(jsonString);

//     _localizedStrings = jsonMap.map((key, value) {
//       return MapEntry(key, value.toString());
//     });

//     return true;
//   }

//   String translate(String key) {
//     return _localizedStrings[key] ?? key;
//   }

//   // Check if current locale is RTL
//   bool get isRTL => locale.languageCode == 'ar';

//   // Get text direction based on locale
//   TextDirection get textDirection =>
//       isRTL ? TextDirection.rtl : TextDirection.ltr;

//   // Property Details Translations
//   String get propertySpecs => translate('propertySpecs');
//   String get bedrooms => translate('bedrooms');
//   String get bathrooms => translate('bathrooms');
//   String get area => translate('area');
//   String get floor => translate('floor');
//   String get furnished => translate('furnished');
//   String get propertyType => translate('propertyType');
//   String get finishingLevel => translate('finishingLevel');
//   String get finishingType => translate('finishingType');

//   String get featuresAndServices => translate('featuresAndServices');

//   String get viewProfile => translate('viewProfile');
//   String get call => translate('call');
//   String get email => translate('email');
//   String get whatsapp => translate('whatsapp');

//   String get contactAgency => translate('contactAgency');

//   String get submitOffer => translate('submitOffer');
//   String get sendMessageTab => translate('sendMessageTab');
//   String get rating => translate('rating');

//   String get submitOfferNow => translate('submitOfferNow');
//   String get fullName => translate('fullName');
//   String get enterFullName => translate('enterFullName');
//   String get pleaseEnterName => translate('pleaseEnterName');

//   String get phoneNumber => translate('phoneNumber');
//   String get enterPhoneNumber => translate('enterPhoneNumber');
//   String get pleaseEnterPhone => translate('pleaseEnterPhone');

//   String get emailAddress => translate('emailAddress');
//   String get enterEmail => translate('enterEmail');
//   String get pleaseEnterEmail => translate('pleaseEnterEmail');

//   String get offerAmount => translate('offerAmount');
//   String get enterOfferAmount => translate('enterOfferAmount');
//   String get pleaseEnterOffer => translate('pleaseEnterOffer');

//   String get sendOffer => translate('sendOffer');
//   String get offerSentSuccessfully => translate('offerSentSuccessfully');

//   String get sendYourMessage => translate('sendYourMessage');
//   String get name => translate('name');
//   String get enterName => translate('enterName');

//   String get message => translate('message');
//   String get writeMessageHere => translate('writeMessageHere');
//   String get pleaseWriteMessage => translate('pleaseWriteMessage');

//   String get sendMessageButton => translate('sendMessageButton');
//   String get messageSentSuccessfully => translate('messageSentSuccessfully');

//   String get rateThisProperty => translate('rateThisProperty');
//   String get chooseRating => translate('chooseRating');
//   String get outOf5 => translate('outOf5');

//   String get yourComment => translate('yourComment');
//   String get writeCommentHere => translate('writeCommentHere');
//   String get pleaseWriteComment => translate('pleaseWriteComment');

//   String get sendRating => translate('sendRating');
//   String get ratingSentSuccessfully => translate('ratingSentSuccessfully');
//   String get pleaseChooseRating => translate('pleaseChooseRating');

//   String get forSale => translate('forSale');
//   String get forRent => translate('forRent');
//   String get monthly => translate('monthly');

//   String get featured => translate('featured');
//   String get views => translate('views');

//   String get location => translate('location');
//   String get calculator => translate('calculator');
//   String get virtualTour => translate('virtualTour');
//   String get share => translate('share');

//   String get description => translate('description');

//   String get propertyDetails => translate('propertyDetails');
//   String get propertyOwner => translate('propertyOwner');

//   String get yes => translate('yes');
//   String get no => translate('no');

//   String get sqm => translate('sqm');
//   String get listingNumber => translate('listingNumber');
//   String get currency => translate('currency');
// }

// class _AppLocalizationsHelperDelegate
//     extends LocalizationsDelegate<AppLocalizationsHelper> {
//   const _AppLocalizationsHelperDelegate();

//   @override
//   bool isSupported(Locale locale) {
//     return ['ar', 'en'].contains(locale.languageCode);
//   }

//   @override
//   Future<AppLocalizationsHelper> load(Locale locale) async {
//     AppLocalizationsHelper localizations = AppLocalizationsHelper(locale);
//     await localizations.load();
//     return localizations;
//   }

//   @override
//   bool shouldReload(_AppLocalizationsHelperDelegate old) => false;
// }
