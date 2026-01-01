# إصلاح مشكلة اختيار الصور (Image Picker)

## 🔴 المشكلة
عند محاولة اختيار صورة من المعرض، يظهر خطأ:
```
حدث خطأ أثناء اختيار الصورة. تأكد من تفعيل الصلاحيات
```

## ✅ الحل المنفذ

تم إضافة الصلاحيات المطلوبة لـ Android و iOS:

### Android (AndroidManifest.xml)
```xml
<!-- Permissions for image_picker -->
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"
    android:maxSdkVersion="32" />
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
<uses-permission android:name="android.permission.CAMERA"/>
```

**الصلاحيات المضافة:**
- ✅ `READ_EXTERNAL_STORAGE` - قراءة الملفات من التخزين الخارجي
- ✅ `WRITE_EXTERNAL_STORAGE` - كتابة الملفات (لـ Android 12 وما قبل)
- ✅ `READ_MEDIA_IMAGES` - قراءة الصور (لـ Android 13+)
- ✅ `CAMERA` - الوصول للكاميرا

### iOS (Info.plist)
```xml
<!-- Privacy Descriptions for image_picker -->
<key>NSPhotoLibraryUsageDescription</key>
<string>نحتاج إلى الوصول لمعرض الصور لتتمكن من اختيار صورة الملف الشخصي أو شعار الشركة</string>

<key>NSCameraUsageDescription</key>
<string>نحتاج إلى الوصول للكاميرا لتتمكن من التقاط صورة للملف الشخصي أو شعار الشركة</string>

<key>NSPhotoLibraryAddUsageDescription</key>
<string>نحتاج إلى الوصول لحفظ الصور في معرض الصور</string>
```

**Privacy Descriptions المضافة:**
- ✅ `NSPhotoLibraryUsageDescription` - وصف الوصول للمعرض
- ✅ `NSCameraUsageDescription` - وصف الوصول للكاميرا
- ✅ `NSPhotoLibraryAddUsageDescription` - وصف حفظ الصور

## 🚀 الخطوات التالية

### 1. إعادة بناء التطبيق (مهم جداً!)
يجب إعادة بناء التطبيق تماماً بعد تغيير الصلاحيات:

#### Android:
```bash
# إيقاف التطبيق تماماً
flutter clean

# إعادة البناء والتشغيل
flutter pub get
flutter run
```

#### iOS (إذا كنت تستخدم Mac):
```bash
# إيقاف التطبيق تماماً
flutter clean

# حذف Pods وإعادة تثبيتها
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..

# إعادة البناء والتشغيل
flutter pub get
flutter run
```

### 2. تثبيت التطبيق على جهاز حقيقي
⚠️ **مهم:** Emulator قد لا يعرض طلب الصلاحيات بشكل صحيح. جرب على جهاز حقيقي.

### 3. السماح بالصلاحيات عند التشغيل الأول
عند تشغيل التطبيق لأول مرة بعد التحديث:
- سيطلب منك التطبيق صلاحيات الوصول للمعرض
- **اضغط "السماح" أو "Allow"**
- إذا ضغطت "رفض"، يجب الذهاب للإعدادات وتفعيلها يدوياً

## 📱 كيفية تفعيل الصلاحيات يدوياً

### Android:
1. الإعدادات → التطبيقات → Amtalek New
2. الأذونات / Permissions
3. تفعيل: التخزين، الكاميرا، الملفات والوسائط

### iOS:
1. Settings → Amtalek New
2. Photos → اختر "All Photos" أو "Selected Photos"
3. Camera → تفعيل

## 🧪 اختبار الحل

بعد إعادة البناء:
1. افتح صفحة التسجيل
2. اختر نوع الحساب (مطور أو مسوق)
3. في خطوة معلومات الشركة، اضغط على "اختر شعار الشركة"
4. يجب أن يفتح المعرض بدون مشاكل
5. اختر صورة وتأكد من ظهورها

## ❓ إذا استمرت المشكلة

### الحلول الإضافية:

1. **تأكد من وجود صور في المعرض**
   - بعض الـ Emulators لا تحتوي على صور

2. **امسح بيانات التطبيق**
   ```bash
   # Android
   flutter clean
   flutter pub get
   flutter run --release
   ```

3. **تحقق من إصدار image_picker**
   في `pubspec.yaml`:
   ```yaml
   image_picker: ^1.2.1  # تأكد أنه أحدث إصدار
   ```

4. **راجع logs للحصول على تفاصيل الخطأ**
   ```bash
   flutter run --verbose
   ```

5. **جرب على جهاز حقيقي**
   - الـ Emulator قد يكون له قيود

## 📝 ملاحظات إضافية

### للـ Android 13+ (API 33+)
تم إضافة `READ_MEDIA_IMAGES` وهي الصلاحية الجديدة المطلوبة لـ Android 13 وما فوق.

### للـ Android 10-12 (API 29-32)
`READ_EXTERNAL_STORAGE` مطلوبة.

### للـ Android 9 وما قبل (API 28-)
`WRITE_EXTERNAL_STORAGE` مطلوبة.

الكود الحالي يغطي جميع الإصدارات! ✅

## 🎯 النتيجة المتوقعة

بعد تطبيق هذا الإصلاح:
- ✅ يفتح المعرض بنجاح عند الضغط على "اختر صورة"
- ✅ يمكن اختيار الصور من المعرض
- ✅ تظهر معاينة الصورة المختارة
- ✅ لا تظهر رسائل خطأ
- ✅ يعمل على Android و iOS

## 🔗 مراجع مفيدة

- [image_picker Documentation](https://pub.dev/packages/image_picker)
- [Android Permissions Guide](https://developer.android.com/guide/topics/permissions/overview)
- [iOS Privacy Manifest](https://developer.apple.com/documentation/bundleresources/information_property_list)
