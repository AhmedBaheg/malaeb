// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'MALAEB';

  @override
  String get onboardBadge => 'OUTDOOR & INDOOR PITCHES';

  @override
  String get onboardHeadline => 'FIND YOUR PITCH.\nKICK OFF TONIGHT.';

  @override
  String get onboardSubtitle =>
      'Compare live pitch availability, grab night offers, and pay cash right at the venue.';

  @override
  String get onboardGetStarted => 'Get Started';

  @override
  String get onboardAlreadyHaveAccount => 'I Already Have an Account';

  @override
  String get authWelcomeBackTitle => 'WELCOME BACK';

  @override
  String get authWelcomeBackSubtitle =>
      'Sign in with your phone number to book pitches and manage your matches.';

  @override
  String get authCreateAccountTitle => 'CREATE YOUR ACCOUNT';

  @override
  String get authCreateAccountSubtitle =>
      'Enter your name, phone number, and password to start booking.';

  @override
  String get authFullNameLabel => 'Full Name';

  @override
  String get authFullNameHint => 'Omar El-Sayed';

  @override
  String get authPhoneNumberLabel => 'Phone Number';

  @override
  String get authPhoneNumberHint => '010 9482 3105';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authPasswordSignInHint => 'Enter your password';

  @override
  String get authPasswordMinLengthHint => 'At least 6 characters';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authSignInButton => 'Sign In';

  @override
  String get authCreateAccountButton => 'Create Account';

  @override
  String get authNewToMalaeb => 'New to Malaeb?';

  @override
  String get authAlreadyHaveAccount => 'Already have an account?';

  @override
  String get authFullNameRequired => 'Please enter your full name.';

  @override
  String get authPhoneRequired => 'Please enter your phone number.';

  @override
  String get authPhoneInvalid => 'Please enter a valid phone number.';

  @override
  String get authPasswordRequired => 'Please enter your password.';

  @override
  String get authPasswordTooShort => 'Password must be at least 6 characters.';

  @override
  String get authInvalidCredentials => 'Invalid phone number or password.';

  @override
  String get authPhoneAlreadyRegistered =>
      'This phone number is already registered.';

  @override
  String get homeHotOffersTitle => 'HOT OFFERS';

  @override
  String get homeDefaultCity => 'Maadi, Cairo';

  @override
  String homeDealsToday(int count) {
    return '$count Deals Today';
  }

  @override
  String get homeBookDeal => 'Book Deal';

  @override
  String get homeBrowsePitchesTitle => 'BROWSE PITCHES';

  @override
  String get homeNoPitchesFound => 'No pitches available in this category.';

  @override
  String homePitchesCount(int count) {
    return '$count Pitches';
  }

  @override
  String get homeOutdoorPitches => 'Outdoor Pitches';

  @override
  String get homeIndoorPitches => 'Indoor Pitches';

  @override
  String get homeOutdoorTag => 'Outdoor';

  @override
  String get homeIndoorTag => 'Indoor';

  @override
  String homePricePerHour(int price) {
    return '$price EGP/hr';
  }

  @override
  String get homeNavHome => 'Home';

  @override
  String get homeNavChat => 'Chat';

  @override
  String get homeNavProfile => 'Profile';

  @override
  String get pitchDetailsTitle => 'PITCH DETAILS';

  @override
  String get pitchDetailsNoSchedules => 'No available dates for this pitch.';

  @override
  String get pitchDetailsNoSlots => 'No time slots available for this date.';

  @override
  String get pitchDetailsMissingPitch => 'Pitch information is missing.';

  @override
  String get pitchDetailsSelectDayDate => 'SELECT DAY & DATE';

  @override
  String get pitchDetailsAvailableTimes => 'AVAILABLE TIMES';

  @override
  String pitchDetailsFreeSlotsCount(int count) {
    return '$count Free Slots';
  }

  @override
  String pitchDetailsSlotBooked(String time) {
    return '$time (Booked)';
  }

  @override
  String pitchDetailsSlotFree(String time) {
    return '$time (Free)';
  }

  @override
  String get pitchDetailsPaymentTitle => 'Payment: Cash at Venue';

  @override
  String pitchDetailsPaymentSubtitle(int price) {
    return 'Pay $price EGP in cash upon arrival';
  }

  @override
  String pitchDetailsSummaryTotal(int price, String method) {
    return '$price EGP • $method';
  }

  @override
  String get pitchDetailsBookPitch => 'Book Pitch';

  @override
  String get bookingConfirmedTitle => 'BOOKING CONFIRMED';

  @override
  String get bookingConfirmedSubtitle =>
      'Your booking is confirmed. This pitch is now reserved for your selected time.';

  @override
  String get bookingSummaryLabel => 'BOOKING SUMMARY';

  @override
  String get bookingIdLabel => 'BOOKING ID';

  @override
  String get bookingAmountDueLabel => 'AMOUNT DUE';

  @override
  String get bookingPaymentLabel => 'PAYMENT';

  @override
  String get bookingCashAtVenue => 'Cash at venue';

  @override
  String bookingConfirmedAmount(int amount) {
    return '$amount EGP';
  }

  @override
  String get bookingBackToHome => 'BACK TO HOME';

  @override
  String get bookingSavedFootnote => 'Your booking is saved in My Bookings.';

  @override
  String get chatActiveNow => 'Active now';

  @override
  String chatMessageHint(String name) {
    return 'Message $name...';
  }

  @override
  String chatCallCoachInfo(String coach, String phone) {
    return 'Calling $coach at $phone';
  }

  @override
  String get profileTitle => 'PLAYER PROFILE';

  @override
  String get profileMatchesLabel => 'Matches';

  @override
  String get profileUpcomingLabel => 'Upcoming';

  @override
  String get profilePaymentLabel => 'Payment';

  @override
  String get profileUpcomingBookingTitle => 'UPCOMING BOOKING';

  @override
  String profileDueAtGate(int price) {
    return '$price EGP due at gate';
  }

  @override
  String get profileMessageVenue => 'Message Venue';

  @override
  String get profileSavedPitches => 'Saved Pitches';

  @override
  String get profileSignOut => 'Sign Out';

  @override
  String get profileEditComingSoon => 'Profile editing will be available soon.';

  @override
  String get profileSavedPitchesInfo => 'You have no saved pitches yet.';

  @override
  String get profileSignedOutInfo => 'Signed out successfully.';

  @override
  String get splashTagline => 'BOOK FOOTBALL PITCHES';

  @override
  String get routeNotImplemented => 'This screen will be available soon.';
}
