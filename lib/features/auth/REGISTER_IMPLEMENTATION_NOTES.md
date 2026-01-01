# نظام التسجيل الكامل - Implementation Notes

## ✅ الملفات التي تم إنشاؤها

### 1. Models
- `register_request_model.dart` - نموذج طلب التسجيل مع جميع الحقول المطلوبة
- `register_response_model.dart` - نموذج استجابة التسجيل

### 2. Repository
- تم تحديث `auth_repository.dart` لإضافة:
  - `register()` method
  - دعم multipart/form-data لرفع الصور

### 3. Cubit & States
- `register_cubit.dart` - Cubit للتسجيل
- `register_state.dart` - States (Initial, Loading, Success, Error)

### 4. UI
- `register_page_new.dart` - صفحة التسجيل الكاملة مع جميع الحقول

### 5. Service Locator
- تم تسجيل `RegisterCubit` في service_locator.dart

### 6. API Service
- تم إضافة `safePostMultipart` method في api_service.dart

## 📋 جميع الحقول المطلوبة

### الحقول الأساسية (للجميع)
✅ first_name - الاسم الأول
✅ last_name - الاسم الأخير
✅ email - البريد الإلكتروني
✅ phone - رقم الهاتف مع كود الدولة
✅ password - كلمة المرور
✅ password_confirmation - تأكيد كلمة المرور
✅ birthday - تاريخ الميلاد (YYYY-MM-DD)
✅ gender - الجنس (male | female)
✅ type - نوع الحساب (user | developer | broker)
✅ created_from - المنصة (web | android | ios)
✅ lang - اللغة (ar | en)
✅ country - معرف الدولة (من LocationsCubit)
✅ city - معرف المدينة (اختياري)
✅ profile_image - الصورة الشخصية (اختياري)

**ملاحظة:** للحسابات من نوع مطور/مسوق، يتم استخدام اسم الشركة (بالإنجليزية والعربية) كـ first_name و last_name

### حقول الشركات (للمطورين والمسوقين فقط)
✅ company_name_en - اسم الشركة بالإنجليزية
✅ company_name_ar - اسم الشركة بالعربية
✅ company_email - البريد الإلكتروني للشركة
✅ company_phone - هاتف الشركة
✅ company_bio_en - نبذة عن الشركة بالإنجليزية
✅ company_bio_ar - نبذة عن الشركة بالعربية
✅ logo - شعار الشركة
✅ company_zip_code - الرمز البريدي للشركة (اختياري)

## 🎨 المميزات

### 1. تصميم احترافي
- خطوات تسجيل متعددة (3 للأفراد، 4 للشركات)
- Animation سلس بين الخطوات
- تصميم responsive ومتناسق
- ألوان وأيقونات واضحة

### 2. ربط مع LocationsCubit
- اختيار الدولة من قائمة كاملة من API
- تحميل المدن بناءً على الدولة المختارة
- تكامل كامل مع نظام الـ Locations
- **كود الهاتف الدولي يتم تحديده تلقائياً من الدولة المختارة**

### 2.1. معالجة ذكية للحسابات
- للمستخدمين الأفراد: يتم طلب الاسم الأول والأخير
- للمطورين والمسوقين: يتم استخدام اسم الشركة (EN/AR) كـ first_name/last_name
- رسالة توضيحية للمطورين/المسوقين تخبرهم أن اسم الشركة سيتم استخدامه

### 3. التحقق من البيانات
- Validation لجميع الحقول المطلوبة
- تحقق من قوة كلمة المرور
- مطابقة كلمة المرور وتأكيدها
- عرض رسائل خطأ واضحة

### 4. رفع الصور
- دعم رفع صورة شخصية
- دعم رفع شعار الشركة
- معاينة الصور قبل الرفع
- استخدام multipart/form-data
- معالجة أخطاء اختيار الصور مع رسائل واضحة للمستخدم
- تحقق من صلاحيات الوصول للمعرض

### 5. تجربة مستخدم ممتازة
- خطوات واضحة ومنظمة
- إمكانية العودة للخلف
- Loading states
- Success/Error handling
- الانتقال التلقائي لصفحة OTP

## 🔧 التثبيت المطلوب

أضف هذه الـ packages في `pubspec.yaml`:

```yaml
dependencies:
  image_picker: ^1.0.4  # لاختيار الصور
  intl_phone_field: ^3.2.0  # لإدخال رقم الهاتف
  intl: ^0.18.1  # لتنسيق التواريخ
```

## 📱 الاستخدام

### في التطبيق
```dart
// للانتقال لصفحة التسجيل
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => const RegisterPageNew(),
  ),
);
```

### تحديث الصفحة الحالية
يمكنك استبدال محتوى `register_page.dart` بمحتوى `register_page_new.dart`، أو تغيير الـ route في التطبيق.

## 🌐 API Endpoint

تأكد من أن endpoint التسجيل موجود في `ApiEndpoints`:
```dart
static const String register = '/auth/register';
```

## 📊 كيف يعمل النظام

1. **المستخدم يختار نوع الحساب** (فرد/مطور/مسوق)
2. **إدخال المعلومات الشخصية** مع اختيار الدولة والمدينة
3. **إدخال معلومات الشركة** (إذا كان الحساب لشركة)
4. **إنشاء كلمة المرور** مع تحقق من القوة
5. **الموافقة على الشروط والأحكام**
6. **إرسال الطلب للـ API**
7. **الانتقال لصفحة تأكيد OTP**

## ⚠️ ملاحظات مهمة

1. **الصور**: يجب تثبيت `image_picker` package
2. **اللغة**: النظام يدعم العربية والإنجليزية تلقائياً
3. **المنصة**: يتم اكتشاف المنصة (Android/iOS/Web) تلقائياً
4. **الدول والمدن**: يتم جلبها من `LocationsCubit`
5. **Validation**: جميع الحقول المطلوبة يتم التحقق منها

## 🎯 الخطوات التالية

1. تثبيت `image_picker` package في pubspec.yaml
2. التأكد من أن API endpoint يعمل بشكل صحيح
3. اختبار التسجيل لجميع أنواع الحسابات
4. إضافة أي localization keys ناقصة
5. اختبار رفع الصور

## 💡 للتطوير المستقبلي

- إضافة Social Login (Google, Apple, Facebook)
- إضافة تحقق من البريد الإلكتروني
- إضافة حفظ البيانات محلياً للعودة لاحقاً
- إضافة معاينة الملف الشخصي قبل الإنشاء

## 🔄 التحديثات الأخيرة (Dec 4, 2025)

### ✅ التحديثات المنفذة:

1. **إزالة zip_code من UI**
   - تم إزالة حقل الرمز البريدي من واجهة المستخدم
   - سيتم استخراج الرمز البريدي تلقائياً من الدولة المختارة
   - تحديث RegisterRequestModel لإزالة zipCode

2. **استبدال الاسم الأول والأخير للحسابات التجارية**
   - للمطورين والمسوقين: لا يتم طلب الاسم الأول والأخير
   - بدلاً من ذلك، يتم استخدام اسم الشركة (EN) كـ first_name و (AR) كـ last_name
   - رسالة توضيحية تظهر للمطورين/المسوقين في الخطوة الشخصية

3. **كود الهاتف التلقائي من الدولة**
   - إعادة ترتيب الحقول: Email -> Country -> Phone
   - عند اختيار الدولة، يتم تحديث كود الهاتف تلقائياً
   - دالة `_getCountryCodeFromId()` لتحويل معرف الدولة إلى ISO code
   - استخدام `ValueKey` لإجبار rebuild عند تغيير الدولة

4. **معالجة أخطاء اختيار الصور**
   - إضافة try-catch في `_buildImagePicker()`
   - رسالة خطأ واضحة عند فشل اختيار الصورة
   - إرشاد المستخدم للتحقق من صلاحيات الوصول

### 📊 تدفق البيانات الجديد:

#### للمستخدمين الأفراد (user):
```
Personal Info Step:
- first_name ← من TextField
- last_name ← من TextField
- email
- country (اختيار أولاً)
- phone (كود الدولة تلقائي)
- city (اختياري)
- gender
- birthday
- profile_image (اختياري)
```

#### للمطورين والمسوقين (developer/broker):
```
Personal Info Step:
- رسالة توضيحية: "سيتم استخدام اسم الشركة من الخطوة التالية"
- email
- country (اختيار أولاً)
- phone (كود الدولة تلقائي)
- city (اختياري)
- gender
- birthday
- profile_image (اختياري)

Company Info Step:
- company_name_en → first_name
- company_name_ar → last_name
- company_email
- company_phone
- company_bio_en
- company_bio_ar
- logo
- company_zip_code
```

### 🛠️ الدوال الجديدة:

```dart
// تحويل معرف الدولة إلى ISO country code
String _getCountryCodeFromId(int? countryId)

// المعالجة الذكية للأسماء حسب نوع الحساب
final firstName = _accountType == 'user' 
    ? _firstNameController.text.trim() 
    : _companyNameEnController.text.trim();
    
final lastName = _accountType == 'user' 
    ? _lastNameController.text.trim() 
    : _companyNameArController.text.trim();
```

### ⚠️ ملاحظات مهمة:

1. **ترتيب الحقول مهم**: يجب اختيار الدولة قبل إدخال رقم الهاتف
2. **Validation مخصص**: للشركات، يتم التحقق من email و phone فقط في الخطوة الشخصية
3. **كود الهاتف**: الـ map في `_getCountryCodeFromId()` يحتوي على دول منطقة MENA الشائعة
4. **الصور**: معالجة الأخطاء ضرورية للتعامل مع مشاكل الصلاحيات

### 🔧 إصلاح مشكلة اختيار الصور:

تم إضافة الصلاحيات المطلوبة في:
- **Android**: `AndroidManifest.xml` - صلاحيات التخزين والكاميرا
- **iOS**: `Info.plist` - Privacy Descriptions للمعرض والكاميرا

**مهم جداً:** بعد إضافة الصلاحيات، يجب:
```bash
flutter clean
flutter pub get
flutter run
```

راجع ملف `IMAGE_PICKER_FIX.md` في جذر المشروع للحصول على دليل مفصل لإصلاح مشاكل اختيار الصور.
