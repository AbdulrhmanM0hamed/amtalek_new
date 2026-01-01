import 'package:flutter/material.dart';

class LocalizationHelper {
  static bool isArabic(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'ar';
  }

  // Property Contact Tabs
  static String submitOffer(BuildContext context) =>
      isArabic(context) ? 'تقديم عرض' : 'Submit Offer';

  static String sendMessage(BuildContext context) =>
      isArabic(context) ? 'إرسال رسالة' : 'Send Message';

  static String rating(BuildContext context) =>
      isArabic(context) ? 'تقييم' : 'Rating';

  static String submitOfferNow(BuildContext context) =>
      isArabic(context) ? 'قدم عرضك الآن' : 'Submit Your Offer Now';

  static String fullName(BuildContext context) =>
      isArabic(context) ? 'الاسم الكامل' : 'Full Name';

  static String enterFullName(BuildContext context) =>
      isArabic(context) ? 'أدخل اسمك الكامل' : 'Enter your full name';

  static String pleaseEnterName(BuildContext context) =>
      isArabic(context) ? 'الرجاء إدخال الاسم' : 'Please enter your name';

  static String phoneNumber(BuildContext context) =>
      isArabic(context) ? 'رقم الهاتف' : 'Phone Number';

  static String enterPhoneNumber(BuildContext context) =>
      isArabic(context) ? 'أدخل رقم هاتفك' : 'Enter your phone number';

  static String pleaseEnterPhone(BuildContext context) =>
      isArabic(context) ? 'الرجاء إدخال رقم الهاتف' : 'Please enter phone number';

  static String emailAddress(BuildContext context) =>
      isArabic(context) ? 'البريد الإلكتروني' : 'Email Address';

  static String enterEmail(BuildContext context) =>
      isArabic(context) ? 'أدخل بريدك الإلكتروني' : 'Enter your email address';

  static String pleaseEnterEmail(BuildContext context) =>
      isArabic(context) ? 'الرجاء إدخال البريد الإلكتروني' : 'Please enter email address';

  static String offerAmount(BuildContext context) =>
      isArabic(context) ? 'قيمة العرض' : 'Offer Amount';

  static String enterOfferAmount(BuildContext context) =>
      isArabic(context) ? 'أدخل قيمة عرضك' : 'Enter your offer amount';

  static String pleaseEnterOffer(BuildContext context) =>
      isArabic(context) ? 'الرجاء إدخال قيمة العرض' : 'Please enter offer amount';

  static String sendOffer(BuildContext context) =>
      isArabic(context) ? 'إرسال العرض' : 'Send Offer';

  static String offerSentSuccessfully(BuildContext context) =>
      isArabic(context) ? 'تم إرسال العرض بنجاح' : 'Offer sent successfully';

  static String sendYourMessage(BuildContext context) =>
      isArabic(context) ? 'أرسل رسالتك' : 'Send Your Message';

  static String name(BuildContext context) =>
      isArabic(context) ? 'الاسم' : 'Name';

  static String enterName(BuildContext context) =>
      isArabic(context) ? 'أدخل اسمك' : 'Enter your name';

  static String message(BuildContext context) =>
      isArabic(context) ? 'الرسالة' : 'Message';

  static String writeMessageHere(BuildContext context) =>
      isArabic(context) ? 'اكتب رسالتك هنا...' : 'Write your message here...';

  static String pleaseWriteMessage(BuildContext context) =>
      isArabic(context) ? 'الرجاء كتابة الرسالة' : 'Please write a message';

  static String sendMessageButton(BuildContext context) =>
      isArabic(context) ? 'إرسال الرسالة' : 'Send Message';

  static String messageSentSuccessfully(BuildContext context) =>
      isArabic(context) ? 'تم إرسال الرسالة بنجاح' : 'Message sent successfully';

  static String rateThisProperty(BuildContext context) =>
      isArabic(context) ? 'قيم هذا العقار' : 'Rate This Property';

  static String chooseRating(BuildContext context) =>
      isArabic(context) ? 'اختر التقييم' : 'Choose Rating';

  static String outOf5(BuildContext context) =>
      isArabic(context) ? 'من 5' : 'out of 5';

  static String yourComment(BuildContext context) =>
      isArabic(context) ? 'تعليقك' : 'Your Comment';

  static String writeCommentHere(BuildContext context) =>
      isArabic(context) ? 'اكتب تعليقك هنا...' : 'Write your comment here...';

  static String pleaseWriteComment(BuildContext context) =>
      isArabic(context) ? 'الرجاء كتابة تعليق' : 'Please write a comment';

  static String sendRating(BuildContext context) =>
      isArabic(context) ? 'إرسال التقييم' : 'Send Rating';

  static String ratingSentSuccessfully(BuildContext context) =>
      isArabic(context) ? 'تم إرسال التقييم بنجاح' : 'Rating sent successfully';

  static String pleaseChooseRating(BuildContext context) =>
      isArabic(context) ? 'الرجاء اختيار التقييم' : 'Please choose a rating';

  // Property Specs
  static String propertySpecs(BuildContext context) =>
      isArabic(context) ? 'مواصفات العقار' : 'Property Specifications';

  static String bedrooms(BuildContext context) =>
      isArabic(context) ? 'غرف النوم' : 'Bedrooms';

  static String bathrooms(BuildContext context) =>
      isArabic(context) ? 'الحمامات' : 'Bathrooms';

  static String area(BuildContext context) =>
      isArabic(context) ? 'المساحة' : 'Area';

  static String floor(BuildContext context) =>
      isArabic(context) ? 'الطابق' : 'Floor';

  static String furnished(BuildContext context) =>
      isArabic(context) ? 'مفروش' : 'Furnished';

  static String propertyType(BuildContext context) =>
      isArabic(context) ? 'نوع العقار' : 'Property Type';

  static String finishingLevel(BuildContext context) =>
      isArabic(context) ? 'مستوى التشطيب' : 'Finishing Level';

  static String finishingType(BuildContext context) =>
      isArabic(context) ? 'نوع التشطيب' : 'Finishing Type';

  // Features
  static String featuresAndServices(BuildContext context) =>
      isArabic(context) ? 'المميزات والخدمات' : 'Features & Services';

  // Owner Card
  static String viewProfile(BuildContext context) =>
      isArabic(context) ? 'عرض الملف الشخصي' : 'View Profile';

  static String call(BuildContext context) =>
      isArabic(context) ? 'اتصال' : 'Call';

  static String email(BuildContext context) =>
      isArabic(context) ? 'بريد' : 'Email';

  static String whatsapp(BuildContext context) =>
      isArabic(context) ? 'واتساب' : 'WhatsApp';

  // Contact Bar
  static String contactAgency(BuildContext context) =>
      isArabic(context) ? 'تواصل مع الوكالة' : 'Contact Agency';

  // General
  static String forSale(BuildContext context) =>
      isArabic(context) ? 'للبيع' : 'For Sale';

  static String forRent(BuildContext context) =>
      isArabic(context) ? 'للإيجار' : 'For Rent';

  static String monthly(BuildContext context) =>
      isArabic(context) ? 'شهرياً' : 'Monthly';

  static String featured(BuildContext context) =>
      isArabic(context) ? 'مميز' : 'Featured';

  static String views(BuildContext context) =>
      isArabic(context) ? 'مشاهدة' : 'Views';

  static String location(BuildContext context) =>
      isArabic(context) ? 'الموقع' : 'Location';

  static String calculator(BuildContext context) =>
      isArabic(context) ? 'حاسبة' : 'Calculator';

  static String virtualTour(BuildContext context) =>
      isArabic(context) ? 'جولة افتراضية' : 'Virtual Tour';

  static String share(BuildContext context) =>
      isArabic(context) ? 'مشاركة' : 'Share';

  static String description(BuildContext context) =>
      isArabic(context) ? 'الوصف' : 'Description';

  static String propertyDetails(BuildContext context) =>
      isArabic(context) ? 'تفاصيل العقار' : 'Property Details';

  static String propertyOwner(BuildContext context) =>
      isArabic(context) ? 'مالك العقار' : 'Property Owner';

  static String yes(BuildContext context) =>
      isArabic(context) ? 'نعم' : 'Yes';

  static String no(BuildContext context) =>
      isArabic(context) ? 'لا' : 'No';

  static String sqm(BuildContext context) =>
      isArabic(context) ? 'م²' : 'sqm';

  static String listingNumber(BuildContext context) =>
      isArabic(context) ? 'رقم الإعلان' : 'Listing Number';

  static String currency(BuildContext context) =>
      isArabic(context) ? 'ج.م' : 'EGP';
}
