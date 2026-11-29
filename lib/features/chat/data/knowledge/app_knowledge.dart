class AppKnowledgeCard {
  final String id;
  final List<String> keywords;
  final String text;

  const AppKnowledgeCard({
    required this.id,
    required this.keywords,
    required this.text,
  });
}

String resolveCardText(String text, String languageCode) {
  return text.replaceAllMapped(
    RegExp(r'\{\{([^|{}]+)\|([^|{}]+)\}\}'),
    (match) => languageCode == 'ar' ? match.group(2)! : match.group(1)!,
  );
}

const String appFeatureIndex = '''CureLink features: account (sign up, log in, reset password, log out); roles (Patient, Caregiver, Both) and mode switch; home; add/edit/delete medicine; Schedule; Calendar; reminders (mark as taken, snooze); Notifications; caregiver connections; Emergency SOS; Profile and Settings (language, theme). The robot button opens this assistant.''';

const List<AppKnowledgeCard> appKnowledgeCards = [
  AppKnowledgeCard(
    id: 'account',
    keywords: [
      'sign up', 'signup', 'create account', 'create an account',
      'log in', 'login', 'sign in', 'forgot password', 'reset password',
      'change password', 'log out', 'logout', 'sign out', 'تسجيل الدخول',
      'سجل دخول', 'انشاء حساب', 'عمل حساب', 'حساب جديد', 'نسيت كلمة المرور',
      'نسيت الباسورد', 'نسيت الرقم السري', 'استعادة كلمة المرور', 'تغيير كلمة المرور', 'تسجيل الخروج',
      'اسجل خروج', 'اعمل لوج اوت', 'تسجيل جديد', 'forgot my password',
      'forgot the password', 'forget password', 'lost my password',
      'lost password', 'cant log in', 'cannot log in', 'cant login',
      'cant sign in', 'register account', 'how to register',
      'register in the app', 'تسجيل حساب',
    ],
    text: 'Sign up: enter name (2+ characters), phone (10–15 digits), email, password (8+ characters) and confirm it, then {{Create account|إنشاء حساب}}. Log in with email and password. Forgot password: login screen → {{Forgot password?|هل نسيت كلمة المرور؟}} → {{Send Reset Link|إرسال رابط إعادة التعيين}}. Log out: {{Profile|الملف الشخصي}} → {{Settings|الإعدادات}} → {{Log out|تسجيل الخروج}}.',
  ),
  AppKnowledgeCard(
    id: 'roles',
    keywords: [
      'caregiver mode', 'patient mode', 'age group', 'switch mode', 'active mode',
      'change role', 'my role', 'choose role', 'which role', 'role selection',
      'my role in the app', 'role in the app', 'وضع المريض', 'وضع مقدم الرعاية',
      'الفئة العمرية', 'الوضع النشط', 'تبديل الوضع', 'تغيير الوضع', 'دوري',
      'تغيير الدور', 'اختيار الدور', 'كلاهما',
    ],
    text: 'After sign-up the user chooses an age group ({{Child|طفل}}, {{Teen / Adult|مراهق / بالغ}}, {{Older Adult|كبير السن}}) and a role ({{Patient|مريض}}, {{Caregiver|مقدم رعاية}}, {{Both|كلاهما}}). Child and Older Adult can only be Patient. Users with Both switch between {{Patient Mode|وضع المريض}} and {{Caregiver Mode|وضع مقدم الرعاية}} on the home screen or in {{Profile|الملف الشخصي}} → {{Active Mode|الوضع النشط}}. There is no option to change role or age group after setup.',
  ),
  AppKnowledgeCard(
    id: 'profile',
    keywords: [
      'member id', 'my id', 'copy id', 'emergency contact', 'edit profile',
      'change my name', 'profile photo', 'profile picture', 'رقم العضوية', 'معرفي',
      'نسخ المعرف', 'جهة اتصال', 'جهة الطوارئ', 'جهة الاتصال', 'تعديل الملف الشخصي',
      'تغيير اسمي', 'صورة الملف الشخصي', 'ايديي',
    ],
    text: 'Profile setup asks for full name, emergency contact (name and phone) and an optional photo, then {{Save profile|حفظ الملف الشخصي}}. {{Profile|الملف الشخصي}} shows name, email, phone, role and {{Member ID|رقم العضوية}} with {{Copy ID|نسخ المعرّف}}; caregivers need this ID to connect. There is no option to edit profile details after setup.',
  ),
  AppKnowledgeCard(
    id: 'home',
    keywords: [
      'home screen', 'home page', 'care overview', 'next dose',
      'robot button', 'bottom bar', 'navigation bar', 'الصفحة الرئيسية', 'الشاشة الرئيسية',
      'لوحة التحكم', 'نظرة عامة', 'الجرعة القادمة', 'زر الروبوت', 'الشريط السفلي',
      'caregiver dashboard', 'patient dashboard', 'caregiver home', 'patient home',
    ],
    text: 'Patient home: greeting, next dose, today\'s medicines, {{Add medicine|إضافة دواء}} and the Emergency SOS entry. Caregiver home: {{Care overview|نظرة عامة على الرعاية}}, {{Add Patient|إضافة مريض}}, linked patient cards with taken/missed/pending counts, and recent missed-dose alerts; tap a patient to see and manage their medicines. Bottom navigation: {{Home|الرئيسية}}, {{Schedule|الجدول}}, {{Calendar|التقويم}}, {{Notifications|الإشعارات}}, {{Profile|الملف الشخصي}}. The robot button opens this assistant.',
  ),
  AppKnowledgeCard(
    id: 'add_medicine',
    keywords: [
      'add medicine', 'add medication', 'add a medicine', 'add a medication', 'new medicine',
      'add drug', 'add a drug', 'medicine form', 'save medicine', 'dose and quantity',
      'specific days', 'as needed', 'every other day', 'medicine image', 'medicine photo',
      'add pill', 'اضافة دواء', 'اضافة الدواء', 'اضيف دواء', 'ضيف دواء',
      'اضافة دوا', 'اضيف دوا', 'ضيف دوا', 'دواء جديد', 'دوا جديد',
      'حفظ الدواء', 'الجرعة والكمية', 'ايام محددة', 'عند الحاجة', 'يوم بعد يوم',
      'صورة الدواء', 'علاقة الدواء بالطعام', 'مدة العلاج',
    ],
    text: '{{Add medicine|إضافة دواء}} (patient home; a caregiver taps a linked patient first). Fields: {{Medication name|اسم الدواء}} (suggestions appear as you type), {{Dose & quantity|الجرعة والكمية}}, {{Time|الوقت}} (one or more), {{Relation to food|علاقة الدواء بالطعام}} (before, after, none), {{Frequency & duration|التكرار ومدة العلاج}} (every day, every other day, specific days, as needed; 7, 14, 30 days or ongoing), optional description, notes and a gallery image. Required: name, dose, frequency, duration and at least one time. Finish with {{Save Medicine|حفظ الدواء}}. The start date is set to today automatically.',
  ),
  AppKnowledgeCard(
    id: 'edit_delete_medicine',
    keywords: [
      'edit medicine', 'edit medication', 'edit a medicine', 'delete medicine', 'delete medication',
      'remove medicine', 'remove medication', 'medicine details', 'change medicine time', 'change reminder time',
      'edit time', 'تعديل دواء', 'تعديل الدواء', 'اعدل الدواء', 'اعدل دوا',
      'عدل الدوا', 'حذف دواء', 'حذف الدواء', 'امسح دواء', 'امسح الدوا',
      'شيل الدوا', 'تفاصيل الدواء', 'تغيير ميعاد الدواء', 'اغير ميعاد',
    ],
    text: 'Tap a medicine to open its details, then {{Edit medicine|تعديل الدواء}} or {{Delete medicine|حذف الدواء}} (asks for confirmation). Only the patient can delete a medicine; a linked caregiver can add and edit.',
  ),
  AppKnowledgeCard(
    id: 'schedule',
    keywords: [
      'my schedule', 'todays doses', 'due now', 'upcoming doses',
      'missed status', 'جدول الادوية',
      'جرعات اليوم', 'فات موعدها', 'تم تناولها',
      'schedule page', 'schedule screen', 'schedule tab', 'the schedule tab',
      'schedule of doses', 'الجرعات في الجدول', 'صفحة الجدول', 'شاشة الجدول',
      'جدولي', 'جدول الجرعات',
    ],
    text: '{{Schedule|الجدول}} lists dose cards with name, dosage, time and status. Tabs: {{Yesterday|أمس}}, {{Today|اليوم}}, {{All|الكل}}. Statuses: {{Upcoming|قادمة}}, {{Due now|موعدها الآن}}, {{Taken|تم تناولها}}, {{Snoozed|مؤجلة}}, {{Missed|فات موعدها}}.',
  ),
  AppKnowledgeCard(
    id: 'calendar',
    keywords: [
      'month view', 'dose history', 'history of doses', 'past doses',
      'سجل الجرعات', 'الجرعات السابقة', 'عرض الشهر',
      'calendar page', 'calendar screen', 'calendar tab', 'open the calendar',
      'app calendar', 'صفحة التقويم', 'شاشة التقويم', 'افتح التقويم', 'تقويم التطبيق',
    ],
    text: '{{Calendar|التقويم}} shows a month view with markers on days that have doses; tap a day to see its doses and statuses. Dose actions (taken, snooze) happen from the reminder, not the calendar. The dose-history icon does not currently work.',
  ),
  AppKnowledgeCard(
    id: 'reminders',
    keywords: [
      'mark as taken', 'mark taken', 'i took', 'missed dose', 'missed a dose', 'no notification',
      'notification not working', 'alarm permission',
      'اخذت الدواء', 'اخدت الدواء', 'اخدت الدوا',
      'جرعة فائتة', 'فاتتني جرعة', 'الاشعار مش بيظهر', 'مش بيجيلي تنبيه', 'مش جاي اشعار',
      'اذن المنبه',
      'reminder is not working', 'my reminder is not working',
      'reminder isnt working', 'reminder doesnt work', 'reminder not showing',
      'reminder not appearing', 'how do i snooze', 'how to snooze',
      'can i snooze', 'snooze doses', 'snooze a medicine',
      'تاجيل للجرعة', 'تاجيل الدواء', 'تاجيل للدواء', 'اعمل تاجيل',
      'ازاي اجل الجرعة', 'اجل الجرعة', 'اجل الدواء', 'التذكير مش شغال',
      'التذكير مش بيشتغل', 'التذكير مش بيظهر', 'تذكير الدواء مش شغال',
      'reminder screen', 'reminder page', 'reminder notification', 'set a reminder',
      'set reminder', 'dose reminder', 'medicine reminder', 'medication reminder',
      'reminder not working', 'reminders not working', 'snooze a dose',
      'snooze the dose', 'snooze the reminder', 'snooze button', 'alarm sound',
      'medication alarm', 'تذكير الدواء', 'تذكير الجرعة', 'تذكيرات الادوية',
      'شاشة التذكير', 'تاجيل الجرعة', 'تاجيل التذكير', 'زر التاجيل',
      'منبه الدواء', 'منبه الجرعة',
    ],
    text: 'At dose time the app sends a reminder and can open the reminder screen with {{Mark as taken|أخذت الدواء}}, {{Snooze 10 minutes|تأجيل 10 دقائق}} and {{Snooze 30 minutes (Before food)|تأجيل 30 دقيقة (قبل الأكل)}}. A dose is due at its scheduled time and becomes missed after about 10 minutes without confirmation; taken or missed doses cannot be changed from the reminder. Accepted caregivers get an alert for a missed dose. If reminders do not appear, check the device\'s notification and alarm permissions ({{Settings|الإعدادات}} → Alarm permissions).',
  ),
  AppKnowledgeCard(
    id: 'notifications',
    keywords: [
      'notifications page', 'notification page', 'notifications list', 'alerts page', 'notification feed',
      'صفحة الاشعارات', 'قائمة الاشعارات', 'صفحة التنبيهات',
      'اشعارات التطبيق', 'شاشة الاشعارات',
    ],
    text: '{{Notifications|الإشعارات}} lists recent alerts plus doses from the last and next 30 days, with medicine, dosage, date and status.',
  ),
  AppKnowledgeCard(
    id: 'connections',
    keywords: [
      'connect caregiver', 'link caregiver', 'add patient', 'patient id', 'send request',
      'connection request', 'accept request', 'reject request', 'pending request', 'caregiver request',
      'patient connections', 'link patient', 'connect patient', 'ربط مقدم الرعاية', 'ربط مريض',
      'اربط مريض', 'اضافة مريض', 'اضيف مريض', 'معرف المريض', 'ارسال الطلب',
      'طلب ربط', 'طلب اتصال', 'قبول الطلب', 'رفض الطلب', 'ارتباطات المرضى',
      'ربط الحساب',
    ],
    text: 'A caregiver taps {{Add Patient|إضافة مريض}} (or {{Profile|الملف الشخصي}} → {{Patient connections|ارتباطات المرضى}}), enters the patient\'s {{Patient ID|معرّف المريض}} and taps {{Send request|إرسال الطلب}}. The patient opens the same connections page and taps {{Accept|قبول}} or {{Reject|رفض}}. After acceptance the caregiver can view, add and edit that patient\'s medicines and receives missed-dose alerts. A rejected request can be retried with the same ID. Requests fail for unknown IDs, your own ID, or an already pending/accepted link.',
  ),
  AppKnowledgeCard(
    id: 'sos',
    keywords: [
      'sos', 'emergency button', 'emergency page', 'panic button', 'alert my caregiver',
      'hold 3 seconds', 'press and hold', 'زر الطوارئ', 'صفحة الطوارئ', 'استغاثة',
      'بلاغ طوارئ', 'اضغط باستمرار', 'نداء الطوارئ',
    ],
    text: 'Patient home → {{Emergency SOS|طوارئ SOS}}. Press and hold the button for 3 seconds. The app alerts the patient\'s accepted caregivers and shows the sending status, with a retry if it fails. It does not call emergency services and does not notify the emergency contact saved in the profile. The Emergency page also lists connected caregivers and the emergency contact.',
  ),
  AppKnowledgeCard(
    id: 'settings',
    keywords: [
      'settings page', 'change language', 'language settings', 'app language',
      'change app language', 'change the language', 'switch language',
      'dark mode', 'light mode',
      'switch to arabic', 'switch to english', 'اعدادات اللغة', 'لغة التطبيق',
      'تغيير اللغة', 'الوضع الداكن', 'الوضع الفاتح', 'غير اللغة',
      'خلي التطبيق عربي', 'خلي التطبيق انجليزي', 'app theme', 'dark theme',
      'light theme', 'change theme', 'change the theme', 'app appearance',
      'settings screen', 'صفحة الاعدادات', 'شاشة الاعدادات', 'اعدادات التطبيق',
      'غير الثيم', 'تغيير الثيم', 'مظهر التطبيق',
    ],
    text: '{{Profile|الملف الشخصي}} → {{Settings|الإعدادات}}: language ({{English|English}} or {{Arabic|العربية}}), appearance ({{Light|فاتح}}, {{Dark Mode|الوضع الداكن}}, {{System|النظام}}), Alarm permissions for reminders, and {{Log out|تسجيل الخروج}}. Language and appearance are saved on this device.',
  ),
  AppKnowledgeCard(
    id: 'not_available',
    keywords: [
      'download my data',
      'multiple profiles', 'change age group', 'start date', 'اعادة طلب',
      'تصدير', 'تنزيل بياناتي', 'نسخة احتياطية', 'اكثر من ملف', 'تغيير الفئة العمرية',
      'تاريخ البداية', 'تاريخ بدء',
      'refill reminder', 'refill reminders', 'reorder in the app', 'export my data',
      'export data', 'export medication list', 'export my medicines', 'export to pdf',
      'backup my data', 'back up my data', 'data backup', 'تذكير ريفيل',
      'ريفيل في التطبيق', 'تصدير البيانات', 'تصدير الادوية',
    ],
    text: 'Not available in CureLink: refill/reorder reminders, exporting data, multiple profiles, editing profile, role or age group after setup, choosing a medicine start date, and a working dose-history screen. Say so plainly and suggest the closest existing feature.',
  ),
];
