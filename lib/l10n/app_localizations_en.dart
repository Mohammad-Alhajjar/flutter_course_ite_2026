// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'BookNest';

  @override
  String get splashInstitutionLabel => 'UNIVERSITY LIBRARY';

  @override
  String get splashSubtitle => 'Academic Library & Borrowing Portal';

  @override
  String get splashLoadingLabel => 'Preparing your library catalog...';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String get onboardingTitle1 => 'Discover thousands of academic books';

  @override
  String get onboardingDesc1 =>
      'Browse textbooks, research references, and curated collections across every university department.';

  @override
  String get onboardingTitle2 => 'Borrow books in just a few taps';

  @override
  String get onboardingDesc2 =>
      'Check real-time shelf availability, transparent borrowing fees, and reserve your copy instantly.';

  @override
  String get onboardingTitle3 => 'Track borrowing and return dates';

  @override
  String get onboardingDesc3 =>
      'Get timely due-date reminders, view payment receipts, and return books without late surprises.';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle =>
      'Sign in with your university member phone number to manage your borrowings.';

  @override
  String get phoneNumberLabel => 'Phone number';

  @override
  String get phoneNumberHint => '50 000 0000';

  @override
  String get countryCodeLabel => 'Country code';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter password';

  @override
  String get togglePasswordVisibility => 'Toggle password visibility';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get forgotPasswordUnavailable =>
      'Password recovery requires backend support. Please contact the library desk.';

  @override
  String get signInButton => 'Sign In to BookNest';

  @override
  String get newToBookNest => 'New to BookNest?';

  @override
  String get createAccountLink => 'Create account';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerSubtitle => 'Join your university library portal';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameHint => 'Tariq Al-Mansoor';

  @override
  String get emailOptionalLabel => 'Email address (optional)';

  @override
  String get emailHint => 'name@university.edu';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Re-enter password';

  @override
  String get passwordMinHint => 'At least 8 characters';

  @override
  String get agreeTerms =>
      'I agree to the BookNest Library Borrowing Terms & Privacy Policy.';

  @override
  String get createAccountButton => 'Create Account';

  @override
  String get validationNameRequired => 'Please enter your full name.';

  @override
  String get validationPhoneInvalid =>
      'Please enter a valid 9-digit phone number.';

  @override
  String get validationEmailInvalid => 'Please enter a valid email address.';

  @override
  String get validationPasswordMin => 'Password must be at least 8 characters.';

  @override
  String get validationPasswordsMismatch => 'Passwords do not match.';

  @override
  String get validationTermsRequired =>
      'Please accept the borrowing terms to continue.';

  @override
  String get authInvalidCredentials => 'Invalid phone number or password.';

  @override
  String get authPhoneAlreadyRegistered =>
      'This phone number is already registered.';

  @override
  String get authGenericError => 'Something went wrong. Please try again.';

  @override
  String get demoAuthBanner =>
      'Mock mode: use any 9-digit phone and 8+ character password to sign in.';

  @override
  String get goodMorning => 'Good morning,';

  @override
  String get notificationsTooltip => 'Notifications';

  @override
  String get searchPlaceholder => 'Search title, author, or ISBN...';

  @override
  String get activeBorrowingsLabel => 'ACTIVE BORROWINGS';

  @override
  String booksBorrowedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Books Borrowed',
      one: '1 Book Borrowed',
      zero: 'No Books Borrowed',
    );
    return '$_temp0';
  }

  @override
  String nextDueLabel(String date) {
    return 'Next due: $date';
  }

  @override
  String get noActiveDueDate => 'Browse the catalog to borrow your first book.';

  @override
  String get trackButton => 'Track';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String get seeAll => 'See all';

  @override
  String get categoryAll => 'All Books';

  @override
  String get categoryCs => 'CS';

  @override
  String get categoryCsFull => 'Computer Science';

  @override
  String get categoryLiterature => 'Literature';

  @override
  String get categoryScience => 'Science';

  @override
  String get categoryBusiness => 'Business';

  @override
  String get featuredBooksTitle => 'Featured Books';

  @override
  String get popularNowTitle => 'Popular Now';

  @override
  String get exploreLink => 'Explore';

  @override
  String get newArrivalBadge => 'New Arrival';

  @override
  String get recommendedBadge => 'Recommended';

  @override
  String get waitlistLabel => 'Waitlist';

  @override
  String get availableBadge => 'Available';

  @override
  String get unavailableBadge => 'Unavailable';

  @override
  String copiesLeftLabel(int count) {
    return '$count copies left';
  }

  @override
  String get oneLeftLabel => '1 left';

  @override
  String reviewsCount(int count) {
    return '$count reviews';
  }

  @override
  String featuredTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titles',
      one: '1 title',
    );
    return '$_temp0';
  }

  @override
  String get sortHighestRated => 'Highest Rated';

  @override
  String get sortAvailableOnly => 'Available Only';

  @override
  String get sortLowestFee => 'Lowest Fee';

  @override
  String get toggleViewTooltip => 'Toggle grid or list view';

  @override
  String get favoriteTooltip => 'Toggle favorite';

  @override
  String get navHome => 'Home';

  @override
  String get navExplore => 'Explore';

  @override
  String get navBorrowings => 'Borrowings';

  @override
  String get navProfile => 'Profile';

  @override
  String get emptyBooksTitle => 'No books found';

  @override
  String get emptyBooksSubtitle =>
      'Try clearing your search or switching filters.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get retry => 'Retry';

  @override
  String get bookDetailsTitle => 'Book Details';

  @override
  String get isbnLabel => 'ISBN';

  @override
  String get borrowingFeeLabel => 'Borrowing Fee';

  @override
  String get borrowingDurationLabel => 'Loan Period';

  @override
  String durationDays(int days) {
    return '$days days';
  }

  @override
  String get borrowNowButton => 'Request Borrowing';

  @override
  String get reserveWaitlistButton => 'Join Waitlist';

  @override
  String get borrowConfirmedMessage =>
      'Borrowing request submitted (mock mode).';

  @override
  String get waitlistConfirmedMessage => 'Added to waitlist (mock mode).';

  @override
  String get borrowingsTitle => 'My Borrowings';

  @override
  String get borrowingsEmptyTitle => 'No active borrowings yet';

  @override
  String get borrowingsEmptySubtitle =>
      'Requested and active loans will appear here with due dates.';

  @override
  String get statusActive => 'Active';

  @override
  String get statusPending => 'Pending';

  @override
  String dueDateLabel(String date) {
    return 'Due $date';
  }

  @override
  String get returnBookButton => 'Return Book';

  @override
  String get returnConfirmedMessage => 'Book return recorded (mock mode).';

  @override
  String get profileTitle => 'Profile & Settings';

  @override
  String get languageSetting => 'Language';

  @override
  String get englishLabel => 'English';

  @override
  String get arabicLabel => 'العربية';

  @override
  String get themeSetting => 'Appearance';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get signOutButton => 'Sign Out';

  @override
  String get backTooltip => 'Go back';

  @override
  String get mockDataNotice =>
      'Showing local sample catalog data until backend API is connected.';

  @override
  String get notificationsEmpty => 'You\'re all caught up on library alerts.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get markAllRead => 'Mark all read';
}
