import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';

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
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Vita-Pilot'**
  String get appTitle;

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get saveProfile;

  /// No description provided for @teachingsNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Teachings not available'**
  String get teachingsNotAvailable;

  /// No description provided for @vitaMentalName.
  ///
  /// In en, this message translates to:
  /// **'Vita-Mental'**
  String get vitaMentalName;

  /// No description provided for @vitaMentalDesc.
  ///
  /// In en, this message translates to:
  /// **'Mindset and Psychology'**
  String get vitaMentalDesc;

  /// No description provided for @vitaFitnessName.
  ///
  /// In en, this message translates to:
  /// **'Vita-Fitness'**
  String get vitaFitnessName;

  /// No description provided for @vitaFitnessDesc.
  ///
  /// In en, this message translates to:
  /// **'Physical fitness and exercise'**
  String get vitaFitnessDesc;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @chartPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Chart Placeholder'**
  String get chartPlaceholder;

  /// No description provided for @redeem.
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get redeem;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @acquirePrograms.
  ///
  /// In en, this message translates to:
  /// **'Adquire Programs or Modules'**
  String get acquirePrograms;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @distanceUnit.
  ///
  /// In en, this message translates to:
  /// **'Distance Unit'**
  String get distanceUnit;

  /// No description provided for @temperatureUnit.
  ///
  /// In en, this message translates to:
  /// **'Temperature Unit'**
  String get temperatureUnit;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Disclaimers and Terms of Use'**
  String get termsOfUse;

  /// No description provided for @submitSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Submit Suggestions'**
  String get submitSuggestions;

  /// No description provided for @question1.
  ///
  /// In en, this message translates to:
  /// **'What do you like most?'**
  String get question1;

  /// No description provided for @question2.
  ///
  /// In en, this message translates to:
  /// **'What can we improve?'**
  String get question2;

  /// No description provided for @question3.
  ///
  /// In en, this message translates to:
  /// **'Any other suggestions?'**
  String get question3;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @morningMeditation.
  ///
  /// In en, this message translates to:
  /// **'Morning Meditation'**
  String get morningMeditation;

  /// No description provided for @daysOfCalm.
  ///
  /// In en, this message translates to:
  /// **'7 Days of Calm'**
  String get daysOfCalm;

  /// No description provided for @progress40.
  ///
  /// In en, this message translates to:
  /// **'Progress: 40%'**
  String get progress40;

  /// No description provided for @meditated4Times.
  ///
  /// In en, this message translates to:
  /// **'You have meditated 4 times this week.'**
  String get meditated4Times;

  /// No description provided for @moodStressTracker.
  ///
  /// In en, this message translates to:
  /// **'Mood/Stress Tracker'**
  String get moodStressTracker;

  /// No description provided for @logMood.
  ///
  /// In en, this message translates to:
  /// **'Log Mood'**
  String get logMood;

  /// No description provided for @dailyAnxietyCheckin.
  ///
  /// In en, this message translates to:
  /// **'Daily Anxiety Check-in'**
  String get dailyAnxietyCheckin;

  /// No description provided for @stressDecreaseMsg.
  ///
  /// In en, this message translates to:
  /// **'Your stress levels decrease significantly after guided breathing sessions.'**
  String get stressDecreaseMsg;

  /// No description provided for @nextQuote.
  ///
  /// In en, this message translates to:
  /// **'Next Quote'**
  String get nextQuote;

  /// No description provided for @mindfulnessVideos.
  ///
  /// In en, this message translates to:
  /// **'Mindfulness Videos'**
  String get mindfulnessVideos;

  /// No description provided for @cognitiveExercises.
  ///
  /// In en, this message translates to:
  /// **'Cognitive Exercises'**
  String get cognitiveExercises;

  /// No description provided for @morningRun.
  ///
  /// In en, this message translates to:
  /// **'Morning Run'**
  String get morningRun;

  /// No description provided for @time7am.
  ///
  /// In en, this message translates to:
  /// **'07:00 AM'**
  String get time7am;

  /// No description provided for @reminderSetupPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Reminder setup placeholder'**
  String get reminderSetupPlaceholder;

  /// No description provided for @daysTo5k.
  ///
  /// In en, this message translates to:
  /// **'30 Days to 5K'**
  String get daysTo5k;

  /// No description provided for @progress30.
  ///
  /// In en, this message translates to:
  /// **'Progress: 30%'**
  String get progress30;

  /// No description provided for @completed3Workouts.
  ///
  /// In en, this message translates to:
  /// **'You have completed 3 workouts this week. Keep it up!'**
  String get completed3Workouts;

  /// No description provided for @fullBodyHiit.
  ///
  /// In en, this message translates to:
  /// **'Full Body HIIT'**
  String get fullBodyHiit;

  /// No description provided for @fifteenMinutes.
  ///
  /// In en, this message translates to:
  /// **'15 minutes'**
  String get fifteenMinutes;

  /// No description provided for @recoveryWalk.
  ///
  /// In en, this message translates to:
  /// **'Recovery Walk'**
  String get recoveryWalk;

  /// No description provided for @thirtyMinutes.
  ///
  /// In en, this message translates to:
  /// **'30 minutes'**
  String get thirtyMinutes;

  /// No description provided for @barChartPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Bar Chart Placeholder (Workouts/Week)'**
  String get barChartPlaceholder;

  /// No description provided for @lineChartPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Line Chart Placeholder (Calories)'**
  String get lineChartPlaceholder;

  /// No description provided for @exerciseExecution.
  ///
  /// In en, this message translates to:
  /// **'Exercise Execution'**
  String get exerciseExecution;

  /// No description provided for @endExercise.
  ///
  /// In en, this message translates to:
  /// **'End Exercise'**
  String get endExercise;

  /// No description provided for @nutritionArticles.
  ///
  /// In en, this message translates to:
  /// **'Nutrition Articles'**
  String get nutritionArticles;

  /// No description provided for @janeDoe5k.
  ///
  /// In en, this message translates to:
  /// **'Jane Doe just finished a 5K run!'**
  String get janeDoe5k;

  /// No description provided for @twoHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'2 hours ago'**
  String get twoHoursAgo;

  /// No description provided for @mostActiveMornings.
  ///
  /// In en, this message translates to:
  /// **'You are most active in the mornings.'**
  String get mostActiveMornings;

  /// No description provided for @guidedBreathing.
  ///
  /// In en, this message translates to:
  /// **'Guided Breathing'**
  String get guidedBreathing;

  /// No description provided for @fiveMinutes.
  ///
  /// In en, this message translates to:
  /// **'5 minutes'**
  String get fiveMinutes;

  /// No description provided for @stressCheckinQuiz.
  ///
  /// In en, this message translates to:
  /// **'Stress Check-in Quiz'**
  String get stressCheckinQuiz;

  /// No description provided for @threeQuestions.
  ///
  /// In en, this message translates to:
  /// **'3 questions'**
  String get threeQuestions;

  /// No description provided for @completed5Practices.
  ///
  /// In en, this message translates to:
  /// **'You have completed 5 practices this week. Keep it up!'**
  String get completed5Practices;

  /// No description provided for @vitaMentalHome.
  ///
  /// In en, this message translates to:
  /// **'Vita-Mental Home'**
  String get vitaMentalHome;

  /// No description provided for @vitaFitnessHome.
  ///
  /// In en, this message translates to:
  /// **'Vita-Fitness Home'**
  String get vitaFitnessHome;

  /// No description provided for @teachings.
  ///
  /// In en, this message translates to:
  /// **'Teachings'**
  String get teachings;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @practices.
  ///
  /// In en, this message translates to:
  /// **'Practices'**
  String get practices;

  /// No description provided for @mentalProgress.
  ///
  /// In en, this message translates to:
  /// **'Mental Progress'**
  String get mentalProgress;

  /// No description provided for @fitnessProgress.
  ///
  /// In en, this message translates to:
  /// **'Fitness Progress'**
  String get fitnessProgress;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @availableExercises.
  ///
  /// In en, this message translates to:
  /// **'Available Exercises'**
  String get availableExercises;

  /// No description provided for @activeProgramsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Active Programs'**
  String get activeProgramsSubtitle;

  /// No description provided for @workoutPlans.
  ///
  /// In en, this message translates to:
  /// **'Workout Plans'**
  String get workoutPlans;

  /// No description provided for @workouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get workouts;

  /// No description provided for @trackingModules.
  ///
  /// In en, this message translates to:
  /// **'Tracking Modules'**
  String get trackingModules;

  /// No description provided for @noProgramsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No active programs currently available.'**
  String get noProgramsAvailable;

  /// No description provided for @noWorkoutPlans.
  ///
  /// In en, this message translates to:
  /// **'No workout plans'**
  String get noWorkoutPlans;

  /// No description provided for @noWorkouts.
  ///
  /// In en, this message translates to:
  /// **'No workouts'**
  String get noWorkouts;

  /// No description provided for @noTrackingModules.
  ///
  /// In en, this message translates to:
  /// **'No tracking modules'**
  String get noTrackingModules;

  /// No description provided for @purchaseFitnessPrograms.
  ///
  /// In en, this message translates to:
  /// **'Purchase Fitness Programs'**
  String get purchaseFitnessPrograms;

  /// No description provided for @filterByCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get filterByCategory;

  /// No description provided for @filterByLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get filterByLocation;

  /// No description provided for @filterByEquipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get filterByEquipment;

  /// No description provided for @filterByWorkoutType.
  ///
  /// In en, this message translates to:
  /// **'Workout Type'**
  String get filterByWorkoutType;

  /// No description provided for @filterByBodyPart.
  ///
  /// In en, this message translates to:
  /// **'Body Part'**
  String get filterByBodyPart;

  /// No description provided for @filterByDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get filterByDifficulty;

  /// No description provided for @noProgramsFound.
  ///
  /// In en, this message translates to:
  /// **'No programs found'**
  String get noProgramsFound;

  /// No description provided for @motivationalQuote1.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have to be great to start, but you have to start to be great.'**
  String get motivationalQuote1;

  /// No description provided for @motivationalQuote2.
  ///
  /// In en, this message translates to:
  /// **'Success is not the key to happiness. Happiness is the key to success. If you love what you do, you will be successful.'**
  String get motivationalQuote2;

  /// No description provided for @motivationalQuote3.
  ///
  /// In en, this message translates to:
  /// **'Every day is a new opportunity to change your life and surpass the version of yourself you were yesterday.'**
  String get motivationalQuote3;

  /// No description provided for @motivationalQuote4.
  ///
  /// In en, this message translates to:
  /// **'Obstacles don\'t have to stop you. If you run into a wall, don\'t turn around and give up; figure out how to climb it, go through it, or work around it.'**
  String get motivationalQuote4;

  /// No description provided for @motivationalQuote5.
  ///
  /// In en, this message translates to:
  /// **'Discipline will sooner or later beat talent. Small consistency today builds the great results of tomorrow.'**
  String get motivationalQuote5;

  /// No description provided for @addNewProgram.
  ///
  /// In en, this message translates to:
  /// **'Add new program'**
  String get addNewProgram;

  /// No description provided for @downloadProgram.
  ///
  /// In en, this message translates to:
  /// **'Download a Program'**
  String get downloadProgram;

  /// No description provided for @activateYourProgram.
  ///
  /// In en, this message translates to:
  /// **'Activate Your Program'**
  String get activateYourProgram;

  /// No description provided for @activateProgramSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and activation code to download your personalized transformation program.'**
  String get activateProgramSubtitle;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @activationCode.
  ///
  /// In en, this message translates to:
  /// **'Activation Code'**
  String get activationCode;

  /// No description provided for @activateAndDownload.
  ///
  /// In en, this message translates to:
  /// **'Activate and Download'**
  String get activateAndDownload;

  /// No description provided for @invalidCodeOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid code or email.'**
  String get invalidCodeOrEmail;

  /// No description provided for @codeAlreadyRedeemed.
  ///
  /// In en, this message translates to:
  /// **'This code has already been redeemed.'**
  String get codeAlreadyRedeemed;

  /// No description provided for @programActivatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Program activated and downloaded successfully!'**
  String get programActivatedSuccess;

  /// No description provided for @viewProgram.
  ///
  /// In en, this message translates to:
  /// **'View Program'**
  String get viewProgram;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @viewDownloadedPrograms.
  ///
  /// In en, this message translates to:
  /// **'View Downloaded Programs'**
  String get viewDownloadedPrograms;

  /// No description provided for @noDownloadedPrograms.
  ///
  /// In en, this message translates to:
  /// **'No downloaded programs found.'**
  String get noDownloadedPrograms;

  /// No description provided for @downloadedProgramsSummary.
  ///
  /// In en, this message translates to:
  /// **'Downloaded Programs Summary'**
  String get downloadedProgramsSummary;

  /// No description provided for @programContentDetails.
  ///
  /// In en, this message translates to:
  /// **'Program Content Details'**
  String get programContentDetails;

  /// No description provided for @noProgramContentFound.
  ///
  /// In en, this message translates to:
  /// **'No program content found.'**
  String get noProgramContentFound;

  /// No description provided for @promotionsSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Program Promotions'**
  String get promotionsSettingsTitle;

  /// No description provided for @promotionsSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show advertisements and recommendations for new programs'**
  String get promotionsSettingsSubtitle;

  /// No description provided for @promotionsDiscoverButton.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get promotionsDiscoverButton;

  /// No description provided for @promotionsDismissTooltip.
  ///
  /// In en, this message translates to:
  /// **'Dismiss promotion'**
  String get promotionsDismissTooltip;

  /// No description provided for @promotionsFeaturedTag.
  ///
  /// In en, this message translates to:
  /// **'Featured Program'**
  String get promotionsFeaturedTag;

  /// No description provided for @promotionsLockedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Available after purchasing your first program'**
  String get promotionsLockedSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
