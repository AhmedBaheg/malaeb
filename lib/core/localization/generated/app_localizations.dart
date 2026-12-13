import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// Brand name displayed in the top header
  ///
  /// In en, this message translates to:
  /// **'MALAEB'**
  String get appName;

  /// Pill badge above the onboarding headline
  ///
  /// In en, this message translates to:
  /// **'OUTDOOR & INDOOR PITCHES'**
  String get onboardBadge;

  /// Main hero headline on the onboarding screen
  ///
  /// In en, this message translates to:
  /// **'FIND YOUR PITCH.\nKICK OFF TONIGHT.'**
  String get onboardHeadline;

  /// Supporting description below the onboarding headline
  ///
  /// In en, this message translates to:
  /// **'Compare live pitch availability, grab night offers, and pay cash right at the venue.'**
  String get onboardSubtitle;

  /// Primary action button label on the onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardGetStarted;

  /// Secondary action button label on the onboarding screen
  ///
  /// In en, this message translates to:
  /// **'I Already Have an Account'**
  String get onboardAlreadyHaveAccount;

  /// No description provided for @authWelcomeBackTitle.
  ///
  /// In en, this message translates to:
  /// **'WELCOME BACK'**
  String get authWelcomeBackTitle;

  /// No description provided for @authWelcomeBackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your phone number to book pitches and manage your matches.'**
  String get authWelcomeBackSubtitle;

  /// No description provided for @authCreateAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'CREATE YOUR ACCOUNT'**
  String get authCreateAccountTitle;

  /// No description provided for @authCreateAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your name, phone number, and password to start booking.'**
  String get authCreateAccountSubtitle;

  /// No description provided for @authFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get authFullNameLabel;

  /// No description provided for @authFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Omar El-Sayed'**
  String get authFullNameHint;

  /// No description provided for @authPhoneNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get authPhoneNumberLabel;

  /// No description provided for @authPhoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'010 9482 3105'**
  String get authPhoneNumberHint;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// No description provided for @authPasswordSignInHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get authPasswordSignInHint;

  /// No description provided for @authPasswordMinLengthHint.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get authPasswordMinLengthHint;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authSignInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get authSignInButton;

  /// No description provided for @authCreateAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get authCreateAccountButton;

  /// No description provided for @authNewToMalaeb.
  ///
  /// In en, this message translates to:
  /// **'New to Malaeb?'**
  String get authNewToMalaeb;

  /// No description provided for @authAlreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get authAlreadyHaveAccount;

  /// No description provided for @authFullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name.'**
  String get authFullNameRequired;

  /// No description provided for @authPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number.'**
  String get authPhoneRequired;

  /// No description provided for @authPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number.'**
  String get authPhoneInvalid;

  /// No description provided for @authPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get authPasswordRequired;

  /// No description provided for @authPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get authPasswordTooShort;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number or password.'**
  String get authInvalidCredentials;

  /// No description provided for @authPhoneAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This phone number is already registered.'**
  String get authPhoneAlreadyRegistered;

  /// No description provided for @homeHotOffersTitle.
  ///
  /// In en, this message translates to:
  /// **'HOT OFFERS'**
  String get homeHotOffersTitle;

  /// No description provided for @homeDefaultCity.
  ///
  /// In en, this message translates to:
  /// **'Maadi, Cairo'**
  String get homeDefaultCity;

  /// No description provided for @homeDealsToday.
  ///
  /// In en, this message translates to:
  /// **'{count} Deals Today'**
  String homeDealsToday(int count);

  /// No description provided for @homeBookDeal.
  ///
  /// In en, this message translates to:
  /// **'Book Deal'**
  String get homeBookDeal;

  /// No description provided for @homeBrowsePitchesTitle.
  ///
  /// In en, this message translates to:
  /// **'BROWSE PITCHES'**
  String get homeBrowsePitchesTitle;

  /// No description provided for @homeNoPitchesFound.
  ///
  /// In en, this message translates to:
  /// **'No pitches available in this category.'**
  String get homeNoPitchesFound;

  /// No description provided for @homePitchesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Pitches'**
  String homePitchesCount(int count);

  /// No description provided for @homeOutdoorPitches.
  ///
  /// In en, this message translates to:
  /// **'Outdoor Pitches'**
  String get homeOutdoorPitches;

  /// No description provided for @homeIndoorPitches.
  ///
  /// In en, this message translates to:
  /// **'Indoor Pitches'**
  String get homeIndoorPitches;

  /// No description provided for @homeOutdoorTag.
  ///
  /// In en, this message translates to:
  /// **'Outdoor'**
  String get homeOutdoorTag;

  /// No description provided for @homeIndoorTag.
  ///
  /// In en, this message translates to:
  /// **'Indoor'**
  String get homeIndoorTag;

  /// No description provided for @homePricePerHour.
  ///
  /// In en, this message translates to:
  /// **'{price} EGP/hr'**
  String homePricePerHour(int price);

  /// No description provided for @homeNavHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeNavHome;

  /// No description provided for @homeNavChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get homeNavChat;

  /// No description provided for @homeNavProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get homeNavProfile;

  /// No description provided for @pitchDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'PITCH DETAILS'**
  String get pitchDetailsTitle;

  /// No description provided for @pitchDetailsNoSchedules.
  ///
  /// In en, this message translates to:
  /// **'No available dates for this pitch.'**
  String get pitchDetailsNoSchedules;

  /// No description provided for @pitchDetailsNoSlots.
  ///
  /// In en, this message translates to:
  /// **'No time slots available for this date.'**
  String get pitchDetailsNoSlots;

  /// No description provided for @pitchDetailsMissingPitch.
  ///
  /// In en, this message translates to:
  /// **'Pitch information is missing.'**
  String get pitchDetailsMissingPitch;

  /// No description provided for @pitchDetailsSelectDayDate.
  ///
  /// In en, this message translates to:
  /// **'SELECT DAY & DATE'**
  String get pitchDetailsSelectDayDate;

  /// No description provided for @pitchDetailsAvailableTimes.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE TIMES'**
  String get pitchDetailsAvailableTimes;

  /// No description provided for @pitchDetailsFreeSlotsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Free Slots'**
  String pitchDetailsFreeSlotsCount(int count);

  /// No description provided for @pitchDetailsSlotBooked.
  ///
  /// In en, this message translates to:
  /// **'{time} (Booked)'**
  String pitchDetailsSlotBooked(String time);

  /// No description provided for @pitchDetailsSlotFree.
  ///
  /// In en, this message translates to:
  /// **'{time} (Free)'**
  String pitchDetailsSlotFree(String time);

  /// No description provided for @pitchDetailsPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment: Cash at Venue'**
  String get pitchDetailsPaymentTitle;

  /// No description provided for @pitchDetailsPaymentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pay {price} EGP in cash upon arrival'**
  String pitchDetailsPaymentSubtitle(int price);

  /// No description provided for @pitchDetailsSummaryTotal.
  ///
  /// In en, this message translates to:
  /// **'{price} EGP • {method}'**
  String pitchDetailsSummaryTotal(int price, String method);

  /// No description provided for @pitchDetailsBookPitch.
  ///
  /// In en, this message translates to:
  /// **'Book Pitch'**
  String get pitchDetailsBookPitch;

  /// No description provided for @bookingConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'BOOKING CONFIRMED'**
  String get bookingConfirmedTitle;

  /// No description provided for @bookingConfirmedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your booking is confirmed. This pitch is now reserved for your selected time.'**
  String get bookingConfirmedSubtitle;

  /// No description provided for @bookingSummaryLabel.
  ///
  /// In en, this message translates to:
  /// **'BOOKING SUMMARY'**
  String get bookingSummaryLabel;

  /// No description provided for @bookingIdLabel.
  ///
  /// In en, this message translates to:
  /// **'BOOKING ID'**
  String get bookingIdLabel;

  /// No description provided for @bookingAmountDueLabel.
  ///
  /// In en, this message translates to:
  /// **'AMOUNT DUE'**
  String get bookingAmountDueLabel;

  /// No description provided for @bookingPaymentLabel.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT'**
  String get bookingPaymentLabel;

  /// No description provided for @bookingCashAtVenue.
  ///
  /// In en, this message translates to:
  /// **'Cash at venue'**
  String get bookingCashAtVenue;

  /// No description provided for @bookingConfirmedAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} EGP'**
  String bookingConfirmedAmount(int amount);

  /// No description provided for @bookingBackToHome.
  ///
  /// In en, this message translates to:
  /// **'BACK TO HOME'**
  String get bookingBackToHome;

  /// No description provided for @bookingSavedFootnote.
  ///
  /// In en, this message translates to:
  /// **'Your booking is saved in My Bookings.'**
  String get bookingSavedFootnote;

  /// No description provided for @chatActiveNow.
  ///
  /// In en, this message translates to:
  /// **'Active now'**
  String get chatActiveNow;

  /// No description provided for @chatMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Message {name}...'**
  String chatMessageHint(String name);

  /// No description provided for @chatCallCoachInfo.
  ///
  /// In en, this message translates to:
  /// **'Calling {coach} at {phone}'**
  String chatCallCoachInfo(String coach, String phone);

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'PLAYER PROFILE'**
  String get profileTitle;

  /// No description provided for @profileMatchesLabel.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get profileMatchesLabel;

  /// No description provided for @profileUpcomingLabel.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get profileUpcomingLabel;

  /// No description provided for @profilePaymentLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get profilePaymentLabel;

  /// No description provided for @profileUpcomingBookingTitle.
  ///
  /// In en, this message translates to:
  /// **'UPCOMING BOOKING'**
  String get profileUpcomingBookingTitle;

  /// No description provided for @profileDueAtGate.
  ///
  /// In en, this message translates to:
  /// **'{price} EGP due at gate'**
  String profileDueAtGate(int price);

  /// No description provided for @profileMessageVenue.
  ///
  /// In en, this message translates to:
  /// **'Message Venue'**
  String get profileMessageVenue;

  /// No description provided for @profileSavedPitches.
  ///
  /// In en, this message translates to:
  /// **'Saved Pitches'**
  String get profileSavedPitches;

  /// No description provided for @profileSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get profileSignOut;

  /// No description provided for @profileEditComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Profile editing will be available soon.'**
  String get profileEditComingSoon;

  /// No description provided for @profileSavedPitchesInfo.
  ///
  /// In en, this message translates to:
  /// **'You have no saved pitches yet.'**
  String get profileSavedPitchesInfo;

  /// No description provided for @profileSignedOutInfo.
  ///
  /// In en, this message translates to:
  /// **'Signed out successfully.'**
  String get profileSignedOutInfo;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'BOOK FOOTBALL PITCHES'**
  String get splashTagline;

  /// Fallback message when navigating to a feature route not yet built
  ///
  /// In en, this message translates to:
  /// **'This screen will be available soon.'**
  String get routeNotImplemented;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
