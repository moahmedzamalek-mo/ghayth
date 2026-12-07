# Ghayth (غيث) - Offline-First Emergency Aid & Coordination App

تطبيق فلاتر متكامل مبني بلغة Dart ومستوحى من تصميم **Ghayth** لطلب وتنسيق المساعدات الإغاثية في حالات الطوارئ وانقطاع شبكات الاتصال والإنترنت (Offline-First).

---

## 📱 مميزات وشاشات التطبيق (Screens & Features)

1. **شاشة البداية (Splash Screen)**
   - أيقونة التطبيق ثلاثية الأبعاد مع تأثير الظلال في إطار بيضاوي ناعم.
   - اسم التطبيق **GHAYTH** باللون الأخضر المميز مع شريط تحميل تقدمي متحرك.
   - انتقال تلقائي سلس إلى شاشات التعريف (Onboarding).

2. **شاشات التعريف والتهيئة (Onboarding Flow)**
   - شاشة 1: **Help that works offline** مع أيقونة الـ WiFi المقطوع الدائرية وشرح عمل التطبيق بدون إنترنت.
   - شاشة 2: **Find aid near you** مع أيقونة الموقع الدائرية وشرح البحث عن الملاجئ والنقاط الطبية ومراكز التوزيع.
   - شاشة 3: **Ask for help, share help** مع أيقونة القلب الدائرية ومؤشر الصفحات التفاعلي (4 نقاط / كبسولة).
   - شاشة ملخص المزايا: **Help that reaches you, even offline.** مع كروت الميزات وزر البدء (`Get started →`).

3. **المصادقة وتسجيل الدخول (Authentication)**
   - **Login Screen**:
     - تسجيل الدخول بالبريد الإلكتروني / اسم المستخدم وكلمة المرور مع إمكانية إظهار/إخفاء كلمة المرور.
     - خيار استعادة كلمة المرور `Forgot Password?`.
     - زر تسجيل الدخول الرئيسي وزر المتابعة أوفلاين `Continue as Offline`.
     - تسجيل الدخول عبر Google و Facebook و Apple.
     - رابط إنشاء حساب جديد `Create account`.
   - **Create Account Screen**:
     - الاسم بالكامل، البريد الإلكتروني، رقم الهاتف (+20)، كلمة المرور وتأكيد كلمة المرور.
     - الموافقة على الشروط وسياسة الخصوصية.
   - **Verify Account Screen (OTP)**:
     - 6 مربعات لإدخال كود التحقق الرقمي مع التنقل التلقائي بين الخانات.
     - إعادة إرسال الكود `Resend Code`.

4. **الشاشة الرئيسية (Home Dashboard)**
   - بانر حالة الاتصال: **You're offline** وحفظ الطلبات على الجهاز محلياً.
   - كارت الإجراء الرئيسي المميز: **+ Request aid** (Food, water, medicine, shelter or rescue).
   - إحصائيات سريعة:
     - **Saved on device** (محفوظ على الهاتف)
     - **Waiting to sync** (في انتظار المزامنة)
     - **Confirmed** (مؤكد ومُرسل)
   - قائمة الطلبات الأخيرة مع شارات الحالة الملونة (أخضر / ذهبي).

5. **شاشة تقديم طلب إغاثة جديد (New Aid Request)**
   - اختيار نوع الاحتياج من شبكة الاختيارات: Food, Water, Medicine, Shelter, Blanket, Other.
   - درجة الإلحاح: Normal و Urgent (بلون أحمر داكن مميز).
   - عداد عدد الأفراد مع أزرار الزيادة والنقصان `[-] 4 [+]`.
   - تفاصيل إضافية ورقم التواصل الاختياري.
   - **استبيان الطوارئ (Questionnaire)** مع أزرار Yes / No التفاعلية:
     - توفر الإسعافات الأولية
     - وجود مرضى مزمنين (مع إظهار حقل كتابة اسم الدواء تلقائياً عند اختيار Yes)
     - توفر الكهرباء
     - توفر الإنترنت
     - وجود أطفال أو كبار سن
     - وجود ذوي احتياجات خاصة
     - وجود نساء حوامل
   - كارت دقة الموقع الجغرافي ونظام الـ GPS مع زر التحديث.
   - زر الحفظ على الجهاز: **Save on this phone**.

6. **شاشة تفاصيل الطلب المحفوظ (Request Details)**
   - كود الطلب المميز مثل `GH-0411-A7` مع إمكانية نسخه بضغطة زر.
   - تنبيه حالة الإرسال: **Not sent yet**.
   - كروت ملخص الإلحاح ونوع الاحتياج وعدد الأفراد.
   - تفاصيل إجابات الاستبيان المكتمل.
   - أزرار تعديل الطلب وإلغاء الطلب (مع نافذة تأكيد الحذف).
   - زر الإرسال عبر الأجهزة القريبة: **Send via nearby device**.
   - زر استعراض جميع طلباتي: **View my requests**.

7. **شاشة المزامنة وتمرير البيانات (Sync & Relay)**
   - وضعية عدم توفر الإنترنت وتفعيل تمرير الطلبات عبر الهواتف القريبة.
   - عدادات الطلبات الحالية.
   - قائمة الأجهزة القريبة (NEARBY DEVICES) عبر البلوتوث والـ Wi-Fi Direct مع شارات الحالة (Connected, Connecting, Available).
   - زر المزامنة الفورية: **Sync now** مع محاكاة إرسال وتحديث حالات الطلبات.

8. **شاشة الإعدادات (Settings)**
   - بطاقة الملف الشخصي مع زر التعديل.
   - إعدادات المزامنة التلقائية (Auto-sync) وتمرير الشبكة المتداخلة (Nearby relay).
   - أذونات البلوتوث والموقع الجغرافي.
   - الخصوصية والتخزين المشفر (Encrypted storage).
   - زر مسح البيانات المحلية (Clear local data).

9. **شاشة سجل الطلبات (Requests Tab)**
   - فلترة الطلبات: All, Saved on device, Waiting, Confirmed.
   - بحث فوري بالاسم أو الكود.
   - إمكانية إضافة طلب جديد أو فتح تفاصيل أي طلب.

---

## 🛠️ هيكلية المشروع (Project Architecture)

```
lib/
├── constants/
│   ├── app_colors.dart         # الألوان الأساسية وتدرجات الأخضر والبيج
│   └── app_theme.dart          # الثيم العام والخطوط وحواف الكروت
├── models/
│   ├── aid_request.dart        # نموذج بيانات طلب الإغاثة وحالاته
│   ├── nearby_device.dart      # نموذج الأجهزة القريبة وقوة الإشارة
│   └── user_profile.dart       # بيانات المستخدم
├── services/
│   └── app_state.dart          # إدارة حالة التطبيق (ChangeNotifier) والبيانات المحلية
├── widgets/
│   ├── custom_text_field.dart   # حقول الإدخال المصممة
│   ├── metric_card.dart        # كروت الأرقام والإحصائيات
│   ├── selection_chip.dart     # خيارات التصنيفات
│   ├── status_badge.dart       # شارات الحالات (Saved, Waiting, Connected, ...)
│   └── yes_no_selector.dart    # أزرار Yes/No التفاعلية للاستبيان
└── screens/
    ├── splash_screen.dart
    ├── main_navigation_screen.dart
    ├── onboarding/
    │   ├── onboarding_pageview_screen.dart
    │   └── onboarding_summary_screen.dart
    ├── auth/
    │   ├── login_screen.dart
    │   ├── register_screen.dart
    │   └── otp_verification_screen.dart
    ├── home/
    │   └── home_screen.dart
    ├── requests/
    │   ├── new_request_screen.dart
    │   ├── request_details_screen.dart
    │   └── requests_list_screen.dart
    └── settings/
        └── settings_screen.dart
```

---

## 🚀 كيفية التشغيل (How to Run)

لتشغيل المشروع في بيئة التطوير الخاصة بك:

```bash
cd "C:\Users\Administrator\.gemini\antigravity\scratch\ghayth_app2"
flutter pub get
flutter run
```

لتشغيل الاختبارات والتأكد من سلامة الكود:
```bash
flutter test
dart analyze lib
```
