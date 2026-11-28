// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'كيور لينك';

  @override
  String welcome(String name) {
    return 'مرحباً، $name!';
  }

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get tagline => 'رعاية تبقى متصلة';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get continueButton => 'متابعة';

  @override
  String get done => 'تم';

  @override
  String stepOfTotal(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get onboardingTitle1 => 'لا تفوّت أي جرعة';

  @override
  String get onboardingSubtitle1 =>
      'تذكيرات لطيفة تساعدك على تناول كل جرعة في موعدها';

  @override
  String get onboardingTitle2 => 'تابع رحلة أدويتك';

  @override
  String get onboardingSubtitle2 => 'اطّلع على المواعيد والسجل والتقدم';

  @override
  String get onboardingTitle3 => 'ابقَ على تواصل مع مقدمي الرعاية';

  @override
  String get onboardingSubtitle3 => 'شارك فقط ما توافق عليه';

  @override
  String get welcomeBack => 'مرحباً بعودتك';

  @override
  String get signInToContinue => 'سجّل الدخول للمتابعة.';

  @override
  String get emailOrPhone => 'البريد الإلكتروني أو رقم الهاتف';

  @override
  String get createAccountSubtitle =>
      'أنشئ حسابك في كيور لينك للبقاء على اتصال.';

  @override
  String get enterYourName => 'أدخل اسمك';

  @override
  String get enterYourPhone => 'أدخل رقم هاتفك';

  @override
  String get enterYourEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get createPassword => 'أنشئ كلمة مرور';

  @override
  String get reEnterPassword => 'أعد إدخال كلمة المرور';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get somethingWentWrong => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get userSessionNotFound =>
      'لم يتم العثور على جلسة المستخدم. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String get couldNotSaveAgeGroup =>
      'تعذر حفظ الفئة العمرية. يرجى المحاولة مرة أخرى.';

  @override
  String get emailAlreadyRegistered => 'هذا البريد الإلكتروني مسجل بالفعل.';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get loginEmailHint => 'أدخل بريدك الإلكتروني';

  @override
  String get loginPasswordHint => 'أدخل كلمة المرور';

  @override
  String get enterPassword => 'أدخل كلمة المرور';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get invalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get authenticationFailed =>
      'فشل تسجيل الدخول. يرجى المحاولة مرة أخرى.';

  @override
  String get completeProfileSubtitle =>
      'أضف معلوماتك حتى يتمكن كيور لينك من تقديم تجربة رعاية أفضل.';

  @override
  String get tapToAddPhoto => 'اضغط لإضافة صورة شخصية';

  @override
  String get personalInformation => 'المعلومات الشخصية';

  @override
  String get basicProfileDetails => 'بيانات ملفك الشخصي الأساسية';

  @override
  String get pleaseEnterName => 'يرجى إدخال اسمك';

  @override
  String get nameMinLength => 'يجب أن يحتوي الاسم على حرفين على الأقل';

  @override
  String get cureLinkId => 'معرّف كيور لينك';

  @override
  String get caregiverConnectionIdHint =>
      'استخدم هذا المعرّف عند الارتباط بمقدمي الرعاية';

  @override
  String get emergencyContact => 'جهة اتصال للطوارئ';

  @override
  String get emergencyContactHint => 'شخص يمكننا التواصل معه في حالات الطوارئ';

  @override
  String get contactName => 'اسم جهة الاتصال';

  @override
  String get enterFullName => 'أدخل الاسم الكامل';

  @override
  String get pleaseEnterEmergencyContactName =>
      'يرجى إدخال اسم جهة اتصال الطوارئ';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get enterPhoneNumber => 'أدخل رقم الهاتف';

  @override
  String get pleaseEnterEmergencyPhone => 'يرجى إدخال رقم هاتف الطوارئ';

  @override
  String get validPhoneNumber => 'أدخل رقم هاتف صالح';

  @override
  String get pleaseWaitGeneratingId =>
      'يرجى الانتظار حتى ننشئ معرّف كيور لينك الخاص بك.';

  @override
  String get choosePhotoMethod => 'اختر الطريقة التي تريد بها إضافة صورتك';

  @override
  String get chooseFromGallery => 'اختيار من المعرض';

  @override
  String get selectPhotoFromDevice => 'اختر صورة من جهازك';

  @override
  String get useCamera => 'استخدام الكاميرا';

  @override
  String get takeNewProfilePhoto => 'التقاط صورة شخصية جديدة';

  @override
  String get unableToSelectImage => 'تعذر اختيار الصورة.';

  @override
  String get pleaseWaitIdGenerated =>
      'يرجى الانتظار حتى يتم إنشاء معرّف كيور لينك الخاص بك.';

  @override
  String get profileCompleted => 'اكتمل الملف الشخصي';

  @override
  String get profileCreatedSuccessfully =>
      'تم إنشاء ملفك الشخصي في كيور لينك بنجاح.';

  @override
  String get yourCureLinkId => 'معرّف كيور لينك الخاص بك';

  @override
  String get firebasePermissionDenied =>
      'تم رفض صلاحية Firebase أثناء إنشاء معرّف كيور لينك.';

  @override
  String get noAuthenticatedUser =>
      'لم يتم العثور على مستخدم مسجل الدخول. يرجى تسجيل الدخول أولاً.';

  @override
  String get networkError =>
      'حدث خطأ في الشبكة. يرجى التحقق من اتصال الإنترنت.';

  @override
  String get unableToGenerateId => 'تعذر إنشاء معرّف كيور لينك فريد.';

  @override
  String get profilePermissionDenied =>
      'ليس لديك صلاحية لحفظ هذا الملف الشخصي.';

  @override
  String get sessionExpired =>
      'انتهت جلسة المستخدم. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String get idNotAvailable => 'غير متاح';

  @override
  String get invalidEmail => 'عنوان البريد الإلكتروني غير صالح.';

  @override
  String get forgotPasswordSubtitle =>
      'أدخل بريدك الإلكتروني وسنرسل لك رابطًا لإعادة تعيين كلمة المرور';

  @override
  String get sendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get backToLogin => 'العودة لتسجيل الدخول';

  @override
  String get passwordResetEmailSent =>
      'تم إرسال بريد إعادة تعيين كلمة المرور. تحقق من بريدك الإلكتروني.';

  @override
  String get userNotFound => 'لا يوجد حساب مرتبط بهذا البريد الإلكتروني';

  @override
  String get passwordResetFailed => 'تعذر إرسال بريد إعادة تعيين كلمة المرور';

  @override
  String get weakPassword => 'كلمة المرور ضعيفة جدًا. استخدم 8 أحرف على الأقل.';

  @override
  String get noInternetConnection =>
      'لا يوجد اتصال بالإنترنت. تحقق من الشبكة وحاول مرة أخرى.';

  @override
  String get emailSignupDisabled =>
      'التسجيل باستخدام البريد الإلكتروني غير مفعّل في Firebase بعد.';

  @override
  String get tooManyAttempts =>
      'محاولات كثيرة جدًا. انتظر قليلاً ثم حاول مرة أخرى.';

  @override
  String get couldNotCreateAccount =>
      'تعذر إنشاء الحساب. يرجى المحاولة مرة أخرى.';

  @override
  String get profileSaveFailed =>
      'تم إنشاء الحساب، لكن تعذر حفظ ملفك الشخصي. يرجى المحاولة مرة أخرى.';

  @override
  String get pageNotFound => 'الصفحة غير موجودة';

  @override
  String noRouteDefined(String route) {
    return 'لا يوجد مسار معرف لـ $route';
  }

  @override
  String get enterDetails => 'أدخل البيانات';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get name => 'الاسم';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get fieldError => 'تحقق من هذا الحقل وحاول مرة أخرى.';

  @override
  String get fieldStates => 'حالات الحقول';

  @override
  String get stateDefault => 'افتراضي';

  @override
  String get stateFocus => 'نشط';

  @override
  String get stateFilled => 'ممتلئ';

  @override
  String get stateError => 'خطأ';

  @override
  String get stateDisabled => 'معطّل';

  @override
  String get chooseYourRole => 'اختر دورك';

  @override
  String get personaFirst => 'الشخصية أولاً';

  @override
  String get ageGroupSubtitle => 'اختر الفئة العمرية المناسبة لك.';

  @override
  String get roleChild => 'طفل';

  @override
  String get roleTeenAdult => 'مراهق / بالغ';

  @override
  String get roleOlderAdult => 'كبير السن';

  @override
  String get childRoleHint => 'الطفل مريض فقط؛ لا تظهر الأدوار غير الصالحة.';

  @override
  String get teenAdultRoleHint =>
      'اختر مريض أو مقدم رعاية أو كليهما. الوضع الافتراضي عند اختيار كليهما هو وضع المريض.';

  @override
  String get olderAdultRoleHint =>
      'كبير السن مريض فقط؛ لا تظهر الأدوار غير الصالحة.';

  @override
  String get rolePatient => 'مريض';

  @override
  String get roleCaregiver => 'مقدم رعاية';

  @override
  String get roleBoth => 'كلاهما';

  @override
  String get usePatientHint => 'استخدم كيور لينك كمريض.';

  @override
  String get useCaregiverHint => 'استخدم كيور لينك كمقدم رعاية.';

  @override
  String get switchModesHint => 'بدّل بين الوضعين عند الحاجة.';

  @override
  String get completeProfile => 'أكمل ملفك الشخصي';

  @override
  String get profilePhoto => 'الصورة الشخصية';

  @override
  String get selectedRole => 'الدور المختار';

  @override
  String get ageGroup => 'الفئة العمرية';

  @override
  String get userIdPlaceholder => 'معرّف المستخدم - مؤقت';

  @override
  String get generatedAfterSetup => 'يُنشأ بعد الإعداد';

  @override
  String get patientMode => 'وضع المريض';

  @override
  String get caregiverMode => 'وضع مقدم الرعاية';

  @override
  String get saveProfile => 'حفظ الملف الشخصي';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navSchedule => 'الجدول';

  @override
  String get navCalendar => 'التقويم';

  @override
  String get navNotifications => 'الإشعارات';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get today => 'اليوم';

  @override
  String get tomorrow => 'غداً';

  @override
  String get all => 'الكل';

  @override
  String get morning => 'الصباح';

  @override
  String get evening => 'المساء';

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get medicationPlanToday => 'هذه خطة أدويتك لليوم.';

  @override
  String get nextDose => 'الجرعة التالية';

  @override
  String inDuration(String time) {
    return 'بعد $time';
  }

  @override
  String scheduledTime(String time) {
    return 'الموعد المحدد · $time';
  }

  @override
  String get statusUpcoming => 'قادمة';

  @override
  String get statusDueNow => 'حان وقتها';

  @override
  String get statusTaken => 'تم تناولها';

  @override
  String get statusMissed => 'فائتة';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get todaysProgress => 'تقدم اليوم';

  @override
  String progressCount(int done, int total) {
    return '$done من $total';
  }

  @override
  String get emergencySos => 'طوارئ / SOS';

  @override
  String get olderHomeTitle => 'يومك مخطط بوضوح';

  @override
  String get olderHomeSubtitle => 'كل خطوة تالية بسيطة وواضحة.';

  @override
  String get confirmDose => 'تأكيد الجرعة';

  @override
  String get medicationReminder => 'تذكير بالدواء';

  @override
  String get timeForYourMedication => 'حان وقت دوائك';

  @override
  String get remindMeLater => 'ذكّرني لاحقاً';

  @override
  String get doseRecorded => 'تم تسجيل الجرعة';

  @override
  String get doseComplete => 'اكتملت الجرعة';

  @override
  String get progressUpdated => 'تم تحديث التقدم.';

  @override
  String get childHomeTitle => 'هل أنت جاهز لمهمة اليوم؟';

  @override
  String get childHomeSubtitle => 'خطوة صغيرة في كل مرة. أنت قادر على ذلك!';

  @override
  String starsNextBadge(int stars, int target) {
    return '$stars نجوم · الشارة التالية عند $target';
  }

  @override
  String get missionProgress => 'تقدم المهمة';

  @override
  String get myMission => 'مهمتي';

  @override
  String get markAsTaken => 'تحديد كمأخوذ';

  @override
  String get starEarned => 'ربحت نجمة!';

  @override
  String get braveRoutineBadge => 'شارة الروتين الشجاع';

  @override
  String get addMedicine => 'إضافة دواء';

  @override
  String get editMedicine => 'تعديل الدواء';

  @override
  String get deleteMedicine => 'حذف الدواء';

  @override
  String get medicineDetails => 'تفاصيل الدواء';

  @override
  String get medicationName => 'اسم الدواء';

  @override
  String get descriptionPlaceholder => 'نص الوصف.';

  @override
  String get dose => 'الجرعة';

  @override
  String get quantity => 'الكمية';

  @override
  String get time => 'الوقت';

  @override
  String get frequency => 'التكرار';

  @override
  String get duration => 'المدة';

  @override
  String get conditions => 'الحالات';

  @override
  String get timing => 'التوقيت';

  @override
  String get instructions => 'التعليمات';

  @override
  String get notes => 'ملاحظات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get patientName => 'اسم المريض';

  @override
  String get settings => 'الإعدادات';

  @override
  String get theme => 'المظهر';

  @override
  String get permissions => 'الأذونات';

  @override
  String get helpAndSupport => 'المساعدة والدعم';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get caregiverDashboard => 'لوحة مقدم الرعاية';

  @override
  String get careOverview => 'نظرة عامة على الرعاية';

  @override
  String get careOverviewSubtitle =>
      'راجع المرضى المرتبطين والعناصر التي تحتاج انتباهاً.';

  @override
  String get addPatient => 'إضافة مريض';

  @override
  String get connectedPatients => 'المرضى المرتبطون';

  @override
  String get needsAttention => 'يحتاج انتباهاً';

  @override
  String get onTrack => 'على المسار الصحيح';

  @override
  String get latestMedicationMissed => 'الأحدث: دواء فائت';

  @override
  String get latestDoseTaken => 'الأحدث: تم تناول الجرعة';

  @override
  String dosesSummary(int taken, int missed, int pending) {
    return 'تم تناولها $taken · فائتة $missed · قيد الانتظار $pending';
  }

  @override
  String get recentAlerts => 'أحدث التنبيهات';

  @override
  String get missedDose => 'جرعة فائتة';

  @override
  String get patientDetails => 'تفاصيل المريض';

  @override
  String get careManage => 'إدارة الرعاية';

  @override
  String get todaysMedications => 'أدوية اليوم';

  @override
  String get lightMode => 'فاتح';

  @override
  String get systemMode => 'النظام';

  @override
  String get logOutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get logOutConfirmMessage => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String get adherence => 'الالتزام';

  @override
  String get historyAndAlerts => 'السجل والتنبيهات';

  @override
  String get careAlerts => 'تنبيهات الرعاية';

  @override
  String get noNewAlerts => 'لا توجد تنبيهات جديدة';

  @override
  String get attentionItemsAppearHere =>
      'تظهر العناصر التي تحتاج انتباهاً هنا.';

  @override
  String get caregiverConnection => 'الارتباط بمقدم الرعاية';

  @override
  String get connectionState => 'حالة الارتباط';

  @override
  String get noLinkedPatients => 'لا يوجد مرضى مرتبطون';

  @override
  String get reviewPatientAndPermission => 'راجع المريض والإذن المطلوب.';

  @override
  String get patientId => 'معرّف المريض';

  @override
  String get placeholderUserId => 'معرّف المستخدم المؤقت';

  @override
  String get requestAccess => 'طلب الوصول';

  @override
  String get patient => 'المريض';

  @override
  String get readOnly => 'للقراءة فقط';

  @override
  String get manageMedications => 'إدارة الأدوية';

  @override
  String get pending => 'قيد الانتظار';

  @override
  String get waitingForApproval =>
      'في انتظار الموافقة. لا يتوفر أي وصول حالياً.';

  @override
  String get waitingForPatient => 'في انتظار المريض';

  @override
  String get approved => 'تمت الموافقة';

  @override
  String get shownAfterApproval => 'يظهر فقط بعد نقطة الموافقة.';

  @override
  String get connectedAppearsAfterApproval =>
      'تظهر حالة الارتباط فقط بعد الموافقة.';

  @override
  String get connectionManagementTitle => 'ارتباطات المرضى';

  @override
  String get connectionManagementSubtitle =>
      'يراجع المريض الطلب قبل منح صلاحية الوصول.';

  @override
  String get enterPatientId => 'أدخل معرّف CureLink الخاص بالمريض';

  @override
  String get sendConnectionRequest => 'إرسال الطلب';

  @override
  String get connectionRequestSent => 'تم إرسال الطلب. في انتظار رد المريض.';

  @override
  String get connectionAlreadyPending =>
      'يوجد طلب بالفعل في انتظار رد هذا المريض.';

  @override
  String get connectionAlreadyAccepted => 'أنت مرتبط بهذا المريض بالفعل.';

  @override
  String get patientIdNotFound => 'لم نعثر على حساب بهذا المعرّف.';

  @override
  String get cannotConnectSelf => 'لا يمكنك إرسال طلب إلى حسابك.';

  @override
  String get connectionProfileNameMissing =>
      'أكمل ملفك الشخصي قبل إرسال الطلب.';

  @override
  String get connectionRequestFailed =>
      'تعذر إتمام الطلب. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get incomingConnectionRequests => 'طلبات الارتباط الواردة';

  @override
  String get yourConnectionRequests => 'المرضى وحالة الطلبات';

  @override
  String get noConnectionRequests => 'لا توجد طلبات ارتباط حتى الآن.';

  @override
  String get acceptConnection => 'قبول';

  @override
  String get rejectConnection => 'رفض';

  @override
  String get connectionAccepted => 'تم قبول الطلب. أصبحت صلاحية الوصول مفعّلة.';

  @override
  String get connectionRejected => 'تم رفض الطلب.';

  @override
  String get connectionLoadFailed => 'تعذر تحميل طلبات الارتباط.';

  @override
  String get connectionPendingStatus => 'في انتظار ردك';

  @override
  String get connectionRejectedStatus => 'تم رفض الطلب';

  @override
  String get connectionAcceptedStatus => 'مرتبط';

  @override
  String get connectionPatientId => 'حساب المريض';

  @override
  String get connectionCaregiverLabel => 'مقدم الرعاية';

  @override
  String get connectionPermissionStatement =>
      'بقبولك، تسمح لمقدم الرعاية بعرض مواعيد أدويتك وإضافتها وتعديلها.';

  @override
  String get goodAfternoon => 'نهارك سعيد';

  @override
  String get goodEvening => 'مساء الخير';

  @override
  String greetingWithName(String greeting, String name) {
    return '$greeting، $name';
  }

  @override
  String get emptyMedicationsTitle => 'لا توجد أدوية لليوم';

  @override
  String get emptyMedicationsMessage => 'أضف دواءً لتظهر خطتك هنا.';

  @override
  String get allDosesDone => 'أنهيت جرعات اليوم';

  @override
  String get allDosesDoneMessage => 'لا توجد جرعات أخرى مجدولة اليوم.';

  @override
  String get retry => 'حاول مرة أخرى';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get sessionVerificationFailed =>
      'تعذر التحقق من حسابك. تحقق من اتصالك بالإنترنت.';

  @override
  String get sessionProfileIncomplete =>
      'يجب إكمال ملفك الشخصي. سجّل الدخول مجددًا لمتابعة التسجيل.';

  @override
  String get profileSignInAgain => 'من فضلك سجّل الدخول مرة أخرى.';

  @override
  String get profileLoadError => 'تعذر تحميل الملف الشخصي.';

  @override
  String get profileDefaultName => 'مستخدم CureLink';

  @override
  String get profileId => 'رقم العضوية';

  @override
  String get copyId => 'نسخ المعرّف';

  @override
  String get idCopied => 'تم نسخ المعرّف بنجاح';

  @override
  String get profilePersonalInfo => 'المعلومات الشخصية';

  @override
  String get profileEmail => 'البريد الإلكتروني';

  @override
  String get profilePhone => 'رقم الهاتف';

  @override
  String get profileRole => 'دور الحساب';

  @override
  String get profileNotSet => 'غير محدد';

  @override
  String get profileActiveMode => 'الوضع النشط';

  @override
  String get profilePatient => 'مريض';

  @override
  String get profileCaregiver => 'مقدم رعاية';

  @override
  String get profileModeUpdated => 'تم تغيير الوضع النشط.';

  @override
  String get profileModeUpdateError => 'تعذر تغيير الوضع النشط.';

  @override
  String get appPreferences => 'تفضيلات التطبيق';

  @override
  String get profileSettingsSubtitle => 'اللغة والمظهر والإعدادات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get appearance => 'المظهر';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get darkModeSubtitle => 'التبديل بين الوضع الفاتح والداكن';

  @override
  String get useSystemTheme => 'استخدام مظهر الجهاز';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get calendarTitle => 'التقويم';

  @override
  String get calendarDayDetails => 'تفاصيل الجرعات';

  @override
  String get calendarDoseHistory => 'سجل الجرعات';

  @override
  String get calendarRetry => 'إعادة المحاولة';

  @override
  String get calendarPatientUidMissing => 'معرّف المريض غير متاح.';

  @override
  String get calendarLoadError => 'تعذر تحميل بيانات التقويم. حاول مرة أخرى.';

  @override
  String get calendarNoDoses => 'لا توجد جرعات مسجلة في هذا اليوم.';

  @override
  String get calendarStatusUpcoming => 'قادمة';

  @override
  String get calendarStatusDue => 'موعدها الآن';

  @override
  String get calendarStatusTaken => 'تم تناولها';

  @override
  String get calendarStatusSnoozed => 'مؤجلة';

  @override
  String get calendarStatusMissed => 'فائتة';

  @override
  String get medSaveMedicine => 'حفظ الدواء';

  @override
  String get medSavedSuccessfully => 'تم حفظ الدواء بنجاح!';

  @override
  String get medPatientUnavailable => 'حساب المريض غير متاح';

  @override
  String get medNameRequired => 'من فضلك أدخل اسم الدواء';

  @override
  String get medDoseQuantity => 'الجرعة والكمية';

  @override
  String get medMealRelation => 'علاقة الدواء بالطعام';

  @override
  String get medBeforeFood => 'قبل الأكل';

  @override
  String get medAfterFood => 'بعد الأكل';

  @override
  String get medNoMealRelation => 'لا توجد علاقة بالطعام';

  @override
  String get medDoseRequired => 'من فضلك أدخل الجرعة والكمية';

  @override
  String get medTimeRequired => 'من فضلك اختر موعد الدواء';

  @override
  String get medSelectTime => 'اختر الموعد';

  @override
  String get medFrequencyDuration => 'التكرار ومدة العلاج';

  @override
  String get medFrequencyRequired => 'من فضلك اختر التكرار';

  @override
  String get medSelectFrequency => 'اختر التكرار';

  @override
  String get medDurationRequired => 'من فضلك اختر مدة العلاج';

  @override
  String get medSelectDuration => 'اختر مدة العلاج';

  @override
  String get medDescription => 'الوصف';

  @override
  String get medNotesInstructions => 'ملاحظات وشروط وتعليمات';

  @override
  String get medSelectDays => 'اختر الأيام';

  @override
  String get medCancel => 'إلغاء';

  @override
  String get medEveryDay => 'كل يوم';

  @override
  String get medEveryOtherDay => 'يوم بعد يوم';

  @override
  String get medSpecificDays => 'أيام محددة';

  @override
  String get medAsNeeded => 'عند الحاجة';

  @override
  String get medSevenDays => '7 أيام';

  @override
  String get medFourteenDays => '14 يومًا';

  @override
  String get medThirtyDays => '30 يومًا';

  @override
  String get medOngoing => 'مستمر';

  @override
  String get medMonday => 'الإثنين';

  @override
  String get medTuesday => 'الثلاثاء';

  @override
  String get medWednesday => 'الأربعاء';

  @override
  String get medThursday => 'الخميس';

  @override
  String get medFriday => 'الجمعة';

  @override
  String get medSaturday => 'السبت';

  @override
  String get medSunday => 'الأحد';

  @override
  String get medMedicineImage => 'صورة الدواء';

  @override
  String get medTreatmentDuration => 'مدة العلاج';

  @override
  String get medStatus => 'حالة الدواء';

  @override
  String get medActive => 'نشط';

  @override
  String get medInactive => 'غير نشط';

  @override
  String get days => 'أيام';

  @override
  String get medicineInformation => 'معلومات الدواء';

  @override
  String get ongoing => 'مستمر';

  @override
  String get startDate => 'تاريخ البدء';

  @override
  String get schedule => 'المواعيد';

  @override
  String get noScheduleAvailable => 'لا توجد مواعيد متاحة';

  @override
  String get description => 'الوصف';

  @override
  String get deleteMedicineConfirmation =>
      'هل أنت متأكد أنك تريد حذف هذا الدواء؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get scheduleTitle => 'جدول الجرعات';

  @override
  String get scheduleYesterday => 'أمس';

  @override
  String get scheduleToday => 'اليوم';

  @override
  String get scheduleAll => 'الكل';

  @override
  String get scheduleLoadError => 'تعذر تحميل جدول الجرعات.';

  @override
  String get scheduleRetry => 'إعادة المحاولة';

  @override
  String get scheduleEmpty => 'لا توجد جرعات في هذا الجدول';

  @override
  String get scheduleUpcoming => 'قادمة';

  @override
  String get scheduleDue => 'موعدها الآن';

  @override
  String get scheduleTaken => 'تم تناولها';

  @override
  String get scheduleSnoozed => 'مؤجلة';

  @override
  String get scheduleMissed => 'فات موعدها';

  @override
  String get scheduleMarkTaken => 'أخدت الدواء';

  @override
  String get scheduleSnooze => 'تأجيل 10 دقائق';

  @override
  String scheduleTakenAt(String time) {
    return 'وقت التناول: $time';
  }

  @override
  String scheduleSnoozedUntil(String time) {
    return 'مؤجلة حتى $time';
  }

  @override
  String scheduleNextReminder(String time) {
    return 'التذكير التالي: $time';
  }

  @override
  String get emergencyWarning =>
      'هذا التنبيه منفصل عن تأكيد تناول الدواء. اتصلي بخدمات الطوارئ المحلية في حالات الخطر الفوري.';

  @override
  String get sosHoldInstruction => 'اضغطي باستمرار لمدة 3 ثوانٍ';

  @override
  String get sosKeepHolding => 'استمري في الضغط...';

  @override
  String get sosResultPending => 'جارٍ معالجة الطلب';

  @override
  String get sosUnavailable => 'خدمة الطوارئ غير متاحة';

  @override
  String get connectedCaregivers => 'مقدمو الرعاية المرتبطون';

  @override
  String get caregiverPlaceholder => 'اسم مقدم الرعاية · حالة الاتصال';

  @override
  String get emergencyContactPlaceholder => 'الاسم · رقم الهاتف';

  @override
  String get sosButtonLabel => 'طوارئ SOS';

  @override
  String get sosButtonHint => 'اضغطي باستمرار لمدة 3 ثوانٍ';

  @override
  String get sosPressAndHold => 'اضغطي باستمرار لمدة 3 ثوانٍ';

  @override
  String get sosConceptualResult => 'حالة توضيحية · لم يتم إرسال بلاغ';

  @override
  String get caregiverNameStatusPlaceholder =>
      'اسم مقدم الرعاية · حالة الاتصال';

  @override
  String get sosHoldHint => 'اضغطي باستمرار لمدة 3 ثوانٍ';

  @override
  String sosSeconds(String seconds) {
    return '$seconds ثانية';
  }

  @override
  String get aiAssistantTitle => 'المساعد الذكي';

  @override
  String get aiAssistantWelcome =>
      'أهلًا! أنا المساعد التثقيفي الصحي من CureLink. أستطيع مشاركة معلومات عامة، لكن لا أستطيع التشخيص أو تغيير الأدوية.';

  @override
  String get aiAssistantInputHint => 'اكتب رسالة';

  @override
  String get aiAssistantSendTooltip => 'إرسال الرسالة';

  @override
  String get aiAssistantEmptyMessage => 'اكتب رسالة أولًا.';

  @override
  String get aiAssistantRetry => 'إعادة المحاولة';

  @override
  String get aiAssistantErrorMissingKey =>
      'أضف مفتاح Gemini إلى ملف .env المحلي.';

  @override
  String get aiAssistantErrorInvalidKey =>
      'مفتاح Gemini غير صالح أو أن هذا النموذج غير متاح للمشروع.';

  @override
  String get aiAssistantErrorRateLimit =>
      'تم بلوغ حد طلبات Gemini. حاول مرة أخرى لاحقًا.';

  @override
  String get aiAssistantErrorServer =>
      'خدمة Gemini غير متاحة مؤقتًا. حاول مرة أخرى لاحقًا.';

  @override
  String get aiAssistantErrorNetwork =>
      'تعذر الاتصال. تحقق من الإنترنت ثم أعد المحاولة.';

  @override
  String get aiAssistantErrorTimeout =>
      'استغرق الطلب وقتًا طويلًا. حاول مرة أخرى.';

  @override
  String get aiAssistantErrorInvalidResponse =>
      'تعذر قراءة رد المساعد. حاول مرة أخرى.';

  @override
  String get aiAssistantErrorRequest => 'تعذر إرسال الرسالة. حاول مرة أخرى.';

  @override
  String get aiAssistantLoading => 'بانتظار رد المساعد';
}
