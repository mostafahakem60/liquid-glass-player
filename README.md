# Liquid Glass Player

تطبيق مشغل وسائط Flutter بتصميم Apple iOS Liquid Glass مستوحى من iOS 27.

## المتطلبات
- Flutter 3.16+
- Android SDK
- Xcode (للبناء على iOS)

## التثبيت والبناء

```bash
# 1. جلب التبعigkeiten
flutter pub get

# 2. بناء APK للتصحيح (Debug)
flutter build apk --debug --split-per-abi

# 3. بناء APK نهائي (Release)
flutter build apk --release --split-per-abi

# 4. التثبيت على جهاز متصل
flutter install
```

## هيكل الملفات
- `lib/` — كود Dart للتطبيق
- `android/` — إعدادات البناء لنظام Android
- `assets/fonts/` — خطوط SF Pro و SF Arabic (يجب إضافتها يدوياً)

## ملاحظات هامة
1. أضف ملفات الخطوط `SF-Pro.ttf` و `SF-Arabic.ttf` إلى `assets/fonts/` قبل البناء.
2. تحقق من تراخيص خطوط Apple قبل توزيع التطبيق.
3. أيقونات SF Symbols غير مضمنة احتراماً لترخيص Apple؛ تُستخدم `cupertino_icons` كبديل.
4. للتوقيع النهائي، أضف ملف keystore وحدد متغيرات البيئة:
   - `RELEASE_STORE_FILE`
   - `RELEASE_STORE_PASSWORD`
   - `RELEASE_KEY_ALIAS`
   - `RELEASE_KEY_PASSWORD`

## الرابط
https://github.com/mostafahakem60/liquid-glass-player
