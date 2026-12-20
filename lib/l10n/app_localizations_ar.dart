// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'بوكنست';

  @override
  String get splashInstitutionLabel => 'المكتبة الجامعية';

  @override
  String get splashSubtitle => 'بوابة المكتبة الجامعية والإعارة';

  @override
  String get splashLoadingLabel => 'جارٍ تجهيز فهرس المكتبة...';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get onboardingTitle1 => 'اكتشف آلاف الكتب الأكاديمية';

  @override
  String get onboardingDesc1 =>
      'تصفح المقررات والمراجع البحثية والمجموعات المختارة في جميع أقسام الجامعة.';

  @override
  String get onboardingTitle2 => 'استعر الكتب بلمسات بسيطة';

  @override
  String get onboardingDesc2 =>
      'تحقق من توفر النسخ لحظياً ورسوم الإعارة الشفافة واحجز نسختك فوراً.';

  @override
  String get onboardingTitle3 => 'تابع مواعيد الإعارة والإرجاع';

  @override
  String get onboardingDesc3 =>
      'احصل على تنبيهات الاستحقاق وإيصالات الدفع وأعد الكتب في موعدها بسهولة.';

  @override
  String get loginTitle => 'مرحباً بعودتك';

  @override
  String get loginSubtitle => 'سجل الدخول برقم هاتفك الجامعي لإدارة استعاراتك.';

  @override
  String get phoneNumberLabel => 'رقم الهاتف';

  @override
  String get phoneNumberHint => '50 000 0000';

  @override
  String get countryCodeLabel => 'رمز الدولة';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get togglePasswordVisibility => 'إظهار أو إخفاء كلمة المرور';

  @override
  String get rememberMe => 'تذكرني';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get forgotPasswordUnavailable =>
      'استعادة كلمة المرور تتطلب اتصالاً بالخادم. يرجى مراجعة مكتب المكتبة.';

  @override
  String get signInButton => 'تسجيل الدخول إلى بوكنست';

  @override
  String get newToBookNest => 'جديد في بوكنست؟';

  @override
  String get createAccountLink => 'إنشاء حساب';

  @override
  String get registerTitle => 'إنشاء حساب جديد';

  @override
  String get registerSubtitle => 'انضم إلى بوابة مكتبتك الجامعية';

  @override
  String get fullNameLabel => 'الاسم الكامل';

  @override
  String get fullNameHint => 'طارق المنصور';

  @override
  String get emailOptionalLabel => 'البريد الإلكتروني (اختياري)';

  @override
  String get emailHint => 'name@university.edu';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get passwordMinHint => '8 أحرف على الأقل';

  @override
  String get agreeTerms =>
      'أوافق على شروط الإعارة وسياسة الخصوصية الخاصة بمكتبة بوكنست.';

  @override
  String get createAccountButton => 'إنشاء الحساب';

  @override
  String get validationNameRequired => 'يرجى إدخال الاسم الكامل.';

  @override
  String get validationPhoneInvalid =>
      'يرجى إدخال رقم هاتف صحيح مكون من 9 أرقام.';

  @override
  String get validationEmailInvalid => 'يرجى إدخال بريد إلكتروني صحيح.';

  @override
  String get validationPasswordMin =>
      'يجب أن تكون كلمة المرور 8 أحرف على الأقل.';

  @override
  String get validationPasswordsMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get validationTermsRequired =>
      'يرجى الموافقة على شروط الإعارة للمتابعة.';

  @override
  String get authInvalidCredentials => 'رقم الهاتف أو كلمة المرور غير صحيحة.';

  @override
  String get authPhoneAlreadyRegistered => 'رقم الهاتف مسجل بالفعل.';

  @override
  String get authGenericError => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get demoAuthBanner =>
      'وضع تجريبي: استخدم أي رقم هاتف من 9 أرقام وكلمة مرور من 8 أحرف أو أكثر.';

  @override
  String get goodMorning => 'صباح الخير،';

  @override
  String get notificationsTooltip => 'الإشعارات';

  @override
  String get searchPlaceholder => 'ابحث بالعنوان أو المؤلف أو ISBN...';

  @override
  String get activeBorrowingsLabel => 'الاستعارات النشطة';

  @override
  String booksBorrowedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كتب مستعارة',
      two: 'كتابان مستعاران',
      one: 'كتاب واحد مستعار',
      zero: 'لا توجد استعارات',
    );
    return '$_temp0';
  }

  @override
  String nextDueLabel(String date) {
    return 'الاستحقاق القادم: $date';
  }

  @override
  String get noActiveDueDate => 'تصفح الفهرس لاستعارة أول كتاب لك.';

  @override
  String get trackButton => 'متابعة';

  @override
  String get categoriesTitle => 'التصنيفات';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get categoryAll => 'جميع الكتب';

  @override
  String get categoryCs => 'حاسب';

  @override
  String get categoryCsFull => 'علوم الحاسب';

  @override
  String get categoryLiterature => 'أدب';

  @override
  String get categoryScience => 'علوم';

  @override
  String get categoryBusiness => 'أعمال';

  @override
  String get featuredBooksTitle => 'كتب مميزة';

  @override
  String get popularNowTitle => 'الأكثر طلباً';

  @override
  String get exploreLink => 'تصفح';

  @override
  String get newArrivalBadge => 'وصل حديثاً';

  @override
  String get recommendedBadge => 'موصى به';

  @override
  String get waitlistLabel => 'قائمة الانتظار';

  @override
  String get availableBadge => 'متاح';

  @override
  String get unavailableBadge => 'غير متاح';

  @override
  String copiesLeftLabel(int count) {
    return 'متبقي $count نسخ';
  }

  @override
  String get oneLeftLabel => 'نسخة واحدة';

  @override
  String reviewsCount(int count) {
    return '$count تقييم';
  }

  @override
  String featuredTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كتب',
      two: 'كتابان',
      one: 'كتاب واحد',
    );
    return '$_temp0';
  }

  @override
  String get sortHighestRated => 'الأعلى تقييماً';

  @override
  String get sortAvailableOnly => 'المتاح فقط';

  @override
  String get sortLowestFee => 'الأقل رسوماً';

  @override
  String get toggleViewTooltip => 'تبديل العرض بين الشبكة والقائمة';

  @override
  String get favoriteTooltip => 'إضافة أو إزالة من المفضلة';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navExplore => 'تصفح';

  @override
  String get navBorrowings => 'استعاراتي';

  @override
  String get navProfile => 'حسابي';

  @override
  String get emptyBooksTitle => 'لا توجد كتب';

  @override
  String get emptyBooksSubtitle => 'جرّب مسح البحث أو تغيير خيارات التصفية.';

  @override
  String get clearFilters => 'مسح التصفية';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get bookDetailsTitle => 'تفاصيل الكتاب';

  @override
  String get isbnLabel => 'ISBN';

  @override
  String get borrowingFeeLabel => 'رسوم الإعارة';

  @override
  String get borrowingDurationLabel => 'مدة الإعارة';

  @override
  String durationDays(int days) {
    return '$days يوم';
  }

  @override
  String get borrowNowButton => 'طلب استعارة';

  @override
  String get reserveWaitlistButton => 'الانضمام لقائمة الانتظار';

  @override
  String get borrowConfirmedMessage => 'تم إرسال طلب الاستعارة (وضع تجريبي).';

  @override
  String get waitlistConfirmedMessage =>
      'تمت الإضافة إلى قائمة الانتظار (وضع تجريبي).';

  @override
  String get borrowingsTitle => 'استعاراتي';

  @override
  String get borrowingsEmptyTitle => 'لا توجد استعارات نشطة حالياً';

  @override
  String get borrowingsEmptySubtitle =>
      'ستظهر الكتب المستعارة ومواعيد الاستحقاق هنا.';

  @override
  String get statusActive => 'نشط';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String dueDateLabel(String date) {
    return 'الاستحقاق: $date';
  }

  @override
  String get returnBookButton => 'إرجاع الكتاب';

  @override
  String get returnConfirmedMessage => 'تم تسجيل إرجاع الكتاب (وضع تجريبي).';

  @override
  String get profileTitle => 'الحساب والإعدادات';

  @override
  String get languageSetting => 'اللغة';

  @override
  String get englishLabel => 'English';

  @override
  String get arabicLabel => 'العربية';

  @override
  String get themeSetting => 'المظهر';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'النظام';

  @override
  String get signOutButton => 'تسجيل الخروج';

  @override
  String get backTooltip => 'رجوع';

  @override
  String get mockDataNotice =>
      'يتم عرض بيانات محلية تجريبية لحين ربط واجهة البرمجة.';

  @override
  String get notificationsEmpty => 'لا توجد تنبيهات جديدة من المكتبة.';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get markAllRead => 'تحديد الكل كمقروء';
}
