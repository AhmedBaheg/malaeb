// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'ملاعب';

  @override
  String get onboardBadge => 'ملاعب خارجية وداخلية';

  @override
  String get onboardHeadline => 'اعثر على ملعبك.\nابدأ اللعب الليلة.';

  @override
  String get onboardSubtitle =>
      'قارن توفر الملاعب لحظيًا، واحصل على عروض المساء، وادفع نقدًا في الملعب.';

  @override
  String get onboardGetStarted => 'ابدأ الآن';

  @override
  String get onboardAlreadyHaveAccount => 'لدي حساب بالفعل';

  @override
  String get authWelcomeBackTitle => 'مرحبًا بعودتك';

  @override
  String get authWelcomeBackSubtitle =>
      'سجّل الدخول برقم هاتفك لحجز الملاعب وإدارة مبارياتك.';

  @override
  String get authCreateAccountTitle => 'أنشئ حسابك';

  @override
  String get authCreateAccountSubtitle =>
      'أدخل اسمك ورقم هاتفك وكلمة المرور لبدء الحجز.';

  @override
  String get authFullNameLabel => 'الاسم الكامل';

  @override
  String get authFullNameHint => 'عمر السيد';

  @override
  String get authPhoneNumberLabel => 'رقم الهاتف';

  @override
  String get authPhoneNumberHint => '010 9482 3105';

  @override
  String get authPasswordLabel => 'كلمة المرور';

  @override
  String get authPasswordSignInHint => 'أدخل كلمة المرور';

  @override
  String get authPasswordMinLengthHint => '6 أحرف على الأقل';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get authSignInButton => 'تسجيل الدخول';

  @override
  String get authCreateAccountButton => 'إنشاء حساب';

  @override
  String get authNewToMalaeb => 'جديد في ملاعب؟';

  @override
  String get authAlreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get authFullNameRequired => 'يرجى إدخال الاسم الكامل.';

  @override
  String get authPhoneRequired => 'يرجى إدخال رقم الهاتف.';

  @override
  String get authPhoneInvalid => 'يرجى إدخال رقم هاتف صحيح.';

  @override
  String get authPasswordRequired => 'يرجى إدخال كلمة المرور.';

  @override
  String get authPasswordTooShort =>
      'يجب أن تكون كلمة المرور 6 أحرف على الأقل.';

  @override
  String get authInvalidCredentials => 'رقم الهاتف أو كلمة المرور غير صحيحة.';

  @override
  String get authPhoneAlreadyRegistered => 'رقم الهاتف مسجّل بالفعل.';

  @override
  String get homeHotOffersTitle => 'أحدث العروض';

  @override
  String get homeDefaultCity => 'المعادي، القاهرة';

  @override
  String homeDealsToday(int count) {
    return '$count عروض اليوم';
  }

  @override
  String get homeBookDeal => 'احجز العرض';

  @override
  String get homeBrowsePitchesTitle => 'تصفح الملاعب';

  @override
  String get homeNoPitchesFound => 'لا توجد ملاعب متاحة في هذا التصنيف.';

  @override
  String homePitchesCount(int count) {
    return '$count ملاعب';
  }

  @override
  String get homeOutdoorPitches => 'ملاعب خارجية';

  @override
  String get homeIndoorPitches => 'ملاعب داخلية';

  @override
  String get homeOutdoorTag => 'خارجي';

  @override
  String get homeIndoorTag => 'داخلي';

  @override
  String homePricePerHour(int price) {
    return '$price ج.م/ساعة';
  }

  @override
  String get homeNavHome => 'الرئيسية';

  @override
  String get homeNavChat => 'المحادثات';

  @override
  String get homeNavProfile => 'حسابي';

  @override
  String get pitchDetailsTitle => 'تفاصيل الملعب';

  @override
  String get pitchDetailsNoSchedules => 'لا توجد مواعيد متاحة لهذا الملعب.';

  @override
  String get pitchDetailsNoSlots => 'لا توجد فترات متاحة لهذا اليوم.';

  @override
  String get pitchDetailsMissingPitch => 'بيانات الملعب غير متوفرة.';

  @override
  String get pitchDetailsSelectDayDate => 'اختر اليوم والتاريخ';

  @override
  String get pitchDetailsAvailableTimes => 'الأوقات المتاحة';

  @override
  String pitchDetailsFreeSlotsCount(int count) {
    return '$count فترات متاحة';
  }

  @override
  String pitchDetailsSlotBooked(String time) {
    return '$time (محجوز)';
  }

  @override
  String pitchDetailsSlotFree(String time) {
    return '$time (متاح)';
  }

  @override
  String get pitchDetailsPaymentTitle => 'الدفع: نقدًا في الملعب';

  @override
  String pitchDetailsPaymentSubtitle(int price) {
    return 'ادفع $price ج.م نقدًا عند الوصول';
  }

  @override
  String pitchDetailsSummaryTotal(int price, String method) {
    return '$price ج.م • $method';
  }

  @override
  String get pitchDetailsBookPitch => 'احجز الملعب';

  @override
  String get bookingConfirmedTitle => 'تم تأكيد الحجز';

  @override
  String get bookingConfirmedSubtitle =>
      'تم تأكيد حجزك. هذا الملعب محجوز الآن في الوقت الذي اخترته.';

  @override
  String get bookingSummaryLabel => 'ملخص الحجز';

  @override
  String get bookingIdLabel => 'رقم الحجز';

  @override
  String get bookingAmountDueLabel => 'المبلغ المستحق';

  @override
  String get bookingPaymentLabel => 'الدفع';

  @override
  String get bookingCashAtVenue => 'نقدًا في الملعب';

  @override
  String bookingConfirmedAmount(int amount) {
    return '$amount ج.م';
  }

  @override
  String get bookingBackToHome => 'العودة للرئيسية';

  @override
  String get bookingSavedFootnote => 'تم حفظ حجزك في حجوزاتي.';

  @override
  String get chatActiveNow => 'نشط الآن';

  @override
  String chatMessageHint(String name) {
    return 'راسل $name...';
  }

  @override
  String chatCallCoachInfo(String coach, String phone) {
    return 'الاتصال بـ $coach على $phone';
  }

  @override
  String get profileTitle => 'ملف اللاعب';

  @override
  String get profileMatchesLabel => 'المباريات';

  @override
  String get profileUpcomingLabel => 'القادمة';

  @override
  String get profilePaymentLabel => 'الدفع';

  @override
  String get profileUpcomingBookingTitle => 'الحجز القادم';

  @override
  String profileDueAtGate(int price) {
    return '$price ج.م تُدفع عند البوابة';
  }

  @override
  String get profileMessageVenue => 'مراسلة الملعب';

  @override
  String get profileSavedPitches => 'الملاعب المحفوظة';

  @override
  String get profileSignOut => 'تسجيل الخروج';

  @override
  String get profileEditComingSoon => 'تعديل الملف الشخصي سيتوفر قريبًا.';

  @override
  String get profileSavedPitchesInfo => 'لا توجد ملاعب محفوظة بعد.';

  @override
  String get profileSignedOutInfo => 'تم تسجيل الخروج بنجاح.';

  @override
  String get splashTagline => 'احجز ملاعب كرة القدم';

  @override
  String get routeNotImplemented => 'ستتوفر هذه الشاشة قريبًا.';
}
