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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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

  /// Localized App title text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'CureLink'**
  String get appTitle;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}!'**
  String welcome(String name);

  /// Localized Login text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login;

  /// Localized Tagline text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Care that stays connected'**
  String get tagline;

  /// Localized Skip text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// Localized Next text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Localized Get started text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// Localized Continue button text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// Localized Done text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @stepOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOfTotal(int current, int total);

  /// Localized Onboarding title 1 text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Never miss medication'**
  String get onboardingTitle1;

  /// Localized Onboarding subtitle 1 text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Gentle reminders keep each dose visible'**
  String get onboardingSubtitle1;

  /// Localized Onboarding title 2 text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Track your medication journey'**
  String get onboardingTitle2;

  /// Localized Onboarding subtitle 2 text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'See schedules, history, and progress'**
  String get onboardingSubtitle2;

  /// Localized Onboarding title 3 text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Stay connected with caregivers'**
  String get onboardingTitle3;

  /// Localized Onboarding subtitle 3 text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Share only what you approve'**
  String get onboardingSubtitle3;

  /// Localized Welcome back text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// Localized Sign in to continue text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue.'**
  String get signInToContinue;

  /// Localized Email or phone text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Email or phone'**
  String get emailOrPhone;

  /// Localized Create account subtitle text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Create your CureLink account to stay connected.'**
  String get createAccountSubtitle;

  /// Localized Enter your name text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// Localized Enter your phone text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterYourPhone;

  /// Localized Enter your email text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get enterYourEmail;

  /// Localized Create password text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createPassword;

  /// Localized Re enter password text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get reEnterPassword;

  /// Localized Already have account text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// Localized Something went wrong text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrong;

  /// Localized User session not found text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'User session not found. Please login again.'**
  String get userSessionNotFound;

  /// Localized Could not save age group text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Could not save age group. Please try again.'**
  String get couldNotSaveAgeGroup;

  /// Localized Email already registered text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered.'**
  String get emailAlreadyRegistered;

  /// Localized Passwords do not match text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatch;

  /// Localized Login email hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get loginEmailHint;

  /// Localized Login password hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordHint;

  /// Localized Enter password text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterPassword;

  /// Localized Dont have account text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// Localized Sign up text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// Localized Invalid credentials text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect.'**
  String get invalidCredentials;

  /// Localized Authentication failed text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Please try again.'**
  String get authenticationFailed;

  /// Localized Complete profile subtitle text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Add your information so CureLink can provide a better care experience.'**
  String get completeProfileSubtitle;

  /// Localized Tap to add photo text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Tap to add a profile photo'**
  String get tapToAddPhoto;

  /// Localized Personal information text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get personalInformation;

  /// Localized Basic profile details text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Your basic profile details'**
  String get basicProfileDetails;

  /// Localized Please enter name text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get pleaseEnterName;

  /// Localized Name min length text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Name must contain at least 2 characters'**
  String get nameMinLength;

  /// Localized Cure link id text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'CureLink ID'**
  String get cureLinkId;

  /// Localized Caregiver connection id hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Use this ID when connecting with caregivers'**
  String get caregiverConnectionIdHint;

  /// Localized Emergency contact text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'EMERGENCY CONTACT'**
  String get emergencyContact;

  /// Localized Emergency contact hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Someone we can contact in an emergency'**
  String get emergencyContactHint;

  /// Localized Contact name text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Contact name'**
  String get contactName;

  /// Localized Enter full name text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter full name'**
  String get enterFullName;

  /// Localized Please enter emergency contact name text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Please enter the emergency contact name'**
  String get pleaseEnterEmergencyContactName;

  /// Localized Phone number text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// Localized Enter phone number text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterPhoneNumber;

  /// Localized Please enter emergency phone text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Please enter the emergency phone'**
  String get pleaseEnterEmergencyPhone;

  /// Localized Valid phone number text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get validPhoneNumber;

  /// Localized Please wait generating id text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Please wait while we generate your unique CureLink ID.'**
  String get pleaseWaitGeneratingId;

  /// Localized Choose photo method text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to add your photo'**
  String get choosePhotoMethod;

  /// Localized Choose from gallery text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// Localized Select photo from device text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Select a photo from your device'**
  String get selectPhotoFromDevice;

  /// Localized Use camera text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Use camera'**
  String get useCamera;

  /// Localized Take new profile photo text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Take a new profile photo'**
  String get takeNewProfilePhoto;

  /// Localized Unable to select image text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Unable to select the image.'**
  String get unableToSelectImage;

  /// Localized Please wait id generated text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Please wait until your CureLink ID is generated.'**
  String get pleaseWaitIdGenerated;

  /// Localized Profile completed text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Profile completed'**
  String get profileCompleted;

  /// Localized Profile created successfully text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Your CureLink profile has been created successfully.'**
  String get profileCreatedSuccessfully;

  /// Localized Your cure link id text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Your CureLink ID'**
  String get yourCureLinkId;

  /// Localized Firebase permission denied text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Firebase permission denied while generating CureLink ID.'**
  String get firebasePermissionDenied;

  /// Localized No authenticated user text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'No authenticated user found. Please login first.'**
  String get noAuthenticatedUser;

  /// Localized Network error text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your internet connection.'**
  String get networkError;

  /// Localized Unable to generate id text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Unable to generate a unique CureLink ID.'**
  String get unableToGenerateId;

  /// Localized Profile permission denied text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to save this profile.'**
  String get profilePermissionDenied;

  /// Localized Session expired text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get sessionExpired;

  /// Localized Id not available text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get idNotAvailable;

  /// Localized Invalid email text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'This email address is not valid.'**
  String get invalidEmail;

  /// Localized Forgot password subtitle text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a link to reset your password'**
  String get forgotPasswordSubtitle;

  /// Localized Send reset link text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// Localized Back to login text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// Localized Password reset email sent text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent. Check your inbox.'**
  String get passwordResetEmailSent;

  /// Localized User not found text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'No account was found with this email'**
  String get userNotFound;

  /// Localized Password reset failed text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Could not send password reset email'**
  String get passwordResetFailed;

  /// Localized Weak password text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak. Use at least 8 characters.'**
  String get weakPassword;

  /// Localized No internet connection text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get noInternetConnection;

  /// Localized Email signup disabled text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Email sign-up is not enabled in Firebase yet.'**
  String get emailSignupDisabled;

  /// Localized Too many attempts text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a moment and try again.'**
  String get tooManyAttempts;

  /// Localized Could not create account text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Could not create the account. Please try again.'**
  String get couldNotCreateAccount;

  /// Localized Profile save failed text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Account created, but we could not save your profile. Please try again.'**
  String get profileSaveFailed;

  /// Localized Page not found text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFound;

  /// No description provided for @noRouteDefined.
  ///
  /// In en, this message translates to:
  /// **'No route defined for {route}'**
  String noRouteDefined(String route);

  /// Localized Enter details text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Enter details'**
  String get enterDetails;

  /// Localized Password text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Localized Confirm password text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// Localized Forgot password text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// Localized Create account text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// Localized Name text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Localized Phone text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// Localized Email text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Localized Field error text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Check this field and try again.'**
  String get fieldError;

  /// Localized Field states text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Field states'**
  String get fieldStates;

  /// Localized State default text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get stateDefault;

  /// Localized State focus text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get stateFocus;

  /// Localized State filled text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get stateFilled;

  /// Localized State error text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get stateError;

  /// Localized State disabled text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get stateDisabled;

  /// Localized Choose your role text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Choose your role'**
  String get chooseYourRole;

  /// Localized Persona first text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Persona first'**
  String get personaFirst;

  /// Localized Age group subtitle text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Choose the age group that fits you.'**
  String get ageGroupSubtitle;

  /// Localized Role child text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get roleChild;

  /// Localized Role teen adult text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Teen / Adult'**
  String get roleTeenAdult;

  /// Localized Role older adult text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Older Adult'**
  String get roleOlderAdult;

  /// Localized Child role hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Child is Patient only; invalid roles are not shown.'**
  String get childRoleHint;

  /// Localized Teen adult role hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Choose Patient, Caregiver, or Both. Both starts in Patient Mode.'**
  String get teenAdultRoleHint;

  /// Localized Older adult role hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Older Adult is Patient only; invalid roles are not shown.'**
  String get olderAdultRoleHint;

  /// Localized Role patient text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get rolePatient;

  /// Localized Role caregiver text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Caregiver'**
  String get roleCaregiver;

  /// Localized Role both text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get roleBoth;

  /// Localized Use patient hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Use CureLink as a patient.'**
  String get usePatientHint;

  /// Localized Use caregiver hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Use CureLink as a caregiver.'**
  String get useCaregiverHint;

  /// Localized Switch modes hint text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Switch modes when needed.'**
  String get switchModesHint;

  /// Localized Complete profile text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Complete profile'**
  String get completeProfile;

  /// Localized Profile photo text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get profilePhoto;

  /// Localized Selected role text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Selected role'**
  String get selectedRole;

  /// Localized Age group text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Age group'**
  String get ageGroup;

  /// Localized User id placeholder text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'User ID - placeholder'**
  String get userIdPlaceholder;

  /// Localized Generated after setup text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Generated after setup'**
  String get generatedAfterSetup;

  /// Localized Patient mode text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Patient Mode'**
  String get patientMode;

  /// Localized Caregiver mode text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Caregiver Mode'**
  String get caregiverMode;

  /// Localized Save profile text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get saveProfile;

  /// Localized Nav home text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Localized Nav schedule text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get navSchedule;

  /// Localized Nav calendar text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get navCalendar;

  /// Localized Nav notifications text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get navNotifications;

  /// Localized Nav profile text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// Localized Today text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// Localized Tomorrow text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// Localized All text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Localized Morning text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get morning;

  /// Localized Evening text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get evening;

  /// Localized Good morning text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// Localized Medication plan today text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Here is your medication plan for today.'**
  String get medicationPlanToday;

  /// Localized Next dose text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Next dose'**
  String get nextDose;

  /// No description provided for @inDuration.
  ///
  /// In en, this message translates to:
  /// **'In {time}'**
  String inDuration(String time);

  /// No description provided for @scheduledTime.
  ///
  /// In en, this message translates to:
  /// **'Scheduled time · {time}'**
  String scheduledTime(String time);

  /// Localized Status upcoming text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get statusUpcoming;

  /// Localized Status due now text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Due now'**
  String get statusDueNow;

  /// Localized Status taken text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get statusTaken;

  /// Localized Status missed text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get statusMissed;

  /// Localized Status pending text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// Localized Todays progress text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Today\'s progress'**
  String get todaysProgress;

  /// No description provided for @progressCount.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String progressCount(int done, int total);

  /// Localized Emergency sos text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Emergency / SOS'**
  String get emergencySos;

  /// Localized Older home title text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Your day, clearly planned'**
  String get olderHomeTitle;

  /// Localized Older home subtitle text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Every next step is simple and visible.'**
  String get olderHomeSubtitle;

  /// Localized Confirm dose text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Confirm Dose'**
  String get confirmDose;

  /// Localized Medication reminder text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Medication reminder'**
  String get medicationReminder;

  /// Localized Time for your medication text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'It\'s time for your medication'**
  String get timeForYourMedication;

  /// Localized Remind me later text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Remind me later'**
  String get remindMeLater;

  /// Localized Dose recorded text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Dose recorded'**
  String get doseRecorded;

  /// Localized Dose complete text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Dose complete'**
  String get doseComplete;

  /// Localized Progress updated text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Progress has been updated.'**
  String get progressUpdated;

  /// Localized Child home title text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Ready for today\'s mission?'**
  String get childHomeTitle;

  /// Localized Child home subtitle text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'One small step at a time. You\'ve got this!'**
  String get childHomeSubtitle;

  /// No description provided for @starsNextBadge.
  ///
  /// In en, this message translates to:
  /// **'{stars} stars · next badge at {target}'**
  String starsNextBadge(int stars, int target);

  /// Localized Mission progress text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Mission progress'**
  String get missionProgress;

  /// Localized My mission text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'My mission'**
  String get myMission;

  /// Localized Mark as taken text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Mark as taken'**
  String get markAsTaken;

  /// Localized Star earned text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Star earned!'**
  String get starEarned;

  /// Localized Brave routine badge text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Brave Routine badge'**
  String get braveRoutineBadge;

  /// Localized Add medicine text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Add medicine'**
  String get addMedicine;

  /// Localized Edit medicine text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Edit medicine'**
  String get editMedicine;

  /// Localized Delete medicine text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Delete medicine'**
  String get deleteMedicine;

  /// Localized Medicine details text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Medicine details'**
  String get medicineDetails;

  /// Localized Medication name text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Medication name'**
  String get medicationName;

  /// Localized Description placeholder text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Description placeholder.'**
  String get descriptionPlaceholder;

  /// Localized Dose text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get dose;

  /// Localized Quantity text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// Localized Time text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// Localized Frequency text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// Localized Duration text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// Localized Conditions text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Conditions'**
  String get conditions;

  /// Localized Timing text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Timing'**
  String get timing;

  /// Localized Instructions text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get instructions;

  /// Localized Notes text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// Localized Profile text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Localized Patient name text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Patient name'**
  String get patientName;

  /// Localized Settings text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Localized Theme text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// Localized Permissions text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissions;

  /// Localized Help and support text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get helpAndSupport;

  /// Localized Log out text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// Localized Caregiver dashboard text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Caregiver dashboard'**
  String get caregiverDashboard;

  /// Localized Care overview text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Care overview'**
  String get careOverview;

  /// Localized Care overview subtitle text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Review connected patients and attention items.'**
  String get careOverviewSubtitle;

  /// Localized Add patient text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Add Patient'**
  String get addPatient;

  /// Localized Connected patients text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Connected patients'**
  String get connectedPatients;

  /// Localized Needs attention text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get needsAttention;

  /// Localized On track text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get onTrack;

  /// Localized Latest medication missed text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Latest: Medication missed'**
  String get latestMedicationMissed;

  /// Localized Latest dose taken text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Latest: Dose taken'**
  String get latestDoseTaken;

  /// No description provided for @dosesSummary.
  ///
  /// In en, this message translates to:
  /// **'Taken {taken} · Missed {missed} · Pending {pending}'**
  String dosesSummary(int taken, int missed, int pending);

  /// Localized Recent alerts text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Recent alerts'**
  String get recentAlerts;

  /// Localized Missed dose text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Missed dose'**
  String get missedDose;

  /// Localized Patient details text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Patient details'**
  String get patientDetails;

  /// Localized Care manage text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Care manage'**
  String get careManage;

  /// Localized Todays medications text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Today\'s medications'**
  String get todaysMedications;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightMode;

  /// No description provided for @systemMode.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemMode;

  /// No description provided for @logOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logOutConfirmTitle;

  /// No description provided for @logOutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out ?'**
  String get logOutConfirmMessage;

  /// Localized Adherence text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Adherence'**
  String get adherence;

  /// Localized History and alerts text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'History and alerts'**
  String get historyAndAlerts;

  /// Localized Care alerts text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Care alerts'**
  String get careAlerts;

  /// Localized No new alerts text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'No new alerts'**
  String get noNewAlerts;

  /// Localized Attention items appear here text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Attention items appear here.'**
  String get attentionItemsAppearHere;

  /// Localized Caregiver connection text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Caregiver connection'**
  String get caregiverConnection;

  /// Localized Connection state text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Connection state'**
  String get connectionState;

  /// Localized No linked patients text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'No linked patients'**
  String get noLinkedPatients;

  /// Localized Review patient and permission text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Review the patient and requested permission.'**
  String get reviewPatientAndPermission;

  /// Localized Patient id text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Patient ID'**
  String get patientId;

  /// Localized Placeholder user id text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Placeholder user ID'**
  String get placeholderUserId;

  /// Localized Request access text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Request Access'**
  String get requestAccess;

  /// Localized Patient text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get patient;

  /// Localized Read only text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Read-only'**
  String get readOnly;

  /// Localized Manage medications text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Manage medications'**
  String get manageMedications;

  /// Localized Pending text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// Localized Waiting for approval text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval. No access is available yet.'**
  String get waitingForApproval;

  /// Localized Waiting for patient text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Waiting for patient'**
  String get waitingForPatient;

  /// Localized Approved text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approved;

  /// Localized Shown after approval text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Shown only after the approval checkpoint.'**
  String get shownAfterApproval;

  /// Localized Connected appears after approval text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Connected appears only after approval.'**
  String get connectedAppearsAfterApproval;

  /// No description provided for @connectionManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Patient connections'**
  String get connectionManagementTitle;

  /// No description provided for @connectionManagementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Requests are reviewed by the patient before access is granted.'**
  String get connectionManagementSubtitle;

  /// No description provided for @enterPatientId.
  ///
  /// In en, this message translates to:
  /// **'Enter the patient\'s CureLink ID'**
  String get enterPatientId;

  /// No description provided for @sendConnectionRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get sendConnectionRequest;

  /// No description provided for @connectionRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent. Waiting for the patient to respond.'**
  String get connectionRequestSent;

  /// No description provided for @connectionAlreadyPending.
  ///
  /// In en, this message translates to:
  /// **'A request is already waiting for this patient.'**
  String get connectionAlreadyPending;

  /// No description provided for @connectionAlreadyAccepted.
  ///
  /// In en, this message translates to:
  /// **'You are already connected to this patient.'**
  String get connectionAlreadyAccepted;

  /// No description provided for @patientIdNotFound.
  ///
  /// In en, this message translates to:
  /// **'No account was found for that CureLink ID.'**
  String get patientIdNotFound;

  /// No description provided for @cannotConnectSelf.
  ///
  /// In en, this message translates to:
  /// **'You cannot send a request to your own account.'**
  String get cannotConnectSelf;

  /// No description provided for @connectionProfileNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile before sending a request.'**
  String get connectionProfileNameMissing;

  /// No description provided for @connectionRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'The request could not be completed. Check your connection and try again.'**
  String get connectionRequestFailed;

  /// No description provided for @incomingConnectionRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests for you'**
  String get incomingConnectionRequests;

  /// No description provided for @yourConnectionRequests.
  ///
  /// In en, this message translates to:
  /// **'Patients and request status'**
  String get yourConnectionRequests;

  /// No description provided for @noConnectionRequests.
  ///
  /// In en, this message translates to:
  /// **'There are no connection requests yet.'**
  String get noConnectionRequests;

  /// No description provided for @acceptConnection.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptConnection;

  /// No description provided for @rejectConnection.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectConnection;

  /// No description provided for @connectionAccepted.
  ///
  /// In en, this message translates to:
  /// **'Request accepted. Access is now enabled.'**
  String get connectionAccepted;

  /// No description provided for @connectionRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected.'**
  String get connectionRejected;

  /// No description provided for @connectionLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load connection requests.'**
  String get connectionLoadFailed;

  /// No description provided for @connectionPendingStatus.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your response'**
  String get connectionPendingStatus;

  /// No description provided for @connectionRejectedStatus.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get connectionRejectedStatus;

  /// No description provided for @connectionAcceptedStatus.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connectionAcceptedStatus;

  /// No description provided for @connectionPatientId.
  ///
  /// In en, this message translates to:
  /// **'Patient account'**
  String get connectionPatientId;

  /// No description provided for @connectionCaregiverLabel.
  ///
  /// In en, this message translates to:
  /// **'Caregiver'**
  String get connectionCaregiverLabel;

  /// No description provided for @connectionPermissionStatement.
  ///
  /// In en, this message translates to:
  /// **'Accepting gives this caregiver permission to view, add, and edit your medication schedules.'**
  String get connectionPermissionStatement;

  /// Localized Good afternoon text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// Localized Good evening text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @greetingWithName.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}'**
  String greetingWithName(String greeting, String name);

  /// Localized Empty medications title text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'No medicines for today'**
  String get emptyMedicationsTitle;

  /// Localized Empty medications message text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Add a medicine to see your plan here.'**
  String get emptyMedicationsMessage;

  /// Localized All doses done text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'All done for today'**
  String get allDosesDone;

  /// Localized All doses done message text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'You have no more doses scheduled today.'**
  String get allDosesDoneMessage;

  /// Localized Retry text displayed in the interface.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get profileTitle;

  /// No description provided for @sessionVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not verify your account. Check your connection.'**
  String get sessionVerificationFailed;

  /// No description provided for @sessionProfileIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Your profile needs to be completed. Please sign in again and continue your registration.'**
  String get sessionProfileIncomplete;

  /// No description provided for @profileSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Please sign in again.'**
  String get profileSignInAgain;

  /// No description provided for @profileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile.'**
  String get profileLoadError;

  /// No description provided for @profileDefaultName.
  ///
  /// In en, this message translates to:
  /// **'CureLink User'**
  String get profileDefaultName;

  /// No description provided for @profileId.
  ///
  /// In en, this message translates to:
  /// **'Member ID'**
  String get profileId;

  /// No description provided for @copyId.
  ///
  /// In en, this message translates to:
  /// **'Copy ID'**
  String get copyId;

  /// No description provided for @idCopied.
  ///
  /// In en, this message translates to:
  /// **'ID copied successfully'**
  String get idCopied;

  /// No description provided for @profilePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get profilePersonalInfo;

  /// No description provided for @profileEmail.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get profileEmail;

  /// No description provided for @profilePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get profilePhone;

  /// No description provided for @profileRole.
  ///
  /// In en, this message translates to:
  /// **'Account Role'**
  String get profileRole;

  /// No description provided for @profileNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get profileNotSet;

  /// No description provided for @profileActiveMode.
  ///
  /// In en, this message translates to:
  /// **'Active Mode'**
  String get profileActiveMode;

  /// No description provided for @profilePatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get profilePatient;

  /// No description provided for @profileCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Caregiver'**
  String get profileCaregiver;

  /// No description provided for @profileModeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Active mode updated.'**
  String get profileModeUpdated;

  /// No description provided for @profileModeUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Could not update active mode.'**
  String get profileModeUpdateError;

  /// No description provided for @appPreferences.
  ///
  /// In en, this message translates to:
  /// **'App Preferences'**
  String get appPreferences;

  /// No description provided for @profileSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Language, appearance and preferences'**
  String get profileSettingsSubtitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @darkModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switch between light and dark themes'**
  String get darkModeSubtitle;

  /// No description provided for @useSystemTheme.
  ///
  /// In en, this message translates to:
  /// **'Use system theme'**
  String get useSystemTheme;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @calendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendarTitle;

  /// No description provided for @calendarDayDetails.
  ///
  /// In en, this message translates to:
  /// **'Dose details'**
  String get calendarDayDetails;

  /// No description provided for @calendarDoseHistory.
  ///
  /// In en, this message translates to:
  /// **'Dose history'**
  String get calendarDoseHistory;

  /// No description provided for @calendarRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get calendarRetry;

  /// No description provided for @calendarPatientUidMissing.
  ///
  /// In en, this message translates to:
  /// **'Patient ID is not available.'**
  String get calendarPatientUidMissing;

  /// No description provided for @calendarLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load calendar data. Please try again.'**
  String get calendarLoadError;

  /// No description provided for @calendarNoDoses.
  ///
  /// In en, this message translates to:
  /// **'No doses recorded for this day.'**
  String get calendarNoDoses;

  /// No description provided for @calendarStatusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get calendarStatusUpcoming;

  /// No description provided for @calendarStatusDue.
  ///
  /// In en, this message translates to:
  /// **'Due now'**
  String get calendarStatusDue;

  /// No description provided for @calendarStatusTaken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get calendarStatusTaken;

  /// No description provided for @calendarStatusSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get calendarStatusSnoozed;

  /// No description provided for @calendarStatusMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get calendarStatusMissed;

  /// No description provided for @medSaveMedicine.
  ///
  /// In en, this message translates to:
  /// **'Save Medicine'**
  String get medSaveMedicine;

  /// No description provided for @medSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Medicine saved successfully!'**
  String get medSavedSuccessfully;

  /// No description provided for @medPatientUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Patient account is not available'**
  String get medPatientUnavailable;

  /// No description provided for @medNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter medicine name'**
  String get medNameRequired;

  /// No description provided for @medDoseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Dose & quantity'**
  String get medDoseQuantity;

  /// No description provided for @medMealRelation.
  ///
  /// In en, this message translates to:
  /// **'Relation to food'**
  String get medMealRelation;

  /// No description provided for @medBeforeFood.
  ///
  /// In en, this message translates to:
  /// **'Before food'**
  String get medBeforeFood;

  /// No description provided for @medAfterFood.
  ///
  /// In en, this message translates to:
  /// **'After food'**
  String get medAfterFood;

  /// No description provided for @medNoMealRelation.
  ///
  /// In en, this message translates to:
  /// **'No relation to food'**
  String get medNoMealRelation;

  /// No description provided for @medDoseRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter dose and quantity'**
  String get medDoseRequired;

  /// No description provided for @medTimeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select a time'**
  String get medTimeRequired;

  /// No description provided for @medSelectTime.
  ///
  /// In en, this message translates to:
  /// **'Select time'**
  String get medSelectTime;

  /// No description provided for @medFrequencyDuration.
  ///
  /// In en, this message translates to:
  /// **'Frequency & duration'**
  String get medFrequencyDuration;

  /// No description provided for @medFrequencyRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select frequency'**
  String get medFrequencyRequired;

  /// No description provided for @medSelectFrequency.
  ///
  /// In en, this message translates to:
  /// **'Select frequency'**
  String get medSelectFrequency;

  /// No description provided for @medDurationRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select duration'**
  String get medDurationRequired;

  /// No description provided for @medSelectDuration.
  ///
  /// In en, this message translates to:
  /// **'Select duration'**
  String get medSelectDuration;

  /// No description provided for @medDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get medDescription;

  /// No description provided for @medNotesInstructions.
  ///
  /// In en, this message translates to:
  /// **'Notes, conditions & instructions'**
  String get medNotesInstructions;

  /// No description provided for @medSelectDays.
  ///
  /// In en, this message translates to:
  /// **'Select days'**
  String get medSelectDays;

  /// No description provided for @medCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get medCancel;

  /// No description provided for @medEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get medEveryDay;

  /// No description provided for @medEveryOtherDay.
  ///
  /// In en, this message translates to:
  /// **'Every other day'**
  String get medEveryOtherDay;

  /// No description provided for @medSpecificDays.
  ///
  /// In en, this message translates to:
  /// **'Specific days'**
  String get medSpecificDays;

  /// No description provided for @medAsNeeded.
  ///
  /// In en, this message translates to:
  /// **'As needed'**
  String get medAsNeeded;

  /// No description provided for @medSevenDays.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get medSevenDays;

  /// No description provided for @medFourteenDays.
  ///
  /// In en, this message translates to:
  /// **'14 days'**
  String get medFourteenDays;

  /// No description provided for @medThirtyDays.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get medThirtyDays;

  /// No description provided for @medOngoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get medOngoing;

  /// No description provided for @medMonday.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get medMonday;

  /// No description provided for @medTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get medTuesday;

  /// No description provided for @medWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get medWednesday;

  /// No description provided for @medThursday.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get medThursday;

  /// No description provided for @medFriday.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get medFriday;

  /// No description provided for @medSaturday.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get medSaturday;

  /// No description provided for @medSunday.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get medSunday;

  /// No description provided for @medMedicineImage.
  ///
  /// In en, this message translates to:
  /// **'Medicine image'**
  String get medMedicineImage;

  /// No description provided for @medTreatmentDuration.
  ///
  /// In en, this message translates to:
  /// **'Treatment duration'**
  String get medTreatmentDuration;

  /// No description provided for @medStatus.
  ///
  /// In en, this message translates to:
  /// **'Medication status'**
  String get medStatus;

  /// No description provided for @medActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get medActive;

  /// No description provided for @medInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get medInactive;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @medicineInformation.
  ///
  /// In en, this message translates to:
  /// **'Medicine information'**
  String get medicineInformation;

  /// No description provided for @ongoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get ongoing;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @noScheduleAvailable.
  ///
  /// In en, this message translates to:
  /// **'No schedule available'**
  String get noScheduleAvailable;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @deleteMedicineConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this medicine?'**
  String get deleteMedicineConfirmation;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @scheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get scheduleTitle;

  /// No description provided for @scheduleYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get scheduleYesterday;

  /// No description provided for @scheduleToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get scheduleToday;

  /// No description provided for @scheduleAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get scheduleAll;

  /// No description provided for @scheduleLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your schedule.'**
  String get scheduleLoadError;

  /// No description provided for @scheduleRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get scheduleRetry;

  /// No description provided for @scheduleEmpty.
  ///
  /// In en, this message translates to:
  /// **'No doses scheduled here'**
  String get scheduleEmpty;

  /// No description provided for @scheduleUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get scheduleUpcoming;

  /// No description provided for @scheduleDue.
  ///
  /// In en, this message translates to:
  /// **'Due now'**
  String get scheduleDue;

  /// No description provided for @scheduleTaken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get scheduleTaken;

  /// No description provided for @scheduleSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get scheduleSnoozed;

  /// No description provided for @scheduleMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get scheduleMissed;

  /// No description provided for @scheduleMarkTaken.
  ///
  /// In en, this message translates to:
  /// **'Mark as Taken'**
  String get scheduleMarkTaken;

  /// No description provided for @scheduleSnooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze 10m'**
  String get scheduleSnooze;

  /// No description provided for @scheduleTakenAt.
  ///
  /// In en, this message translates to:
  /// **'Taken at {time}'**
  String scheduleTakenAt(String time);

  /// No description provided for @scheduleSnoozedUntil.
  ///
  /// In en, this message translates to:
  /// **'Snoozed until {time}'**
  String scheduleSnoozedUntil(String time);

  /// No description provided for @scheduleNextReminder.
  ///
  /// In en, this message translates to:
  /// **'Next reminder: {time}'**
  String scheduleNextReminder(String time);

  /// No description provided for @emergencyWarning.
  ///
  /// In en, this message translates to:
  /// **'Separate from medication confirmation. Contact local emergency services for immediate danger.'**
  String get emergencyWarning;

  /// No description provided for @sosHoldInstruction.
  ///
  /// In en, this message translates to:
  /// **'Press and hold for 3 seconds'**
  String get sosHoldInstruction;

  /// No description provided for @sosKeepHolding.
  ///
  /// In en, this message translates to:
  /// **'Keep holding...'**
  String get sosKeepHolding;

  /// No description provided for @sosResultPending.
  ///
  /// In en, this message translates to:
  /// **'Request processing'**
  String get sosResultPending;

  /// No description provided for @sosUnavailable.
  ///
  /// In en, this message translates to:
  /// **'SOS unavailable'**
  String get sosUnavailable;

  /// No description provided for @connectedCaregivers.
  ///
  /// In en, this message translates to:
  /// **'CONNECTED CAREGIVERS'**
  String get connectedCaregivers;

  /// No description provided for @caregiverPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Caregiver name · connection status'**
  String get caregiverPlaceholder;

  /// No description provided for @emergencyContactPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Contact name · phone placeholder'**
  String get emergencyContactPlaceholder;

  /// No description provided for @sosButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Emergency SOS'**
  String get sosButtonLabel;

  /// No description provided for @sosButtonHint.
  ///
  /// In en, this message translates to:
  /// **'Press and hold for 3 seconds'**
  String get sosButtonHint;

  /// No description provided for @sosPressAndHold.
  ///
  /// In en, this message translates to:
  /// **'Press and hold for 3 seconds'**
  String get sosPressAndHold;

  /// No description provided for @sosConceptualResult.
  ///
  /// In en, this message translates to:
  /// **'Conceptual result · no alert claim'**
  String get sosConceptualResult;

  /// No description provided for @caregiverNameStatusPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Caregiver name · connection status'**
  String get caregiverNameStatusPlaceholder;

  /// No description provided for @sosHoldHint.
  ///
  /// In en, this message translates to:
  /// **'Press and hold for 3 seconds'**
  String get sosHoldHint;

  /// No description provided for @sosSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} seconds'**
  String sosSeconds(String seconds);

  /// No description provided for @aiAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get aiAssistantTitle;

  /// No description provided for @aiAssistantWelcome.
  ///
  /// In en, this message translates to:
  /// **'Hi! I\'m CureLink\'s health education assistant. I can share general information, but I can\'t diagnose or change medication.'**
  String get aiAssistantWelcome;

  /// No description provided for @aiAssistantInputHint.
  ///
  /// In en, this message translates to:
  /// **'Type a message'**
  String get aiAssistantInputHint;

  /// No description provided for @aiAssistantSendTooltip.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get aiAssistantSendTooltip;

  /// No description provided for @aiAssistantEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Please enter a message.'**
  String get aiAssistantEmptyMessage;

  /// No description provided for @aiAssistantRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get aiAssistantRetry;

  /// No description provided for @aiAssistantErrorMissingKey.
  ///
  /// In en, this message translates to:
  /// **'Add your Gemini API key to the local .env file.'**
  String get aiAssistantErrorMissingKey;

  /// No description provided for @aiAssistantErrorInvalidKey.
  ///
  /// In en, this message translates to:
  /// **'The Gemini API key is invalid or this model is unavailable to the project.'**
  String get aiAssistantErrorInvalidKey;

  /// No description provided for @aiAssistantErrorRateLimit.
  ///
  /// In en, this message translates to:
  /// **'The Gemini request limit was reached. Try again later.'**
  String get aiAssistantErrorRateLimit;

  /// No description provided for @aiAssistantErrorServer.
  ///
  /// In en, this message translates to:
  /// **'Gemini is temporarily unavailable. Try again later.'**
  String get aiAssistantErrorServer;

  /// No description provided for @aiAssistantErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Could not connect. Check your internet connection and retry.'**
  String get aiAssistantErrorNetwork;

  /// No description provided for @aiAssistantErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The request took too long. Please retry.'**
  String get aiAssistantErrorTimeout;

  /// No description provided for @aiAssistantErrorInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'The assistant returned an unreadable response. Please retry.'**
  String get aiAssistantErrorInvalidResponse;

  /// No description provided for @aiAssistantErrorRequest.
  ///
  /// In en, this message translates to:
  /// **'The message could not be sent. Please retry.'**
  String get aiAssistantErrorRequest;

  /// No description provided for @aiAssistantLoading.
  ///
  /// In en, this message translates to:
  /// **'Waiting for assistant response'**
  String get aiAssistantLoading;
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
