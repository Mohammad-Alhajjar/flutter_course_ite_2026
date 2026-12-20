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
/// import 'l10n/app_localizations.dart';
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

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'BookNest'**
  String get appName;

  /// No description provided for @splashInstitutionLabel.
  ///
  /// In en, this message translates to:
  /// **'UNIVERSITY LIBRARY'**
  String get splashInstitutionLabel;

  /// No description provided for @splashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Academic Library & Borrowing Portal'**
  String get splashSubtitle;

  /// No description provided for @splashLoadingLabel.
  ///
  /// In en, this message translates to:
  /// **'Preparing your library catalog...'**
  String get splashLoadingLabel;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Discover thousands of academic books'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Browse textbooks, research references, and curated collections across every university department.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Borrow books in just a few taps'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Check real-time shelf availability, transparent borrowing fees, and reserve your copy instantly.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Track borrowing and return dates'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Get timely due-date reminders, view payment receipts, and return books without late surprises.'**
  String get onboardingDesc3;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your university member phone number to manage your borrowings.'**
  String get loginSubtitle;

  /// No description provided for @phoneNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumberLabel;

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'50 000 0000'**
  String get phoneNumberHint;

  /// No description provided for @countryCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Country code'**
  String get countryCodeLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get passwordHint;

  /// No description provided for @togglePasswordVisibility.
  ///
  /// In en, this message translates to:
  /// **'Toggle password visibility'**
  String get togglePasswordVisibility;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Password recovery requires backend support. Please contact the library desk.'**
  String get forgotPasswordUnavailable;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign In to BookNest'**
  String get signInButton;

  /// No description provided for @newToBookNest.
  ///
  /// In en, this message translates to:
  /// **'New to BookNest?'**
  String get newToBookNest;

  /// No description provided for @createAccountLink.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountLink;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join your university library portal'**
  String get registerSubtitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Tariq Al-Mansoor'**
  String get fullNameHint;

  /// No description provided for @emailOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address (optional)'**
  String get emailOptionalLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'name@university.edu'**
  String get emailHint;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter password'**
  String get confirmPasswordHint;

  /// No description provided for @passwordMinHint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get passwordMinHint;

  /// No description provided for @agreeTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the BookNest Library Borrowing Terms & Privacy Policy.'**
  String get agreeTerms;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccountButton;

  /// No description provided for @validationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name.'**
  String get validationNameRequired;

  /// No description provided for @validationPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 9-digit phone number.'**
  String get validationPhoneInvalid;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get validationEmailInvalid;

  /// No description provided for @validationPasswordMin.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters.'**
  String get validationPasswordMin;

  /// No description provided for @validationPasswordsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get validationPasswordsMismatch;

  /// No description provided for @validationTermsRequired.
  ///
  /// In en, this message translates to:
  /// **'Please accept the borrowing terms to continue.'**
  String get validationTermsRequired;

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

  /// No description provided for @authGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authGenericError;

  /// No description provided for @demoAuthBanner.
  ///
  /// In en, this message translates to:
  /// **'Mock mode: use any 9-digit phone and 8+ character password to sign in.'**
  String get demoAuthBanner;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning,'**
  String get goodMorning;

  /// No description provided for @notificationsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTooltip;

  /// No description provided for @searchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search title, author, or ISBN...'**
  String get searchPlaceholder;

  /// No description provided for @activeBorrowingsLabel.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE BORROWINGS'**
  String get activeBorrowingsLabel;

  /// No description provided for @booksBorrowedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No Books Borrowed} =1{1 Book Borrowed} other{{count} Books Borrowed}}'**
  String booksBorrowedCount(int count);

  /// No description provided for @nextDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Next due: {date}'**
  String nextDueLabel(String date);

  /// No description provided for @noActiveDueDate.
  ///
  /// In en, this message translates to:
  /// **'Browse the catalog to borrow your first book.'**
  String get noActiveDueDate;

  /// No description provided for @trackButton.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get trackButton;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesTitle;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All Books'**
  String get categoryAll;

  /// No description provided for @categoryCs.
  ///
  /// In en, this message translates to:
  /// **'CS'**
  String get categoryCs;

  /// No description provided for @categoryCsFull.
  ///
  /// In en, this message translates to:
  /// **'Computer Science'**
  String get categoryCsFull;

  /// No description provided for @categoryLiterature.
  ///
  /// In en, this message translates to:
  /// **'Literature'**
  String get categoryLiterature;

  /// No description provided for @categoryScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get categoryScience;

  /// No description provided for @categoryBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get categoryBusiness;

  /// No description provided for @featuredBooksTitle.
  ///
  /// In en, this message translates to:
  /// **'Featured Books'**
  String get featuredBooksTitle;

  /// No description provided for @popularNowTitle.
  ///
  /// In en, this message translates to:
  /// **'Popular Now'**
  String get popularNowTitle;

  /// No description provided for @exploreLink.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get exploreLink;

  /// No description provided for @newArrivalBadge.
  ///
  /// In en, this message translates to:
  /// **'New Arrival'**
  String get newArrivalBadge;

  /// No description provided for @recommendedBadge.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommendedBadge;

  /// No description provided for @waitlistLabel.
  ///
  /// In en, this message translates to:
  /// **'Waitlist'**
  String get waitlistLabel;

  /// No description provided for @availableBadge.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get availableBadge;

  /// No description provided for @unavailableBadge.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailableBadge;

  /// No description provided for @copiesLeftLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} copies left'**
  String copiesLeftLabel(int count);

  /// No description provided for @oneLeftLabel.
  ///
  /// In en, this message translates to:
  /// **'1 left'**
  String get oneLeftLabel;

  /// No description provided for @reviewsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} reviews'**
  String reviewsCount(int count);

  /// No description provided for @featuredTitlesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 title} other{{count} titles}}'**
  String featuredTitlesCount(int count);

  /// No description provided for @sortHighestRated.
  ///
  /// In en, this message translates to:
  /// **'Highest Rated'**
  String get sortHighestRated;

  /// No description provided for @sortAvailableOnly.
  ///
  /// In en, this message translates to:
  /// **'Available Only'**
  String get sortAvailableOnly;

  /// No description provided for @sortLowestFee.
  ///
  /// In en, this message translates to:
  /// **'Lowest Fee'**
  String get sortLowestFee;

  /// No description provided for @toggleViewTooltip.
  ///
  /// In en, this message translates to:
  /// **'Toggle grid or list view'**
  String get toggleViewTooltip;

  /// No description provided for @favoriteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Toggle favorite'**
  String get favoriteTooltip;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// No description provided for @navBorrowings.
  ///
  /// In en, this message translates to:
  /// **'Borrowings'**
  String get navBorrowings;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @emptyBooksTitle.
  ///
  /// In en, this message translates to:
  /// **'No books found'**
  String get emptyBooksTitle;

  /// No description provided for @emptyBooksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try clearing your search or switching filters.'**
  String get emptyBooksSubtitle;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @bookDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Book Details'**
  String get bookDetailsTitle;

  /// No description provided for @isbnLabel.
  ///
  /// In en, this message translates to:
  /// **'ISBN'**
  String get isbnLabel;

  /// No description provided for @borrowingFeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Borrowing Fee'**
  String get borrowingFeeLabel;

  /// No description provided for @borrowingDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Loan Period'**
  String get borrowingDurationLabel;

  /// No description provided for @durationDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String durationDays(int days);

  /// No description provided for @borrowNowButton.
  ///
  /// In en, this message translates to:
  /// **'Request Borrowing'**
  String get borrowNowButton;

  /// No description provided for @reserveWaitlistButton.
  ///
  /// In en, this message translates to:
  /// **'Join Waitlist'**
  String get reserveWaitlistButton;

  /// No description provided for @borrowConfirmedMessage.
  ///
  /// In en, this message translates to:
  /// **'Borrowing request submitted (mock mode).'**
  String get borrowConfirmedMessage;

  /// No description provided for @waitlistConfirmedMessage.
  ///
  /// In en, this message translates to:
  /// **'Added to waitlist (mock mode).'**
  String get waitlistConfirmedMessage;

  /// No description provided for @borrowingsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Borrowings'**
  String get borrowingsTitle;

  /// No description provided for @borrowingsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No active borrowings yet'**
  String get borrowingsEmptyTitle;

  /// No description provided for @borrowingsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Requested and active loans will appear here with due dates.'**
  String get borrowingsEmptySubtitle;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @dueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String dueDateLabel(String date);

  /// No description provided for @returnBookButton.
  ///
  /// In en, this message translates to:
  /// **'Return Book'**
  String get returnBookButton;

  /// No description provided for @returnConfirmedMessage.
  ///
  /// In en, this message translates to:
  /// **'Book return recorded (mock mode).'**
  String get returnConfirmedMessage;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile & Settings'**
  String get profileTitle;

  /// No description provided for @languageSetting.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSetting;

  /// No description provided for @englishLabel.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishLabel;

  /// No description provided for @arabicLabel.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabicLabel;

  /// No description provided for @themeSetting.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeSetting;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @signOutButton.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOutButton;

  /// No description provided for @backTooltip.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get backTooltip;

  /// No description provided for @mockDataNotice.
  ///
  /// In en, this message translates to:
  /// **'Showing local sample catalog data until backend API is connected.'**
  String get mockDataNotice;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up on library alerts.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;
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
