// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get error_no_internet_connection => 'لا يوجد اتصال بالإنترنت';

  @override
  String get error_no_internet_connection_desc =>
      'يرجى التحقق من اتصالك بالإنترنت والمحاولة مرة أخرى';

  @override
  String get error_connection_timeout => 'انتهت مهلة الاتصال';

  @override
  String get error_connection_timeout_desc =>
      'استغرق الاتصال وقتاً طويلاً. يرجى المحاولة مرة أخرى';

  @override
  String get error_receive_timeout => 'انتهت مهلة الاستقبال';

  @override
  String get error_receive_timeout_desc =>
      'استغرق الخادم وقتاً طويلاً للرد. يرجى المحاولة مرة أخرى';

  @override
  String get error_send_timeout => 'انتهت مهلة الإرسال';

  @override
  String get error_send_timeout_desc =>
      'فشل في إرسال البيانات إلى الخادم. يرجى المحاولة مرة أخرى';

  @override
  String get error_server_error => 'خطأ في الخادم';

  @override
  String get error_server_error_desc =>
      'حدث خطأ في الخادم. يرجى المحاولة لاحقاً';

  @override
  String get error_internal_server_error => 'خطأ داخلي في الخادم';

  @override
  String get error_internal_server_error_desc =>
      'واجه الخادم خطأ داخلي. يرجى المحاولة لاحقاً';

  @override
  String get error_bad_gateway => 'بوابة سيئة';

  @override
  String get error_bad_gateway_desc =>
      'تلقى الخادم استجابة غير صالحة. يرجى المحاولة لاحقاً';

  @override
  String get error_service_unavailable => 'الخدمة غير متاحة';

  @override
  String get error_service_unavailable_desc =>
      'الخدمة غير متاحة مؤقتاً. يرجى المحاولة لاحقاً';

  @override
  String get error_gateway_timeout => 'انتهت مهلة البوابة';

  @override
  String get error_gateway_timeout_desc =>
      'انتهت مهلة البوابة. يرجى المحاولة لاحقاً';

  @override
  String get error_bad_request => 'طلب خاطئ';

  @override
  String get properties_empty_message_favourite =>
      'لم تقم بإضافة اى عقارات للمفضلة';

  @override
  String get error_bad_request_desc =>
      'يحتوي الطلب على بيانات غير صالحة. يرجى التحقق من المدخلات';

  @override
  String get error_unauthorized => 'غير مصرح للوصول';

  @override
  String get error_unauthorized_desc =>
      'أنت غير مصرح للوصول إلى هذا المورد. يرجى تسجيل الدخول مرة أخرى';

  @override
  String get error_forbidden => 'الوصول مرفوض';

  @override
  String get error_forbidden_desc => 'ليس لديك إذن للوصول إلى هذا المورد';

  @override
  String get error_not_found => 'غير موجود';

  @override
  String get error_not_found_desc => 'المورد المطلوب غير موجود';

  @override
  String get error_method_not_allowed => 'الطريقة غير مسموحة';

  @override
  String get error_method_not_allowed_desc =>
      'هذه الطريقة غير مسموحة لهذا المورد';

  @override
  String get error_not_acceptable => 'غير مقبول';

  @override
  String get error_not_acceptable_desc => 'الطلب غير مقبول';

  @override
  String get error_request_timeout => 'انتهت مهلة الطلب';

  @override
  String get error_request_timeout_desc =>
      'انتهت مهلة الطلب. يرجى المحاولة مرة أخرى';

  @override
  String get error_conflict => 'تعارض';

  @override
  String get error_conflict_desc => 'يوجد تعارض مع الحالة الحالية للمورد';

  @override
  String get error_gone => 'المورد غير متاح';

  @override
  String get error_gone_desc => 'المورد المطلوب لم يعد متاحاً';

  @override
  String get error_length_required => 'الطول مطلوب';

  @override
  String get error_length_required_desc => 'يجب أن يحدد الطلب طول المحتوى';

  @override
  String get error_precondition_failed => 'فشل الشرط المسبق';

  @override
  String get error_precondition_failed_desc => 'فشل شرط مسبق واحد أو أكثر';

  @override
  String get error_payload_too_large => 'الحمولة كبيرة جداً';

  @override
  String get error_payload_too_large_desc => 'حمولة الطلب كبيرة جداً';

  @override
  String get error_uri_too_long => 'الرابط طويل جداً';

  @override
  String get error_uri_too_long_desc => 'رابط الطلب طويل جداً';

  @override
  String get lead_send_error => 'حدث خطأ أثناء إرسال طلب التواصل';

  @override
  String get lead_info_collected => 'تم جمع معلومات العميل المحتمل بنجاح';

  @override
  String get lead_offline_mode => 'تم حفظ معلومات التواصل محلياً';

  @override
  String get error_unsupported_media_type => 'نوع الوسائط غير مدعوم';

  @override
  String get error_unsupported_media_type_desc => 'نوع الوسائط غير مدعوم';

  @override
  String get error_range_not_satisfiable => 'النطاق غير قابل للتحقيق';

  @override
  String get error_range_not_satisfiable_desc => 'لا يمكن تحقيق النطاق المطلوب';

  @override
  String get error_expectation_failed => 'فشل التوقع';

  @override
  String get error_expectation_failed_desc =>
      'لا يمكن تلبية التوقع المحدد في حقل رأس الطلب';

  @override
  String get error_too_many_requests => 'طلبات كثيرة جداً';

  @override
  String get error_too_many_requests_desc =>
      'لقد أرسلت طلبات كثيرة جداً. يرجى المحاولة لاحقاً';

  @override
  String get error_unknown => 'خطأ غير معروف';

  @override
  String get error_unknown_desc => 'حدث خطأ غير معروف. يرجى المحاولة مرة أخرى';

  @override
  String get error_cancelled => 'تم إلغاء الطلب';

  @override
  String get error_cancelled_desc => 'تم إلغاء الطلب';

  @override
  String get error_other => 'حدث خطأ';

  @override
  String get error_other_desc => 'حدث خطأ. يرجى المحاولة مرة أخرى';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get contact_support => 'تواصل مع الدعم';

  @override
  String get go_back => 'العودة';

  @override
  String get refresh => 'تحديث';

  @override
  String get check_connection => 'فحص الاتصال';

  @override
  String get propertySpecs => 'مواصفات العقار';

  @override
  String get bedrooms => 'غرف النوم';

  @override
  String get bathrooms => 'الحمامات';

  @override
  String get area => 'المساحة';

  @override
  String get floor => 'الطابق';

  @override
  String get furnished => 'مفروش';

  @override
  String get propertyType => 'نوع العقار';

  @override
  String get finishingLevel => 'مستوى التشطيب';

  @override
  String get finishingType => 'نوع التشطيب';

  @override
  String get featuresAndServices => 'المميزات والخدمات';

  @override
  String get viewProfile => 'عرض الملف الشخصي';

  @override
  String get call => 'اتصال';

  @override
  String get email => 'بريد';

  @override
  String get whatsapp => 'واتساب';

  @override
  String get contactAgency => 'تواصل مع الوكالة';

  @override
  String get submitOffer => 'تقديم عرض';

  @override
  String get sendMessageTab => 'إرسال رسالة';

  @override
  String get rating => 'تقييم';

  @override
  String get submitOfferNow => 'قدم عرضك الآن';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get enterFullName => 'أدخل اسمك الكامل';

  @override
  String get pleaseEnterName => 'الرجاء إدخال الاسم';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get enterPhoneNumber => 'أدخل رقم هاتفك';

  @override
  String get pleaseEnterPhone => 'الرجاء إدخال رقم الهاتف';

  @override
  String get emailAddress => 'البريد الإلكتروني';

  @override
  String get enterEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get pleaseEnterEmail => 'الرجاء إدخال البريد الإلكتروني';

  @override
  String get property => 'عقار';

  @override
  String get project_properties => 'عقارات المشروع';

  @override
  String get favourite_companies => 'الشركات المفضلة';

  @override
  String get favourite_properties => 'العقارات المفضلة';

  @override
  String get offerAmount => 'قيمة العرض';

  @override
  String get enterOfferAmount => 'أدخل قيمة عرضك';

  @override
  String get pleaseEnterOffer => 'الرجاء إدخال قيمة العرض';

  @override
  String get sendOffer => 'إرسال العرض';

  @override
  String get offerSentSuccessfully => 'تم إرسال العرض بنجاح';

  @override
  String get sendYourMessage => 'أرسل رسالتك';

  @override
  String get name => 'الاسم';

  @override
  String get enterName => 'أدخل اسمك';

  @override
  String get message => 'الرسالة';

  @override
  String get writeMessageHere => 'اكتب رسالتك هنا...';

  @override
  String get pleaseWriteMessage => 'الرجاء كتابة الرسالة';

  @override
  String get sendMessageButton => 'إرسال الرسالة';

  @override
  String get messageSentSuccessfully => 'تم إرسال الرسالة بنجاح';

  @override
  String get rateThisProperty => 'قيم هذا العقار';

  @override
  String get chooseRating => 'اختر التقييم';

  @override
  String get outOf5 => 'من 5';

  @override
  String get yourComment => 'تعليقك';

  @override
  String get writeCommentHere => 'اكتب تعليقك هنا...';

  @override
  String get pleaseWriteComment => 'الرجاء كتابة تعليق';

  @override
  String get sendRating => 'إرسال التقييم';

  @override
  String get ratingSentSuccessfully => 'تم إرسال التقييم بنجاح';

  @override
  String get pleaseChooseRating => 'الرجاء اختيار التقييم';

  @override
  String get forSale => 'للبيع';

  @override
  String get forRent => 'للإيجار';

  @override
  String get similarProperties => 'عقارات مشابهة';

  @override
  String get propertyDescription => 'وصف العقار';

  @override
  String get monthly => 'شهرياً';

  @override
  String get yearly => 'سنوياً';

  @override
  String get daily => 'يومياً';

  @override
  String get weekly => 'أسبوعياً';

  @override
  String get contactOwner => 'تواصل مع المالك';

  @override
  String get locationNotAvailable => 'الموقع غير متاح';

  @override
  String get openInMaps => 'فتح في الخرائط';

  @override
  String get autocad => 'الأوتوكاد';

  @override
  String get autocadNotAvailable => 'صور الأوتوكاد غير متاحة';

  @override
  String get video => 'فيديو';

  @override
  String get videoNotAvailable => 'الفيديو غير متاح';

  @override
  String get cannotOpenVideo => 'لا يمكن فتح الفيديو';

  @override
  String get tapToZoom => 'اضغط للتكبير';

  @override
  String get watchVideo => 'مشاهدة الفيديو';

  @override
  String get monthly3Months => '3 أشهر';

  @override
  String get monthly6Months => '6 أشهر';

  @override
  String get monthly9Months => '9 أشهر';

  @override
  String get monthly12Months => '12 أشهر';

  @override
  String get featured => 'مميز';

  @override
  String get views => 'مشاهدة';

  @override
  String get location => 'الموقع';

  @override
  String get calculator => 'حاسبة';

  @override
  String get virtualTour => 'جولة افتراضية';

  @override
  String get share => 'مشاركة';

  @override
  String get description => 'الوصف';

  @override
  String get propertyDetails => 'تفاصيل العقار';

  @override
  String get propertyOwner => 'مالك العقار';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get sqm => 'م²';

  @override
  String get listingNumber => 'رقم الإعلان';

  @override
  String get currency => 'ج.م';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String get emailExample => 'example@gmail.com';

  @override
  String get phoneExample => '01xxxxxxxxx';

  @override
  String get nameExample => 'أحمد محمد علي';

  @override
  String get offerAmountExample => '5000000';

  @override
  String get messageExample => 'أهلاً، أنا مهتم بهذا العقار...';

  @override
  String get commentExample => 'عقار ممتاز في موقع مميز...';

  @override
  String get sendMessage => 'إرسال الرسالة';

  @override
  String get ratingOutOfFive => 'من 5';

  @override
  String get appTitle => 'أمتلك - عقارات';

  @override
  String get search => 'ابحث عن عقار، موقع، أو مطور...';

  @override
  String get featuredProperties => 'عقارات مميزة';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get luxuryProjects => 'مشاريع فاخرة';

  @override
  String get latestProperties => 'احدث الشقق العقارية';

  @override
  String get propertiesByCity => 'عقارات حسب المدينة';

  @override
  String get rentProperties => 'عقارات للإيجار';

  @override
  String get residentialApartments => 'احدث الشقق السكنية';

  @override
  String get allProperties => 'جميع العقارات';

  @override
  String get commercialShops => 'محلات تجارية';

  @override
  String get specialChoices => 'اختيارات خاصة لك';

  @override
  String get latestLuxuryProjects => 'أحدث المشاريع العقارية المميزة';

  @override
  String get latestApartments => 'أحدث الشقق العقارية';

  @override
  String get discoverInYourCity => 'اكتشف العقارات في مدينتك';

  @override
  String get bestRentalOffers => 'أفضل العروض الإيجارية';

  @override
  String get modernDesignVillas => 'فيلات بتصميمات عصرية';

  @override
  String get browseAllProperties => 'تصفح كل العقارات المتاحة';

  @override
  String get exceptionalInvestments => 'فرص استثمارية مميزة';

  @override
  String get categories => 'الفئات';

  @override
  String get apartments => 'شاليهات';

  @override
  String get footer_amtalek2025 => 'أمتلك 2025';

  @override
  String get footer_developed_by_eramo => 'تم التطوير بواسطة e-RAMO V 2.1.18';

  @override
  String get villas => 'فيلات';

  @override
  String get lands => 'أراضي';

  @override
  String get shops => 'محلات';

  @override
  String get offer => 'العرض';

  @override
  String get drawer_add_property => 'أضف عقارك';

  @override
  String get drawer_packages => 'الباقات';

  @override
  String get drawer_jobs => 'الوظائف';

  @override
  String get drawer_projects => 'المشاريع';

  @override
  String get drawer_news => 'الأخبار';

  @override
  String get drawer_profile => 'الملف الشخصي';

  @override
  String get drawer_favorites => 'المفضلة';

  @override
  String get drawer_notifications => 'الإشعارات';

  @override
  String get drawer_faq => 'الأسئلة الشائعة';

  @override
  String get drawer_privacy_policy => 'سياسة الخصوصية';

  @override
  String get drawer_terms_conditions => 'الشروط والأحكام';

  @override
  String get drawer_login => 'تسجيل الدخول';

  @override
  String get auth_subtitle_login => 'عقارك في جيبك';

  @override
  String get auth_subtitle_register => 'ابدأ رحلتك العقارية معنا';

  @override
  String get auth_subtitle_forgot_password => 'استعد حسابك';

  @override
  String get auth_subtitle_otp => 'تأكيد الهوية';

  @override
  String get auth_subtitle_reset_password => 'كلمة مرور جديدة';

  @override
  String get login_title => 'تسجيل الدخول';

  @override
  String get login_subtitle => 'مرحباً بك مرة أخرى في أمتلك';

  @override
  String get email_hint => 'البريد الإلكتروني';

  @override
  String get password_hint => 'كلمة المرور';

  @override
  String get remember_me => 'تذكرني';

  @override
  String get forgot_password => 'نسيت كلمة المرور؟';

  @override
  String get login_button => 'دخول';

  @override
  String get or_continue_with => 'أو تابع باستخدام';

  @override
  String get no_account => 'ليس لديك حساب؟ ';

  @override
  String get register_now => 'سجل الآن';

  @override
  String get register_title => 'إنشاء حساب جديد';

  @override
  String get register_subtitle => 'أنشئ حسابك للوصول لجميع المميزات';

  @override
  String get account_type_step => 'نوع الحساب';

  @override
  String get personal_info_step => 'البيانات';

  @override
  String get security_step => 'الأمان';

  @override
  String get next_button => 'التالي';

  @override
  String get back_button => 'رجوع';

  @override
  String get register_button => 'تسجيل';

  @override
  String get account_type_individual => 'فرد';

  @override
  String get account_type_individual_desc => 'حساب شخصي للأفراد';

  @override
  String get account_type_company => 'شركة';

  @override
  String get account_type_company_desc => 'حساب للشركات والمطورين';

  @override
  String get company_type_title => 'نوع الشركة';

  @override
  String get company_type_developer => 'مطور عقاري';

  @override
  String get company_type_broker => 'مسوق عقاري';

  @override
  String get full_name_hint => 'الاسم الكامل';

  @override
  String get email_hint_register => 'البريد الإلكتروني';

  @override
  String get country_hint => 'اختر الدولة';

  @override
  String get country_egypt => 'مصر';

  @override
  String get country_saudi => 'السعودية';

  @override
  String get country_uae => 'الإمارات';

  @override
  String get country_kuwait => 'الكويت';

  @override
  String get country_oman => 'عمان';

  @override
  String get phone_hint => 'رقم الهاتف';

  @override
  String get gender_label => 'الجنس';

  @override
  String get gender_male => 'ذكر';

  @override
  String get gender_female => 'أنثى';

  @override
  String get birth_date_hint => 'تاريخ الميلاد';

  @override
  String get company_name_hint => 'اسم الشركة';

  @override
  String get company_logo_title => 'شعار الشركة';

  @override
  String get company_logo_hint => 'اضغط لاختيار الشعار';

  @override
  String get company_logo_selected => 'تم اختيار الشعار';

  @override
  String get company_logo_placeholder => 'سيتم إضافة اختيار الصورة قريباً';

  @override
  String get password_hint_register => 'كلمة المرور';

  @override
  String get confirm_password_hint => 'تأكيد كلمة المرور';

  @override
  String get password_requirements => 'متطلبات كلمة المرور:';

  @override
  String get password_req_length => '8 أحرف على الأقل';

  @override
  String get password_req_uppercase => 'حرف كبير واحد على الأقل';

  @override
  String get password_req_number => 'رقم واحد على الأقل';

  @override
  String get password_req_special => 'رمز خاص واحد على الأقل';

  @override
  String get agree_to => 'أوافق على ';

  @override
  String get terms_and_conditions => 'الشروط والأحكام';

  @override
  String get and => ' و ';

  @override
  String get privacy_policy => 'سياسة الخصوصية';

  @override
  String get already_have_account => 'لديك حساب بالفعل؟ ';

  @override
  String get login_link => 'سجل دخول';

  @override
  String get error_fill_all_fields => 'الرجاء ملء جميع الحقول';

  @override
  String get error_select_company_type => 'الرجاء اختيار نوع الشركة';

  @override
  String get error_select_country => 'الرجاء اختيار الدولة';

  @override
  String get error_select_gender => 'الرجاء اختيار الجنس';

  @override
  String get error_select_birth_date => 'الرجاء اختيار تاريخ الميلاد';

  @override
  String get error_enter_company_name => 'الرجاء إدخال اسم الشركة';

  @override
  String get error_agree_terms => 'يجب الموافقة على الشروط والأحكام';

  @override
  String get forgot_password_title => 'نسيت كلمة المرور';

  @override
  String get forgot_password_subtitle =>
      'أدخل بريدك الإلكتروني لإعادة تعيين كلمة المرور';

  @override
  String get send_reset_link => 'إرسال رابط إعادة التعيين';

  @override
  String get reset_link_sent => 'تم إرسال رابط إعادة التعيين!';

  @override
  String get reset_link_sent_desc => 'تحقق من بريدك الإلكتروني';

  @override
  String get back_to_login => 'العودة لتسجيل الدخول';

  @override
  String get otp_title => 'التحقق من الرمز';

  @override
  String get otp_subtitle => 'أدخل الرمز المرسل إلى';

  @override
  String get enter_code => 'أدخل الرمز';

  @override
  String get verify_button => 'تحقق';

  @override
  String get didnt_receive_code => 'لم تستلم الرمز؟ ';

  @override
  String get resend_code => 'إعادة إرسال';

  @override
  String get resend_in => 'إعادة الإرسال خلال ';

  @override
  String get seconds => 'ثانية';

  @override
  String get verification_success => 'تم التحقق بنجاح!';

  @override
  String get redirecting => 'جاري التحويل...';

  @override
  String get reset_password_title => 'إعادة تعيين كلمة المرور';

  @override
  String get reset_password_subtitle => 'أدخل كلمة المرور الجديدة';

  @override
  String get new_password_hint => 'كلمة المرور الجديدة';

  @override
  String get confirm_new_password_hint => 'تأكيد كلمة المرور الجديدة';

  @override
  String get reset_password_button => 'إعادة تعيين كلمة المرور';

  @override
  String get password_reset_success => 'تم إعادة تعيين كلمة المرور!';

  @override
  String get password_reset_success_desc =>
      'يمكنك الآن تسجيل الدخول بكلمة المرور الجديدة';

  @override
  String get validation_enter_name => 'الرجاء إدخال الاسم';

  @override
  String get validation_enter_email => 'الرجاء إدخال البريد الإلكتروني';

  @override
  String get validation_invalid_email => 'بريد إلكتروني غير صالح';

  @override
  String get validation_enter_phone => 'الرجاء إدخال رقم الهاتف';

  @override
  String get validation_enter_password => 'الرجاء إدخال كلمة المرور';

  @override
  String get validation_password_length =>
      'كلمة المرور يجب أن تكون 8 أحرف على الأقل';

  @override
  String get validation_confirm_password => 'الرجاء تأكيد كلمة المرور';

  @override
  String get validation_password_mismatch => 'كلمة المرور غير متطابقة';

  @override
  String get otp_error_invalid_code =>
      'يرجى إدخال رمز التحقق المكون من 6 أرقام';

  @override
  String get otp_verification_success_title => 'تم التحقق بنجاح!';

  @override
  String get otp_verification_success_message => 'تم تفعيل حسابك بنجاح';

  @override
  String get otp_go_to_home => 'الانتقال للصفحة الرئيسية';

  @override
  String get otp_go_to_login => 'الانتقال لصفحة تسجيل الدخول';

  @override
  String get otp_verify_email => 'تحقق من بريدك الإلكتروني';

  @override
  String get otp_email_verification => 'تحقق من البريد الإلكتروني';

  @override
  String get otp_code_sent_to => 'تم إرسال رمز التحقق إلى';

  @override
  String get otp_resend_after => 'إعادة الإرسال بعد';

  @override
  String get otp_resend_code => 'إعادة إرسال الرمز';

  @override
  String get otp_code_resent => 'تم إعادة إرسال الرمز';

  @override
  String get otp_verify => 'تحقق';

  @override
  String get otp_second => 'ثانية';

  @override
  String get register_company_info => 'معلومات الشركة';

  @override
  String get register_city => 'المدينة';

  @override
  String get register_company_name_note =>
      'سيتم استخدام اسم الشركة من الخطوة التالية';

  @override
  String get register_enter_company_name_both_langs =>
      'يرجى إدخال اسم الشركة باللغتين';

  @override
  String get register_individual_user => 'مستخدم فردي';

  @override
  String get register_individual_user_desc => 'للباحثين عن عقارات';

  @override
  String get register_real_estate_developer => 'مطور عقاري';

  @override
  String get register_developer_desc => 'للمطورين ومالكي المشاريع';

  @override
  String get register_real_estate_broker => 'مسوق عقاري';

  @override
  String get register_broker_desc => 'للوسطاء والمسوقين';

  @override
  String get register_first_name => 'الاسم الأول';

  @override
  String get register_last_name => 'الاسم الأخير';

  @override
  String get register_company_name_english => 'اسم الشركة (بالإنجليزية)';

  @override
  String get register_company_name_arabic => 'اسم الشركة (بالعربية)';

  @override
  String get register_company_email => 'البريد الإلكتروني للشركة';

  @override
  String get register_company_phone => 'هاتف الشركة';

  @override
  String get register_company_bio_english => 'نبذة عن الشركة (بالإنجليزية)';

  @override
  String get register_company_bio_arabic => 'نبذة عن الشركة (بالعربية)';

  @override
  String get register_company_logo => 'شعار الشركة';

  @override
  String get register_choose_company_logo => 'اختر شعار الشركة';

  @override
  String get register_profile_image => 'الصورة الشخصية (اختياري)';

  @override
  String get register_choose_profile_image => 'اختر صورة شخصية';

  @override
  String get register_image_selected => 'تم اختيار الصورة';

  @override
  String get register_image_picker_error =>
      'حدث خطأ أثناء اختيار الصورة. تأكد من تفعيل الصلاحيات.';

  @override
  String get register_now_button => 'سجل الآن';

  @override
  String get notLoggedIn => 'أنت غير مسجل دخول';

  @override
  String get loginToAccessAccount =>
      'سجل دخولك للوصول إلى حسابك والاستفادة من جميع المميزات';

  @override
  String get dontHaveAccountQuestion => 'ليس لديك حساب؟';

  @override
  String get createNewAccount => 'أنشئ حسابًا جديدًا';

  @override
  String get profile_edit_profile => 'تعديل الملف الشخصي';

  @override
  String get profile_settings => 'الإعدادات';

  @override
  String get profile_security => 'الأمان';

  @override
  String get profile_logout => 'تسجيل الخروج';

  @override
  String get profile_my_offers => 'العروض المرسلة';

  @override
  String get profile_received_offers => 'العروض المستلمة';

  @override
  String get profile_my_properties => 'عقاراتي';

  @override
  String get profile_favourite_properties => 'العقارات المفضلة';

  @override
  String get profile_favourite_projects => 'المشاريع المفضلة';

  @override
  String get profile_favourite_vendors => 'البائعون المفضلون';

  @override
  String get profile_current_package => 'الباقة الحالية';

  @override
  String get profile_personal_information => 'المعلومات الشخصية';

  @override
  String get profile_phone => 'الهاتف';

  @override
  String get profile_email => 'البريد الإلكتروني';

  @override
  String get profile_birthday => 'تاريخ الميلاد';

  @override
  String get profile_gender => 'الجنس';

  @override
  String get profile_city => 'المدينة';

  @override
  String get profile_country => 'الدولة';

  @override
  String get profile_bio => 'نبذة';

  @override
  String get profile_unknown => 'غير معروف';

  @override
  String get profile_not_specified => 'غير محدد';

  @override
  String get offers_total => 'إجمالي العروض';

  @override
  String get offers_properties_count => 'عدد العقارات';

  @override
  String get offers_received_total => 'إجمالي العروض الواردة';

  @override
  String get offers_your_properties => 'عقاراتك';

  @override
  String get offers_empty_title => 'لا توجد عروض';

  @override
  String get offers_empty_message => 'لم تقم بإرسال أي عروض بعد';

  @override
  String get offers_received_empty_title => 'لا توجد عروض واردة';

  @override
  String get offers_received_empty_message =>
      'لم تتلقَ أي عروض على عقاراتك بعد';

  @override
  String get properties_empty_title => 'لا توجد عقارات';

  @override
  String get properties_empty_message => 'لم تقم بإضافة أي عقارات بعد';

  @override
  String get unlock_contact_details => 'إظهار بيانات التواصل';

  @override
  String get offer_value => 'قيمة العرض';

  @override
  String get my_favourite_properties => 'العقارات المفضلة';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirmationTitle => 'تسجيل الخروج';

  @override
  String get logoutConfirmationMessage => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String get cancelButton => 'إلغاء';

  @override
  String get logoutButton => 'خروج';

  @override
  String get login_success_message => 'مرحباً بعودتك!';

  @override
  String get logout_success_message => 'تم تسجيل الخروج بنجاح';

  @override
  String get profile_pick_from_gallery => 'اختر من المعرض';

  @override
  String get profile_take_photo => 'التقط صورة';

  @override
  String get profile_image_updated => 'تم تحديث صورة الملف الشخصي بنجاح';

  @override
  String get edit_profile_title => 'تعديل الملف الشخصي';

  @override
  String get edit_profile_success => 'تم تحديث البيانات بنجاح';

  @override
  String get edit_profile_personal_info => 'المعلومات الشخصية';

  @override
  String get edit_profile_first_name => 'الاسم الأول';

  @override
  String get edit_profile_last_name => 'اسم العائلة';

  @override
  String get edit_profile_email => 'البريد الإلكتروني';

  @override
  String get edit_profile_phone => 'رقم الهاتف';

  @override
  String get edit_profile_bio => 'نبذة مختصرة';

  @override
  String get edit_profile_change_password => 'تغيير كلمة المرور (اختياري)';

  @override
  String get edit_profile_old_password => 'كلمة المرور القديمة';

  @override
  String get edit_profile_new_password => 'كلمة المرور الجديدة';

  @override
  String get edit_profile_confirm_password => 'تأكيد كلمة المرور';

  @override
  String get edit_profile_save_button => 'حفظ التغييرات';

  @override
  String get location_select_location => 'اختر الموقع';

  @override
  String get location_select_your_location => 'اختر موقعك';

  @override
  String get location_select_country_then_city => 'اختر الدولة ثم المدينة';

  @override
  String get location_select_country => 'اختر الدولة';

  @override
  String get location_select_city => 'اختر المدينة';

  @override
  String get location_loading_cities => 'جاري تحميل المدن...';

  @override
  String get location_no_cities_available => 'لا توجد مدن متاحة';

  @override
  String get location_confirm => 'تأكيد';

  @override
  String get reviewsFor => 'مراجعات ل';

  @override
  String get property_featured => 'مميز';

  @override
  String get property_room => 'غرفة';

  @override
  String get property_bathroom => 'حمام';

  @override
  String get property_sqm => 'م²';

  @override
  String get property_egp => 'ج.م';

  @override
  String get property_egp_sale => 'ج.م (بيع)';

  @override
  String get property_egp_rent => 'ج.م (إيجار)';

  @override
  String get property_egp_monthly => 'ج.م / شهري';

  @override
  String get property_total_properties => 'إجمالي العقارات';

  @override
  String get property_for_both => 'بيع / إيجار';

  @override
  String get profile_broker => 'وكيل عقاري';

  @override
  String get profile_developer => 'مطور عقاري';

  @override
  String get profile_company => 'شركة عقارية';

  @override
  String get profile_user => 'مالك العقار';

  @override
  String get profile_total => 'الإجمالي';

  @override
  String get profile_brokers => 'الوكلاء';

  @override
  String get profile_developers => 'المطورين';

  @override
  String get profile_no_favourite_vendors =>
      'لم تقم بإضافة أي وكلاء للمفضلة بعد';

  @override
  String get profile_no_favourite_properties =>
      'لم تقم بإضافة أي عقارات للمفضلة بعد';

  @override
  String get profile_no_favourite_projects =>
      'لم تقم بإضافة أي مشاريع للمفضلة بعد';

  @override
  String get profile_developer_price => 'سعر المطور';

  @override
  String get profile_resale_price => 'سعر إعادة البيع';

  @override
  String get profile_units => 'وحدة';

  @override
  String get security_title => 'الأمان';

  @override
  String get security_info_title => 'تغيير كلمة المرور';

  @override
  String get security_info_subtitle =>
      'قم بتحديث كلمة المرور الخاصة بك للحفاظ على أمان حسابك';

  @override
  String get security_old_password => 'كلمة المرور الحالية';

  @override
  String get security_new_password => 'كلمة المرور الجديدة';

  @override
  String get security_confirm_password => 'تأكيد كلمة المرور';

  @override
  String get security_change_button => 'تغيير كلمة المرور';

  @override
  String get security_success => 'تم تغيير كلمة المرور بنجاح';

  @override
  String get security_error_current_password =>
      'الرجاء إدخال كلمة المرور الحالية';

  @override
  String get security_error_new_password => 'الرجاء إدخال كلمة مرور جديدة';

  @override
  String get security_error_confirm_password =>
      'الرجاء تأكيد كلمة المرور الجديدة';

  @override
  String get security_error_password_mismatch => 'كلمات المرور غير متطابقة';

  @override
  String get security_error_password_length =>
      'يجب أن تكون كلمة المرور 8 أحرف على الأقل';

  @override
  String get security_req_length => '8 أحرف على الأقل';

  @override
  String get security_req_case => 'مزيج من الأحرف الكبيرة والصغيرة';

  @override
  String get security_req_number => 'رقم واحد على الأقل';

  @override
  String get security_req_special => 'حرف خاص واحد على الأقل';

  @override
  String get security_req_title => 'متطلبات كلمة المرور';

  @override
  String get package_my_package => 'باقتي';

  @override
  String get package_featured => 'مميز';

  @override
  String get package_price => 'السعر';

  @override
  String get currency_egp => 'ج.م';

  @override
  String get package_valid_until => 'صالحة حتى';

  @override
  String get package_status_expired => 'منتهية';

  @override
  String get package_status_expiring => 'تنتهي قريباً';

  @override
  String get package_status_active => 'نشطة';

  @override
  String get package_remaining_days => 'الأيام المتبقية';

  @override
  String get package_days => 'يوم';

  @override
  String get package_usage_title => 'تفاصيل الاستخدام';

  @override
  String get package_usage_subtitle => 'تتبع استهلاك باقتك';

  @override
  String get package_used => 'مستخدم';

  @override
  String get package_remaining => 'متبقي';

  @override
  String get package_total => 'الإجمالي';

  @override
  String get package_error_title => 'Error Loading Package';

  @override
  String get package_no_package_title => 'لا توجد باقة حالية';

  @override
  String get package_no_package_subtitle =>
      'لم تشترك في أي باقة بعد. تصفح الباقات المتاحة واختر الأنسب لك.';

  @override
  String get package_browse_packages => 'تصفح الباقات';

  @override
  String get package_views => 'المشاهدات';

  @override
  String get package_most_popular => 'الأكثر شهرة';

  @override
  String get package_free => 'مجاني';

  @override
  String get package_year => 'سنة';

  @override
  String get package_month => 'شهر';

  @override
  String get package_save => 'وفر';

  @override
  String get package_get_started => 'ابدأ الآن';

  @override
  String get package_subscribe_now => 'اشترك الآن';

  @override
  String get checkout_title => 'إتمام الاشتراك';

  @override
  String get checkout_package_details => 'تفاصيل الباقة';

  @override
  String get checkout_billing_period => 'فترة الفوترة';

  @override
  String get checkout_monthly => 'شهري';

  @override
  String get checkout_yearly => 'سنوي';

  @override
  String get checkout_payment_method => 'طريقة الدفع';

  @override
  String get checkout_visa => 'بطاقة ائتمان';

  @override
  String get checkout_cash => 'الدفع نقداً';

  @override
  String get checkout_promo_code => 'كود الخصم';

  @override
  String get checkout_promo_placeholder => 'أدخل كود الخصم';

  @override
  String get checkout_apply => 'تطبيق';

  @override
  String get checkout_order_summary => 'ملخص الطلب';

  @override
  String get checkout_subtotal => 'المجموع الفرعي';

  @override
  String get checkout_discount => 'الخصم';

  @override
  String get checkout_total => 'الإجمالي';

  @override
  String get checkout_confirm => 'تأكيد الاشتراك';

  @override
  String get checkout_free_package => 'باقة مجانية';

  @override
  String get checkout_success_title => 'تم الاشتراك بنجاح!';

  @override
  String get checkout_success_message =>
      'ابدأ الآن بإضافة عقاراتك وانطلق في رحلتك العقارية.';

  @override
  String get checkout_go_home => 'الذهاب للرئيسية';

  @override
  String get checkout_view_package => 'عرض باقتي';

  @override
  String get checkout_processing => 'جاري معالجة طلبك...';

  @override
  String get checkout_secure_payment => 'دفع آمن ومشفر';

  @override
  String get packages_title => 'الباقات';

  @override
  String get packages_monthly => 'شهري';

  @override
  String get packages_yearly => 'سنوي';

  @override
  String get packages_save_up_to => 'وفر 20%';

  @override
  String get packages_brokers => 'الوكلاء';

  @override
  String get packages_individuals => 'الأفراد';

  @override
  String get packages_no_packages => 'لا توجد باقات متاحة';

  @override
  String get projects => 'المشاريع';

  @override
  String get jobs => 'الوظائف';

  @override
  String get agencies => 'الشركات';

  @override
  String get offers => 'العروض';

  @override
  String get project => 'مشروع';

  @override
  String get property_starts_from => 'يبدأ من';

  @override
  String get all => 'الكل';

  @override
  String get property_offers_title => 'العروض المميزة';

  @override
  String get property_no_offers => 'لا توجد عروض متاحة';

  @override
  String get property_try_different_filter => 'جرب تغيير الفلتر أو عد لاحقاً';

  @override
  String get search_projects_hint => 'ابحث عن مشروع ...';

  @override
  String get performance_statistics => 'إحصائيات الأداء';

  @override
  String get property_label => 'عقار';

  @override
  String get property_for_sale => 'عقار للبيع';

  @override
  String get property_for_rent => 'عقار للايجار';

  @override
  String get project_label => 'مشروع';

  @override
  String get for_sale_label => 'للبيع';

  @override
  String get for_rent_label => 'للإيجار';

  @override
  String get job_label => 'وظيفة';

  @override
  String get about_agent => 'نبذة عن الشركة';

  @override
  String get about_developer => 'نبذة عن المطور';

  @override
  String get about_owner => 'نبذة عن المالك';

  @override
  String get no_agent_info_available => 'لا توجد معلومات متاحة عن الوكيل';

  @override
  String get verified_label => 'موثق';

  @override
  String get developer_projects => 'مشاريع المطور';

  @override
  String get view_all => 'عرض الكل';

  @override
  String get prices => 'الاسعار';

  @override
  String get initial_price => 'السعر المبدئي';

  @override
  String get resale_price => 'سعر إعادة البيع';

  @override
  String get error_occurred => 'حدث خطأ';

  @override
  String get failed_load_projects =>
      'لم نتمكن من تحميل المشاريع، يرجى المحاولة مرة أخرى';

  @override
  String get no_projects => 'لا توجد مشاريع';

  @override
  String get no_projects_available =>
      'لا توجد مشاريع متاحة حالياً من هذا المطور';

  @override
  String get choose_region => 'اختر المنطقة';

  @override
  String get all_regions => 'جميع المناطق';

  @override
  String get property_type => 'نوع العقار';

  @override
  String get all_label => 'الكل';

  @override
  String get agent_properties => 'عقارات الشركة';

  @override
  String get developer_properties => 'عقارات المطور';

  @override
  String get owner_properties => 'عقارات المالك';

  @override
  String get failed_load_properties =>
      'لم نتمكن من تحميل العقارات، يرجى المحاولة مرة أخرى';

  @override
  String get no_properties => 'لا توجد عقارات';

  @override
  String get no_properties_available =>
      'لا توجد عقارات متاحة حالياً من هذا الوكيل';

  @override
  String get customer_reviews => 'آراء العملاء';

  @override
  String get previous_customer_ratings => 'تقييمات العملاء السابقين';

  @override
  String get add_your_rating => 'أضف تقييمك';

  @override
  String get share_your_experience => 'شاركنا تجربتك...';

  @override
  String get send_rating => 'إرسال التقييم';

  @override
  String get rating_sent_successfully => 'تم إرسال تقييمك بنجاح';

  @override
  String get excellent_five_stars => 'ممتاز جداً! ⭐';

  @override
  String get excellent_thumbs_up => 'ممتاز 👍';

  @override
  String get good_ok_sign => 'جيد 👌';

  @override
  String get acceptable_neutral => 'مقبول 😐';

  @override
  String get poor_thumbs_down => 'ضعيف 👎';

  @override
  String get unit_label => 'وحدة';

  @override
  String get developer_price => 'سعر المطور';

  @override
  String get resale_label => 'إعادة البيع';

  @override
  String get price_not_specified => 'السعر غير محدد';

  @override
  String get loading_text => 'جاري التحميل...';

  @override
  String get error_text => 'خطأ';

  @override
  String get no_data_available => 'لا توجد بيانات';

  @override
  String get contact_developer => 'تواصل مع المطور';

  @override
  String get contact_company => 'تواصل مع الشركة';

  @override
  String get featured_label => 'مميز';

  @override
  String get no_results => 'لا توجد نتائج';

  @override
  String get no_companies => 'لا توجد شركات';

  @override
  String no_search_results(Object keyword) {
    return 'لم نتمكن من العثور على نتائج لـ \"$keyword\"\nجرب البحث بكلمات مختلفة';
  }

  @override
  String get buy_addons => 'شراء إضافات';

  @override
  String get buy_package => 'شراء باقة';

  @override
  String get please_select_rating => 'يرجى اختيار تقييم من 1 إلى 5 نجوم';

  @override
  String get please_write_comment => 'يرجى كتابة تعليق أو مراجعة';

  @override
  String get login_required_title => 'تسجيل الدخول مطلوب';

  @override
  String get login_required_for_rating =>
      'يجب تسجيل الدخول أولاً لإضافة تقييم أو مراجعة للوكيل';

  @override
  String get rating_submission_error => 'حدث خطأ أثناء إرسال التقييم';

  @override
  String get no_reviews_yet => 'لا توجد مراجعات بعد';

  @override
  String get be_first_to_review => 'كن أول من يضع مراجعة لهذا الوكيل';

  @override
  String get error_loading_reviews => 'خطأ في تحميل المراجعات';

  @override
  String get retry_button => 'إعادة المحاولة';

  @override
  String get no_companies_available =>
      'لا توجد شركات متاحة حالياً\nيرجى المحاولة مرة أخرى لاحقاً';

  @override
  String get clear_search => 'مسح البحث';

  @override
  String get real_estate_developer => 'مطور عقاري';

  @override
  String get real_estate_broker => 'وكيل عقاري';

  @override
  String get loading_more => 'جاري تحميل المزيد...';

  @override
  String get search_agent_developer => 'ابحث عن وكيل أو مطور...';

  @override
  String get agents_developers => 'الوكلاء والمطورين';

  @override
  String get agents_label => 'الوكلاء';

  @override
  String get developers_label => 'المطورين';

  @override
  String get featured_agents => 'الوكلاء المميزين';

  @override
  String get featured_developers => 'المطورين المميزين';

  @override
  String added_to_favorites(String name) {
    return 'تم إضافة $name للمفضلة';
  }

  @override
  String removed_from_favorites(String name) {
    return 'تم إزالة $name من المفضلة';
  }

  @override
  String get company_added_to_favorites => 'تم إضافة الشركة للمفضلة';

  @override
  String get company_removed_from_favorites => 'تم إزالة الشركة من المفضلة';

  @override
  String get agent_added_to_favorites => 'تم إضافة الوكيل للمفضلة';

  @override
  String get agent_removed_from_favorites => 'تم إزالة الوكيل من المفضلة';

  @override
  String get developer_added_to_favorites => 'تم إضافة المطور للمفضلة';

  @override
  String get developer_removed_from_favorites => 'تم إزالة المطور من المفضلة';

  @override
  String get favorites_update_error => 'حدث خطأ أثناء تحديث المفضلة';

  @override
  String get contact_via_whatsapp => 'تواصل عبر واتساب';

  @override
  String get contact_via_phone => 'تواصل عبر الهاتف';

  @override
  String get contact_via_email => 'تواصل عبر البريد الإلكتروني';

  @override
  String get contact_form_subtitle =>
      'يرجى ملء البيانات التالية للتواصل مع الشركة';

  @override
  String get contact_as_guest => 'إظهر البيانات بدون تسجيل';

  @override
  String get continue_as_guest_subtitle => 'أدخل بياناتك للتواصل مع الشركة';

  @override
  String get login_first_title => 'تسجيل الدخول';

  @override
  String get login_first_subtitle => 'سجل دخولك لتجربة أفضل';

  @override
  String get or_text => 'أو';

  @override
  String get choose_contact_method => 'اختر الطريقة التي تريد التواصل بها';

  @override
  String get or_login_first => 'أو سجل دخولك أولاً';

  @override
  String get login_to_continue => 'تسجيل الدخول';

  @override
  String get confirm_your_data => 'تأكيد بياناتك';

  @override
  String get confirm_data_subtitle => 'يرجى مراجعة بياناتك قبل الإرسال';

  @override
  String get your_name => 'اسمك';

  @override
  String get your_phone => 'رقم هاتفك';

  @override
  String get edit_data => 'تعديل';

  @override
  String get confirm_and_send => 'تأكيد وإرسال';

  @override
  String get request_sent_successfully => 'تم إرسال الطلب بنجاح!';

  @override
  String get redirecting_now => 'جاري التحويل الآن...';

  @override
  String get full_name => 'الاسم بالكامل';

  @override
  String get country_code => 'كود الدولة';

  @override
  String get mobile_number => 'رقم الهاتف';

  @override
  String get name_required => 'الاسم مطلوب';

  @override
  String get country_code_required => 'كود الدولة مطلوب';

  @override
  String get mobile_required => 'رقم الهاتف مطلوب';

  @override
  String get invalid_phone_number => 'رقم الهاتف غير صالح ';

  @override
  String get send => 'إرسال';

  @override
  String get send_contact_request => 'إرسال طلب التواصل';

  @override
  String get cancel => 'إلغاء';

  @override
  String get email_dialog_title => 'البريد الإلكتروني';

  @override
  String get email_dialog_subtitle =>
      'يمكنك التواصل عبر البريد الإلكتروني التالي';

  @override
  String get email_copied => 'تم نسخ البريد الإلكتروني';

  @override
  String get copy_email => 'نسخ';

  @override
  String get ok => 'حسناً';

  @override
  String get lead_sent_success => 'تم إرسال طلب التواصل بنجاح';

  @override
  String get lead_sent_error => 'حدث خطأ أثناء إرسال طلب التواصل';

  @override
  String get lead_already_sent => 'تم الإرسال من قبل';

  @override
  String get contact_open_error => 'حدث خطأ أثناء فتح التطبيق';

  @override
  String get phone_number_with_country => 'رقم الهاتف مع مفتاح الدولة';

  @override
  String get offer_type => 'نوع العرض';

  @override
  String get select_offer_type => 'اختر نوع العرض';

  @override
  String get please_select_offer_type => 'يرجى اختيار نوع العرض';

  @override
  String get sending => 'جاري الإرسال...';

  @override
  String get offer_sent_successfully => 'تم إرسال العرض بنجاح';

  @override
  String get please_enter_phone_number => 'يرجى إدخال رقم الهاتف';

  @override
  String get property_added_to_wishlist => 'تم إضافة العقار للمفضلة بنجاح';

  @override
  String get property_removed_from_wishlist => 'تم إزالة العقار من المفضلة';

  @override
  String get project_added_to_wishlist => 'تم إضافة المشروع للمفضلة بنجاح';

  @override
  String get project_removed_from_wishlist => 'تم إزالة المشروع من المفضلة';

  @override
  String get offer_submit_success => 'تم إرسال عرضك بنجاح';

  @override
  String get message_submit_success => 'تم إرسال رسالتك بنجاح';

  @override
  String get rating_submit_success => 'تم إرسال تقييمك بنجاح';

  @override
  String get dashboard_banner_title_developer => 'لوحة تحكم المطور';

  @override
  String get dashboard_banner_title_broker => 'لوحة تحكم الوسيط';

  @override
  String get dashboard_banner_subtitle =>
      'قم بإدارة عقاراتك ومشاريعك وتتبع أدائك من لوحة التحكم';

  @override
  String get dashboard_banner_button => 'الذهاب للوحة التحكم';

  @override
  String get favorites_not_available_for_vendors =>
      'خاصية المفضلة غير متاحة لحسابات المطورين والوكلاء';

  @override
  String get payment_plans => 'خطط التقسيط';

  @override
  String get installment_plan_1 => 'خطة التقسيط الأولى';

  @override
  String get installment_plan_2 => 'خطة التقسيط الثانية';

  @override
  String get installment_plan_3 => 'خطة التقسيط الثالثة';

  @override
  String get installment_plan_4 => 'خطة التقسيط الرابعة';

  @override
  String get installment_plan_5 => 'خطة التقسيط الخامسة';

  @override
  String get installment_plan_6 => 'خطة التقسيط السادسة';

  @override
  String get installment_plan_7 => 'خطة التقسيط السابعة';

  @override
  String get installment_plan_8 => 'خطة التقسيط الثامنة';

  @override
  String get installment_plan_9 => 'خطة التقسيط التاسعة';

  @override
  String get installment_plan_10 => 'خطة التقسيط العاشرة';

  @override
  String get down_payment => 'المقدم';

  @override
  String get installment_period => 'فترة التقسيط';

  @override
  String get years => 'سنوات';

  @override
  String get premium => 'بريميوم';

  @override
  String get view_map => 'عرض الخريطة';

  @override
  String get master_plan => 'المخطط الهندسي';

  @override
  String get map_not_available => 'الخريطة غير متاحة';

  @override
  String get cannot_open_map => 'لا يمكن فتح الخريطة';

  @override
  String get master_plan_not_available => 'المخطط الهندسي غير متاح';

  @override
  String get image_load_error => 'فشل تحميل الصورة';

  @override
  String get project_status => 'حالة المشروع';

  @override
  String get delivery_date => 'موعد التسليم';

  @override
  String get total_units => 'إجمالي الوحدات';

  @override
  String get unit => 'وحدة';

  @override
  String get green_area => 'المساحة الخضراء';

  @override
  String get available_properties => 'العقارات المتاحة';

  @override
  String get project_details => 'تفاصيل المشروع';

  @override
  String get status_completed => 'مكتمل';

  @override
  String get status_under_construction => 'تحت الإنشاء';

  @override
  String get status_upcoming => 'قريباً';

  @override
  String get amenities => 'المرافق';

  @override
  String get read_more => 'قراءة المزيد';

  @override
  String get read_less => 'قراءة أقل';

  @override
  String get confedential => 'سري';

  @override
  String get step => 'الخطوة';

  @override
  String get of_text => 'من';

  @override
  String get select_purpose => 'اختر الغرض';

  @override
  String get select_purpose_desc => 'حدد الغرض من إضافة العقار';

  @override
  String get select_category => 'اختر الفئة';

  @override
  String get select_category_desc => 'حدد فئة العقار المناسبة';

  @override
  String get select_property_type => 'اختر نوع العقار';

  @override
  String get select_property_type_desc => 'حدد نوع العقار الذي تريد إضافته';

  @override
  String get select_location => 'اختر الموقع';

  @override
  String get select_location_desc => 'حدد موقع العقار بدقة';

  @override
  String get country => 'الدولة';

  @override
  String get select_country => 'اختر الدولة';

  @override
  String get city => 'المدينة';

  @override
  String get select_city => 'اختر المدينة';

  @override
  String get region => 'المنطقة';

  @override
  String get select_region => 'اختر المنطقة';

  @override
  String get sub_region => 'المنطقة الفرعية';

  @override
  String get select_sub_region => 'اختر المنطقة الفرعية';

  @override
  String get optional => 'اختياري';

  @override
  String get property_details => 'تفاصيل العقار';

  @override
  String get property_details_desc => 'أدخل تفاصيل العقار باللغتين';

  @override
  String get title_en => 'العنوان (بالإنجليزية)';

  @override
  String get enter_title_en => 'أدخل العنوان بالإنجليزية';

  @override
  String get title_ar => 'العنوان (بالعربية)';

  @override
  String get enter_title_ar => 'أدخل العنوان بالعربية';

  @override
  String get address_en => 'العنوان التفصيلي (بالإنجليزية)';

  @override
  String get enter_address_en => 'أدخل العنوان التفصيلي بالإنجليزية';

  @override
  String get address_ar => 'العنوان التفصيلي (بالعربية)';

  @override
  String get enter_address_ar => 'أدخل العنوان التفصيلي بالعربية';

  @override
  String get description_en => 'الوصف (بالإنجليزية)';

  @override
  String get enter_description_en => 'أدخل وصف العقار بالإنجليزية';

  @override
  String get description_ar => 'الوصف (بالعربية)';

  @override
  String get enter_description_ar => 'أدخل وصف العقار بالعربية';

  @override
  String get video_url => 'رابط الفيديو';

  @override
  String get enter_video_url => 'أدخل رابط فيديو يوتيوب';

  @override
  String get location_iframe => 'كود الموقع';

  @override
  String get enter_location_iframe => 'أدخل كود iframe للموقع';

  @override
  String get property_specs => 'مواصفات العقار';

  @override
  String get property_specs_desc => 'أدخل مواصفات العقار التفصيلية';

  @override
  String get no_inputs_required => 'لا توجد مواصفات مطلوبة لهذا النوع';

  @override
  String get finishing_type => 'نوع التشطيب';

  @override
  String get reception_floor_type => 'نوع أرضية الاستقبال';

  @override
  String get amenities_desc => 'اختر المرافق والخدمات المتوفرة في العقار';

  @override
  String get property_images => 'صور العقار';

  @override
  String get property_images_desc => 'أضف صور العقار لجذب المشترين';

  @override
  String get primary_image => 'الصورة الرئيسية';

  @override
  String get slider_images => 'صور إضافية';

  @override
  String get select_image_source => 'اختر مصدر الصورة';

  @override
  String get camera => 'الكاميرا';

  @override
  String get gallery => 'المعرض';

  @override
  String get tap_to_add_image => 'اضغط لإضافة صورة';

  @override
  String get add => 'إضافة';

  @override
  String get pricing => 'التسعير';

  @override
  String get pricing_desc => 'حدد سعر العقار وطريقة البيع';

  @override
  String get for_what => 'نوع العرض';

  @override
  String get for_sale => 'للبيع';

  @override
  String get for_rent => 'للإيجار';

  @override
  String get for_both => 'بيع وإيجار';

  @override
  String get select_currency => 'اختر العملة';

  @override
  String get sale_price => 'سعر البيع';

  @override
  String get rent_price => 'سعر الإيجار';

  @override
  String get rent_duration => 'مدة الإيجار';

  @override
  String get priority => 'الأولوية';

  @override
  String get normal => 'عادي';

  @override
  String get review_property => 'مراجعة العقار';

  @override
  String get review_property_desc => 'راجع بيانات العقار قبل الإرسال';

  @override
  String get property_info => 'معلومات العقار';

  @override
  String get purpose => 'الغرض';

  @override
  String get category => 'الفئة';

  @override
  String get details => 'التفاصيل';

  @override
  String get finishing => 'التشطيب';

  @override
  String get selected_amenities => 'المرافق المختارة';

  @override
  String get amenities_selected => 'مرفق مختار';

  @override
  String get images => 'الصور';

  @override
  String get uploaded => 'تم الرفع';

  @override
  String get not_uploaded => 'لم يتم الرفع';

  @override
  String get images_uploaded => 'صورة مرفوعة';

  @override
  String get ready_to_submit => 'العقار جاهز للإرسال، اضغط إرسال للمتابعة';

  @override
  String get most_searched_this_week => 'الأكثر بحثًا هذا الأسبوع';

  @override
  String get quick_search_suggestions => 'اقتراحات البحث السريع';

  @override
  String get trending_now => 'الأكثر رواجاً الآن';

  @override
  String get add_property => 'إضافة عقار';

  @override
  String get login_to_add_property => 'سجل دخولك لإضافة عقار';

  @override
  String get login_to_add_property_desc =>
      'يجب عليك تسجيل الدخول أولاً لتتمكن من إضافة عقارك والوصول إلى جميع المميزات';

  @override
  String get add_properties_easily => 'أضف عقاراتك بسهولة';

  @override
  String get show_to_thousands => 'اعرض عقاراتك لآلاف المشترين';

  @override
  String get track_property_stats => 'تابع إحصائيات عقاراتك';

  @override
  String get normal_properties => 'عادي';

  @override
  String get featured_properties => 'مميز';

  @override
  String get no_active_package => 'لا توجد باقة نشطة';

  @override
  String get back => 'السابق';

  @override
  String get next => 'التالي';

  @override
  String get submit => 'إرسال';

  @override
  String get fill_all_details => 'أكمل جميع التفاصيل';

  @override
  String get check_title_validity => 'تحقق من صحة العنوان';

  @override
  String get check_address_validity => 'تحقق من صحة العنوان';

  @override
  String get check_description_validity => 'تحقق من صحة الوصف';

  @override
  String get select_location_error => 'اختر الموقع';

  @override
  String get select_purpose_error => 'اختر الغرض';

  @override
  String get select_category_error => 'اختر الفئة';

  @override
  String get select_property_type_error => 'اختر نوع العقار';

  @override
  String get select_finishing_error => 'اختر نوع التشطيب';

  @override
  String get select_primary_image_error => 'اختر الصورة الرئيسية';

  @override
  String get fill_pricing_error => 'أكمل بيانات السعر';

  @override
  String get property_location => 'موقع العقار';

  @override
  String get select_property_location => 'اختر موقع العقار';

  @override
  String get location_selected => 'تم تحديد الموقع';

  @override
  String get select_location_from_map => 'اختر موقع العقار من الخريطة';

  @override
  String get tap_to_change_location => 'اضغط لتغيير الموقع';

  @override
  String get tap_to_open_map => 'اضغط لفتح الخريطة';

  @override
  String get remove_location => 'إزالة الموقع';

  @override
  String get selected_coordinates => 'الإحداثيات المختارة';

  @override
  String get move_map_to_select => 'حرك الخريطة لتحديد الموقع';

  @override
  String get confirm_location => 'تأكيد الموقع';

  @override
  String get arabic_only_error => 'هذا الحقل يقبل اللغة العربية فقط';

  @override
  String get english_only_error => 'هذا الحقل يقبل اللغة الإنجليزية فقط';

  @override
  String get title_min_length_error => 'العنوان يجب أن يكون 5 أحرف على الأقل';

  @override
  String get title_max_length_error => 'العنوان يجب ألا يتجاوز 100 حرف';

  @override
  String get address_min_length_error => 'العنوان يجب أن يكون 5 أحرف على الأقل';

  @override
  String get address_max_length_error => 'العنوان يجب ألا يتجاوز 200 حرف';

  @override
  String get description_min_length_error =>
      'الوصف يجب أن يكون 20 حرف على الأقل';

  @override
  String get description_max_length_error => 'الوصف يجب ألا يتجاوز 2000 حرف';

  @override
  String get no_sub_regions_available => 'لا يوجد مناطق فرعية متاحة';

  @override
  String get rent_3_months => '3 شهور';

  @override
  String get rent_6_months => '6 شهور';

  @override
  String get rent_9_months => '9 شهور';

  @override
  String get remaining_count => 'متبقي';

  @override
  String get unavailable => 'غير متاح';

  @override
  String get success_title => 'تم بنجاح!';

  @override
  String get property_review_notice =>
      'سيتم مراجعة العقار من قبل الإدارة قبل النشر';

  @override
  String get add_another => 'إضافة آخر';

  @override
  String get home => 'الرئيسية';

  @override
  String get quota_exhausted_title => 'نفدت حصة العقارات';

  @override
  String get quota_exhausted_message =>
      'لقد استخدمت جميع العقارات المتاحة في باقتك الحالية. قم بترقية باقتك لإضافة المزيد من العقارات.';

  @override
  String get upgrade_package => 'ترقية الباقة';

  @override
  String get no_quota_available => 'لا توجد عقارات متاحة للإضافة';

  @override
  String get drawer_addons => 'شراء إضافات';

  @override
  String get addons_header_title => 'عزز باقتك';

  @override
  String get addons_header_subtitle => 'أضف المزيد من المميزات لباقتك الحالية';

  @override
  String get items => 'عناصر';

  @override
  String get per_unit => 'وحدة';

  @override
  String get checkout => 'إتمام الشراء';

  @override
  String get order_summary => 'ملخص الطلب';

  @override
  String get total => 'الإجمالي';

  @override
  String get payment_method => 'طريقة الدفع';

  @override
  String get cash => 'نقدي';

  @override
  String get visa => 'فيزا';

  @override
  String get confirm_purchase => 'تأكيد الشراء';

  @override
  String get addons_purchase_success_title => 'تم الشراء بنجاح!';

  @override
  String get addons_purchase_success_message =>
      'تم شراء الإضافات بنجاح. يرجى انتظار مراجعة الإدارة لتفعيلها.';

  @override
  String get addons_review_notice =>
      'طلبك قيد المراجعة. سيتم تفعيل الإضافات بعد موافقة الإدارة.';

  @override
  String get done => 'تم';

  @override
  String get search_properties_hint => 'ابحث عن عقارات...';

  @override
  String get no_properties_found => 'لا توجد عقارات';

  @override
  String get searchJobs => 'البحث عن وظائف';

  @override
  String get searchJobsHint => 'ابحث عن وظيفة...';

  @override
  String get jobDetails => 'تفاصيل الوظيفة';

  @override
  String get jobDescription => 'وصف الوظيفة';

  @override
  String get jobType => 'نوع الوظيفة';

  @override
  String get workPlace => 'مكان العمل';

  @override
  String get experience => 'الخبرة';

  @override
  String get jobSector => 'قطاع العمل';

  @override
  String get responsibilities => 'المسؤوليات';

  @override
  String get qualifications => 'المؤهلات';

  @override
  String get companyInfo => 'معلومات الشركة';

  @override
  String get companyLocation => 'موقع الشركة';

  @override
  String get applyForJob => 'تقدم للوظيفة';

  @override
  String get alreadyApplied => 'تم التقديم مسبقاً';

  @override
  String get enterYourName => 'أدخل اسمك الكامل';

  @override
  String get enterYourPhone => 'أدخل رقم هاتفك';

  @override
  String get enterYourEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get yearsOfExperience => 'سنوات الخبرة';

  @override
  String get enterYearsOfExperience => 'أدخل سنوات الخبرة';

  @override
  String get uploadCV => 'رفع السيرة الذاتية';

  @override
  String get selectCVFile => 'اختر ملف السيرة الذاتية';

  @override
  String get supportedFormats => 'PDF, DOC, DOCX';

  @override
  String get pleaseUploadCV => 'يرجى رفع السيرة الذاتية';

  @override
  String get submitApplication => 'إرسال الطلب';

  @override
  String get applicationSubmitted => 'تم إرسال الطلب!';

  @override
  String get applicationSuccessMessage =>
      'تم إرسال طلبك بنجاح. سنتواصل معك قريباً.';

  @override
  String get applicationFailed => 'فشل في إرسال الطلب. يرجى المحاولة مرة أخرى.';

  @override
  String get invalidEmail => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get moreJobsFrom => 'وظائف أخرى من';

  @override
  String get salary => 'الراتب';

  @override
  String get negotiableSalary => 'راتب قابل للتفاوض';

  @override
  String get allWorkPlaces => 'جميع أماكن العمل';

  @override
  String get allCategories => 'جميع الفئات';

  @override
  String get allJobTypes => 'جميع أنواع الوظائف';

  @override
  String get filterJobs => 'تصفية الوظائف';

  @override
  String get clearFilters => 'مسح الفلاتر';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get applyFilters => 'تطبيق الفلاتر';

  @override
  String get experienceRange => 'نطاق الخبرة';

  @override
  String get from => 'من';

  @override
  String get to => 'إلى';

  @override
  String get noJobsFound => 'لا توجد وظائف';

  @override
  String get noMatchingJobs => 'لا توجد وظائف مطابقة';

  @override
  String get tryDifferentSearch => 'جرب تعديل معايير البحث أو الفلاتر';

  @override
  String get clearAllFilters => 'مسح جميع الفلاتر';

  @override
  String jobsFoundCount(int count) {
    return 'تم العثور على $count وظيفة';
  }

  @override
  String jobsCount(int count) {
    return '$count وظيفة';
  }

  @override
  String get properties => 'العقارات';

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get jobCategory => 'فئة الوظيفة';

  @override
  String get noOptionsAvailable => 'لا توجد خيارات متاحة';

  @override
  String get errorLoadingJobs => 'حدث خطأ أثناء تحميل الوظائف';

  @override
  String get jobApplicationTitle => 'تقديم طلب التوظيف';

  @override
  String get jobApplicationSuccess =>
      'تم إرسال طلبك بنجاح!\nسيتم التواصل معك قريباً.';

  @override
  String get selectCountry => 'اختر الدولة';

  @override
  String get selectCity => 'اختر المدينة';

  @override
  String get selectRegion => 'اختر المنطقة';

  @override
  String get number_of_applicants => 'عدد المتقدمين';

  @override
  String get urgent => 'عاجل';

  @override
  String get since => 'منذ';

  @override
  String get skills => 'المهارات';

  @override
  String get egp => 'جنيه';

  @override
  String get datePosted => 'تاريخ النشر';

  @override
  String get lastHour => 'آخر ساعة';

  @override
  String get last24Hours => 'آخر 24 ساعة';

  @override
  String get last2Days => 'آخر يومين';

  @override
  String get lastWeek => 'آخر أسبوع';

  @override
  String get lastMonth => 'آخر شهر';

  @override
  String get last3Months => 'آخر 3 شهور';

  @override
  String get last6Months => 'آخر 6 شهور';

  @override
  String get lastYear => 'آخر سنة';

  @override
  String get cannot_contact_own_property =>
      'لا يمكنك التواصل مع نفسك على عقارك الخاص';

  @override
  String get chat_title => 'المحادثات';

  @override
  String get guest => 'زائر';

  @override
  String get chat_locked_message => 'محادثة مقفلة';

  @override
  String get chat_property_inquiry => 'استفسار عن عقار';

  @override
  String get chat_no_messages => 'لا توجد رسائل';

  @override
  String get chat_type_message => 'اكتب رسالتك...';

  @override
  String get chat_cannot_reply => 'لا يمكنك الرد على هذه المحادثة';

  @override
  String get chat_unlock_title => 'فتح المحادثة';

  @override
  String get chat_unlock_description =>
      'سيتم خصم رصيد من باقتك لفتح هذه المحادثة والوصول لبيانات العميل';

  @override
  String get chat_unlock_warning => 'سيتم خصم رصيد واحد من باقتك';

  @override
  String get chat_unlock_button => 'فتح';

  @override
  String get chat_unlocked_success => 'تم فتح المحادثة بنجاح';

  @override
  String get chat_locked_banner =>
      'هذه المحادثة مقفلة. افتحها للوصول لبيانات العميل';

  @override
  String get chat_no_conversations => 'لا توجد محادثات';

  @override
  String get chat_no_conversations_desc =>
      'ستظهر هنا المحادثات مع العملاء المهتمين بعقاراتك';

  @override
  String get chat_no_messages_yet => 'لا توجد رسائل بعد';

  @override
  String get chat_start_conversation => 'ابدأ المحادثة بإرسال رسالة';

  @override
  String get chat_new_messages => 'رسائل جديدة';

  @override
  String get no_package_for_chat =>
      'يجب أن تكون مشتركاً في باقة لفتح المحادثات والوصول لبيانات العملاء';

  @override
  String get no_messages_quota_title => 'نفدت رسائلك';

  @override
  String get no_messages_quota_description =>
      'لقد استنفدت عدد الرسائل المتاحة في باقتك. قم بترقية باقتك للحصول على المزيد';

  @override
  String get view_packages => 'عرض الباقات';

  @override
  String get login_required => 'يجب تسجيل الدخول أولاً';

  @override
  String get no_package_title => 'لا توجد باقة مفعلة';

  @override
  String get no_package_addons_description =>
      'يجب أن تكون مشتركاً في باقة لتتمكن من شراء الإضافات. اشترك الآن واستمتع بمميزات حصرية!';

  @override
  String get package_feature_properties => 'إضافة عقارات متعددة';

  @override
  String get package_feature_featured => 'عقارات مميزة في الصفحة الرئيسية';

  @override
  String get package_feature_addons => 'شراء إضافات لتعزيز ظهورك';

  @override
  String get buy_package_now => 'اشترك في باقة الآن';

  @override
  String get browse_packages => 'تصفح الباقات المتاحة';

  @override
  String get search_results => 'نتائج البحث';

  @override
  String get advanced_filters => 'تصفية متقدمة';

  @override
  String get clear_filters => 'مسح الفلاتر';

  @override
  String get clear_all => 'مسح الكل';

  @override
  String get apply_filters => 'تطبيق الفلاتر';

  @override
  String get try_different_filters =>
      'جرب تغيير الفلاتر أو البحث بكلمات مختلفة';

  @override
  String get no_more_results => 'لا توجد نتائج أخرى';

  @override
  String get listing_type => 'نوع الإعلان';

  @override
  String get price_range => 'نطاق السعر';

  @override
  String get min_price => 'أقل سعر';

  @override
  String get max_price => 'أعلى سعر';

  @override
  String get area_range => 'نطاق المساحة';

  @override
  String get min_area => 'أقل مساحة';

  @override
  String get max_area => 'أعلى مساحة';

  @override
  String get search_for_your_property => 'ابحث عن عقارك';

  @override
  String get total_label => 'إجمالي';

  @override
  String get featured_label_search => 'مميز';

  @override
  String get normal_label => 'عادي';

  @override
  String get search_results_title => 'نتائج البحث';

  @override
  String get properties_available => 'عقار متاح';

  @override
  String get clear_label => 'مسح';

  @override
  String get no_results_found => 'لا توجد نتائج';

  @override
  String get try_changing_search_criteria =>
      'جرب تغيير معايير البحث للحصول على نتائج أكثر';

  @override
  String get edit_search => 'تعديل البحث';

  @override
  String get error_occurred_label => 'حدث خطأ';

  @override
  String get retry_label => 'إعادة المحاولة';

  @override
  String get advanced_filter => 'تصفية متقدمة';

  @override
  String get advanced_search_title => 'البحث المتقدم';

  @override
  String get property_label_search => 'عقار';

  @override
  String get search_by_keyword => 'ابحث بالكلمة المفتاحية...';

  @override
  String get property_type_label => 'نوع العقار';

  @override
  String get loading_label => 'جاري التحميل...';

  @override
  String get offer_type_label => 'نوع العرض';

  @override
  String get region_label => 'المنطقة';

  @override
  String get select_region_label => 'اختر المنطقة';

  @override
  String get finishing_label => 'التشطيب';

  @override
  String get currency_label => 'العملة';

  @override
  String get purpose_label => 'الغرض';

  @override
  String get amenities_label => 'المزايا';

  @override
  String get select_amenities => 'اختر المزايا';

  @override
  String amenities_selected_count(int count) {
    return 'تم اختيار $count مزايا';
  }

  @override
  String get area_sqm => 'المساحة (م²)';

  @override
  String get from_label => 'من';

  @override
  String get to_label => 'إلى';

  @override
  String get price_label => 'السعر';

  @override
  String get clear_all_label => 'مسح الكل';

  @override
  String get show_results => 'عرض النتائج';

  @override
  String get clear_selection => 'إلغاء الاختيار';

  @override
  String get search_for_region => 'ابحث عن منطقة...';

  @override
  String get confirm_label => 'تأكيد';

  @override
  String get one_room => 'واحدة';

  @override
  String get two_rooms => 'اثنتان';

  @override
  String get three_rooms => 'ثلاثة';

  @override
  String get four_rooms => 'أربعة';

  @override
  String get five_rooms => 'خمسة';

  @override
  String get more_than_six => 'أكثر من ستة';
}
