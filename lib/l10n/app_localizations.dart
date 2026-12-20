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
  /// **'Life System'**
  String get appTitle;

  /// No description provided for @welcomeToApp.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Life System'**
  String get welcomeToApp;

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

  /// No description provided for @mentalName.
  ///
  /// In en, this message translates to:
  /// **'Life/Mental'**
  String get mentalName;

  /// No description provided for @mentalDesc.
  ///
  /// In en, this message translates to:
  /// **'Mindset and Psychology'**
  String get mentalDesc;

  /// No description provided for @fitnessName.
  ///
  /// In en, this message translates to:
  /// **'Life/Fit'**
  String get fitnessName;

  /// No description provided for @fitnessDesc.
  ///
  /// In en, this message translates to:
  /// **'Physical fitness and exercise'**
  String get fitnessDesc;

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

  /// No description provided for @nextExercise.
  ///
  /// In en, this message translates to:
  /// **'Next Exercise'**
  String get nextExercise;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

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

  /// No description provided for @mentalHome.
  ///
  /// In en, this message translates to:
  /// **'Life/Mental Home'**
  String get mentalHome;

  /// No description provided for @fitnessHome.
  ///
  /// In en, this message translates to:
  /// **'Life/Fit Home'**
  String get fitnessHome;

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

  /// No description provided for @downloadedTrainingPlanSummary.
  ///
  /// In en, this message translates to:
  /// **'Downloaded Training Plan Summary'**
  String get downloadedTrainingPlanSummary;

  /// No description provided for @noDownloadedTrainingPlans.
  ///
  /// In en, this message translates to:
  /// **'No downloaded training plans found.'**
  String get noDownloadedTrainingPlans;

  /// No description provided for @trainingPlanContentDetails.
  ///
  /// In en, this message translates to:
  /// **'Training Plan Content Details'**
  String get trainingPlanContentDetails;

  /// No description provided for @noTrainingPlanContentFound.
  ///
  /// In en, this message translates to:
  /// **'No training plan content found.'**
  String get noTrainingPlanContentFound;

  /// No description provided for @downloadedWorkoutSummary.
  ///
  /// In en, this message translates to:
  /// **'Downloaded Workout Summary'**
  String get downloadedWorkoutSummary;

  /// No description provided for @noDownloadedWorkouts.
  ///
  /// In en, this message translates to:
  /// **'No downloaded workouts found.'**
  String get noDownloadedWorkouts;

  /// No description provided for @workoutContentDetails.
  ///
  /// In en, this message translates to:
  /// **'Workout Content Details'**
  String get workoutContentDetails;

  /// No description provided for @noWorkoutContentFound.
  ///
  /// In en, this message translates to:
  /// **'No workout content found.'**
  String get noWorkoutContentFound;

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

  /// No description provided for @trainingPlans.
  ///
  /// In en, this message translates to:
  /// **'Training Plans'**
  String get trainingPlans;

  /// No description provided for @noTrainingPlans.
  ///
  /// In en, this message translates to:
  /// **'No training plans'**
  String get noTrainingPlans;

  /// No description provided for @workoutsInPlan.
  ///
  /// In en, this message translates to:
  /// **'Workouts in this Plan:'**
  String get workoutsInPlan;

  /// No description provided for @exercisesInWorkout.
  ///
  /// In en, this message translates to:
  /// **'Exercises in this Workout:'**
  String get exercisesInWorkout;

  /// No description provided for @sets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get sets;

  /// No description provided for @reps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get reps;

  /// No description provided for @restSeconds.
  ///
  /// In en, this message translates to:
  /// **'Rest (s)'**
  String get restSeconds;

  /// No description provided for @tempoCadence.
  ///
  /// In en, this message translates to:
  /// **'Cadence / Tempo'**
  String get tempoCadence;

  /// No description provided for @intensity.
  ///
  /// In en, this message translates to:
  /// **'Intensity'**
  String get intensity;

  /// No description provided for @load.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get load;

  /// No description provided for @movementPattern.
  ///
  /// In en, this message translates to:
  /// **'Movement Pattern'**
  String get movementPattern;

  /// No description provided for @primaryMuscles.
  ///
  /// In en, this message translates to:
  /// **'Primary Muscles'**
  String get primaryMuscles;

  /// No description provided for @coachingCues.
  ///
  /// In en, this message translates to:
  /// **'Coaching Cues'**
  String get coachingCues;

  /// No description provided for @setupInstructions.
  ///
  /// In en, this message translates to:
  /// **'Setup Instructions'**
  String get setupInstructions;

  /// No description provided for @warmup.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get warmup;

  /// No description provided for @mainBlock.
  ///
  /// In en, this message translates to:
  /// **'Main Block'**
  String get mainBlock;

  /// No description provided for @accessory.
  ///
  /// In en, this message translates to:
  /// **'Accessory'**
  String get accessory;

  /// No description provided for @cooldown.
  ///
  /// In en, this message translates to:
  /// **'Cool-down'**
  String get cooldown;

  /// No description provided for @nextSet.
  ///
  /// In en, this message translates to:
  /// **'Next Set'**
  String get nextSet;

  /// No description provided for @completeExercise.
  ///
  /// In en, this message translates to:
  /// **'Complete Exercise'**
  String get completeExercise;

  /// No description provided for @restingTime.
  ///
  /// In en, this message translates to:
  /// **'Resting Time'**
  String get restingTime;

  /// No description provided for @countdownTimer.
  ///
  /// In en, this message translates to:
  /// **'Countdown Timer'**
  String get countdownTimer;

  /// No description provided for @definition.
  ///
  /// In en, this message translates to:
  /// **'Definition'**
  String get definition;

  /// No description provided for @prescription.
  ///
  /// In en, this message translates to:
  /// **'Prescription'**
  String get prescription;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @exercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get exercises;

  /// No description provided for @dailyActivitiesTimeline.
  ///
  /// In en, this message translates to:
  /// **'Daily Activities Timeline'**
  String get dailyActivitiesTimeline;

  /// No description provided for @progressSummary.
  ///
  /// In en, this message translates to:
  /// **'Progress Summary'**
  String get progressSummary;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @finalDate.
  ///
  /// In en, this message translates to:
  /// **'Final Date'**
  String get finalDate;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @expectedOutcomes.
  ///
  /// In en, this message translates to:
  /// **'Expected Outcomes'**
  String get expectedOutcomes;

  /// No description provided for @restAfterExercise.
  ///
  /// In en, this message translates to:
  /// **'Rest After Exercise'**
  String get restAfterExercise;

  /// No description provided for @metValue.
  ///
  /// In en, this message translates to:
  /// **'MET Value'**
  String get metValue;

  /// No description provided for @startWorkout.
  ///
  /// In en, this message translates to:
  /// **'Start Workout'**
  String get startWorkout;

  /// No description provided for @showDetails.
  ///
  /// In en, this message translates to:
  /// **'Show Details'**
  String get showDetails;

  /// No description provided for @trainingPlan.
  ///
  /// In en, this message translates to:
  /// **'Training Plan'**
  String get trainingPlan;

  /// No description provided for @programPhases.
  ///
  /// In en, this message translates to:
  /// **'Program Phases'**
  String get programPhases;

  /// No description provided for @phase.
  ///
  /// In en, this message translates to:
  /// **'Phase'**
  String get phase;

  /// No description provided for @phaseOf.
  ///
  /// In en, this message translates to:
  /// **'of'**
  String get phaseOf;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgress;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @physiologicalFocus.
  ///
  /// In en, this message translates to:
  /// **'Physiological Focus'**
  String get physiologicalFocus;

  /// No description provided for @entryGate.
  ///
  /// In en, this message translates to:
  /// **'Entry Gate'**
  String get entryGate;

  /// No description provided for @exitGate.
  ///
  /// In en, this message translates to:
  /// **'Exit Gate'**
  String get exitGate;

  /// No description provided for @activeTrainingPlan.
  ///
  /// In en, this message translates to:
  /// **'Active Training Plan'**
  String get activeTrainingPlan;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @split.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get split;

  /// No description provided for @pattern.
  ///
  /// In en, this message translates to:
  /// **'Pattern'**
  String get pattern;

  /// No description provided for @currentWeekWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Current Week Workouts'**
  String get currentWeekWorkouts;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @weeksTotal.
  ///
  /// In en, this message translates to:
  /// **'Weeks Total'**
  String get weeksTotal;

  /// No description provided for @overallProgress.
  ///
  /// In en, this message translates to:
  /// **'Overall Progress'**
  String get overallProgress;

  /// No description provided for @daysPerWeek.
  ///
  /// In en, this message translates to:
  /// **'Days/Wk'**
  String get daysPerWeek;

  /// No description provided for @workoutDetails.
  ///
  /// In en, this message translates to:
  /// **'Workout Details'**
  String get workoutDetails;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @calToBurn.
  ///
  /// In en, this message translates to:
  /// **'Cal to burn'**
  String get calToBurn;

  /// No description provided for @executionSteps.
  ///
  /// In en, this message translates to:
  /// **'Execution Steps'**
  String get executionSteps;

  /// No description provided for @mistakesToAvoid.
  ///
  /// In en, this message translates to:
  /// **'Mistakes to avoid'**
  String get mistakesToAvoid;

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficulty;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @groupType.
  ///
  /// In en, this message translates to:
  /// **'Group Type'**
  String get groupType;

  /// No description provided for @mechanics.
  ///
  /// In en, this message translates to:
  /// **'Mechanics'**
  String get mechanics;

  /// No description provided for @laterality.
  ///
  /// In en, this message translates to:
  /// **'Laterality'**
  String get laterality;

  /// No description provided for @equipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get equipment;

  /// No description provided for @execution.
  ///
  /// In en, this message translates to:
  /// **'Execution'**
  String get execution;

  /// No description provided for @endWorkout.
  ///
  /// In en, this message translates to:
  /// **'End Workout'**
  String get endWorkout;

  /// No description provided for @downloadingMedia.
  ///
  /// In en, this message translates to:
  /// **'Downloading videos and images...'**
  String get downloadingMedia;

  /// No description provided for @activatingProgram.
  ///
  /// In en, this message translates to:
  /// **'Activating and fetching program...'**
  String get activatingProgram;

  /// No description provided for @setLoads.
  ///
  /// In en, this message translates to:
  /// **'Set loads'**
  String get setLoads;

  /// No description provided for @setLoad.
  ///
  /// In en, this message translates to:
  /// **'Set load'**
  String get setLoad;

  /// No description provided for @startingLoadRequired.
  ///
  /// In en, this message translates to:
  /// **'Starting load needed'**
  String get startingLoadRequired;

  /// No description provided for @exercisesNeedStartingLoad.
  ///
  /// In en, this message translates to:
  /// **'{count} exercises need a starting load'**
  String exercisesNeedStartingLoad(int count);

  /// No description provided for @exercisesNeedStartingLoadSingular.
  ///
  /// In en, this message translates to:
  /// **'1 exercise needs a starting load'**
  String get exercisesNeedStartingLoadSingular;

  /// No description provided for @setStartingLoadTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Your Starting Load'**
  String get setStartingLoadTitle;

  /// No description provided for @iKnowMyMax.
  ///
  /// In en, this message translates to:
  /// **'I know my maximum'**
  String get iKnowMyMax;

  /// No description provided for @estimateFromRecentSet.
  ///
  /// In en, this message translates to:
  /// **'Estimate it from a recent set'**
  String get estimateFromRecentSet;

  /// No description provided for @dontKnowNotNow.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know / not now'**
  String get dontKnowNotNow;

  /// No description provided for @oneRepMax.
  ///
  /// In en, this message translates to:
  /// **'1RM'**
  String get oneRepMax;

  /// No description provided for @trainingMax.
  ///
  /// In en, this message translates to:
  /// **'Training Max'**
  String get trainingMax;

  /// No description provided for @weightLifted.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightLifted;

  /// No description provided for @repsPerformed.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get repsPerformed;

  /// No description provided for @estimatedMax.
  ///
  /// In en, this message translates to:
  /// **'Estimated'**
  String get estimatedMax;

  /// No description provided for @use90PercentOf1Rm.
  ///
  /// In en, this message translates to:
  /// **'Use 90% of 1RM'**
  String get use90PercentOf1Rm;

  /// No description provided for @saveAndApply.
  ///
  /// In en, this message translates to:
  /// **'Save and Apply'**
  String get saveAndApply;

  /// No description provided for @set.
  ///
  /// In en, this message translates to:
  /// **'set'**
  String get set;

  /// No description provided for @eachSide.
  ///
  /// In en, this message translates to:
  /// **'each side'**
  String get eachSide;

  /// No description provided for @perSide.
  ///
  /// In en, this message translates to:
  /// **'per side'**
  String get perSide;

  /// No description provided for @alternateSides.
  ///
  /// In en, this message translates to:
  /// **'alternate sides'**
  String get alternateSides;

  /// No description provided for @bodyweight.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight'**
  String get bodyweight;

  /// No description provided for @repsInReserve.
  ///
  /// In en, this message translates to:
  /// **'reps in reserve'**
  String get repsInReserve;

  /// No description provided for @stopBeforeFailure.
  ///
  /// In en, this message translates to:
  /// **'Stop 1-2 reps before failure'**
  String get stopBeforeFailure;

  /// No description provided for @workTimer.
  ///
  /// In en, this message translates to:
  /// **'WORK'**
  String get workTimer;

  /// No description provided for @restTimer.
  ///
  /// In en, this message translates to:
  /// **'REST'**
  String get restTimer;

  /// No description provided for @timeInSet.
  ///
  /// In en, this message translates to:
  /// **'Time in set'**
  String get timeInSet;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @doneEarly.
  ///
  /// In en, this message translates to:
  /// **'Done early'**
  String get doneEarly;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @switchSides.
  ///
  /// In en, this message translates to:
  /// **'Switch sides'**
  String get switchSides;

  /// No description provided for @plus15s.
  ///
  /// In en, this message translates to:
  /// **'+15 s'**
  String get plus15s;

  /// No description provided for @startExercise.
  ///
  /// In en, this message translates to:
  /// **'Start exercise'**
  String get startExercise;

  /// No description provided for @howToPerform.
  ///
  /// In en, this message translates to:
  /// **'How to perform'**
  String get howToPerform;

  /// No description provided for @safetyWarning.
  ///
  /// In en, this message translates to:
  /// **'Safety Warning'**
  String get safetyWarning;

  /// No description provided for @iUnderstand.
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get iUnderstand;

  /// No description provided for @substituteExercise.
  ///
  /// In en, this message translates to:
  /// **'Substitute exercise'**
  String get substituteExercise;

  /// No description provided for @optionalExercise.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optionalExercise;

  /// No description provided for @skipExercise.
  ///
  /// In en, this message translates to:
  /// **'Skip exercise'**
  String get skipExercise;

  /// No description provided for @doAsPrescribed.
  ///
  /// In en, this message translates to:
  /// **'Do as prescribed'**
  String get doAsPrescribed;

  /// No description provided for @nextSetTarget.
  ///
  /// In en, this message translates to:
  /// **'Next set'**
  String get nextSetTarget;

  /// No description provided for @lastSetCompleted.
  ///
  /// In en, this message translates to:
  /// **'Last set completed'**
  String get lastSetCompleted;

  /// No description provided for @superset.
  ///
  /// In en, this message translates to:
  /// **'Superset'**
  String get superset;

  /// No description provided for @circuit.
  ///
  /// In en, this message translates to:
  /// **'Circuit'**
  String get circuit;

  /// No description provided for @giantSet.
  ///
  /// In en, this message translates to:
  /// **'Giant Set'**
  String get giantSet;

  /// No description provided for @straightSet.
  ///
  /// In en, this message translates to:
  /// **'Straight Set'**
  String get straightSet;

  /// No description provided for @alternatives.
  ///
  /// In en, this message translates to:
  /// **'Alternatives'**
  String get alternatives;

  /// No description provided for @regressions.
  ///
  /// In en, this message translates to:
  /// **'Regressions'**
  String get regressions;

  /// No description provided for @progressions.
  ///
  /// In en, this message translates to:
  /// **'Progressions'**
  String get progressions;

  /// No description provided for @substitutes.
  ///
  /// In en, this message translates to:
  /// **'Substitutes'**
  String get substitutes;

  /// No description provided for @chooseExercise.
  ///
  /// In en, this message translates to:
  /// **'Choose Exercise'**
  String get chooseExercise;

  /// No description provided for @workoutCompleted.
  ///
  /// In en, this message translates to:
  /// **'Workout Completed!'**
  String get workoutCompleted;

  /// No description provided for @finishWorkout.
  ///
  /// In en, this message translates to:
  /// **'Finish Workout'**
  String get finishWorkout;

  /// No description provided for @programs.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get programs;

  /// No description provided for @noTrainingPlansFound.
  ///
  /// In en, this message translates to:
  /// **'No training plans found'**
  String get noTrainingPlansFound;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @pleaseFillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill all fields'**
  String get pleaseFillAllFields;

  /// No description provided for @contentUnlockedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Content unlocked successfully!'**
  String get contentUnlockedSuccess;

  /// No description provided for @weeks.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get weeks;

  /// No description provided for @failedToRedeemCode.
  ///
  /// In en, this message translates to:
  /// **'Failed to redeem code.'**
  String get failedToRedeemCode;

  /// No description provided for @codeMismatchItem.
  ///
  /// In en, this message translates to:
  /// **'This activation code is for a different item.'**
  String get codeMismatchItem;

  /// No description provided for @activeTrainingPlansSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Active Training Plans'**
  String get activeTrainingPlansSubtitle;

  /// No description provided for @filterByGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get filterByGoal;

  /// No description provided for @noWorkoutsFound.
  ///
  /// In en, this message translates to:
  /// **'No workouts found'**
  String get noWorkoutsFound;

  /// No description provided for @freeSample.
  ///
  /// In en, this message translates to:
  /// **'Free Sample'**
  String get freeSample;

  /// No description provided for @activeWorkoutsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Active Workouts'**
  String get activeWorkoutsSubtitle;

  /// No description provided for @programSummary.
  ///
  /// In en, this message translates to:
  /// **'Program Summary'**
  String get programSummary;

  /// No description provided for @dfFiltersButton.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get dfFiltersButton;

  /// No description provided for @dfFiltersButtonCount.
  ///
  /// In en, this message translates to:
  /// **'Filters ({count})'**
  String dfFiltersButtonCount(int count);

  /// No description provided for @dfFiltersTitle.
  ///
  /// In en, this message translates to:
  /// **'Discovery & Safety Filters'**
  String get dfFiltersTitle;

  /// No description provided for @dfApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get dfApplyFilters;

  /// No description provided for @dfResetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset All'**
  String get dfResetAll;

  /// No description provided for @dfClearPreferences.
  ///
  /// In en, this message translates to:
  /// **'Clear Preference Filters'**
  String get dfClearPreferences;

  /// No description provided for @dfAdjustFilters.
  ///
  /// In en, this message translates to:
  /// **'Adjust Filters'**
  String get dfAdjustFilters;

  /// No description provided for @dfLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load More'**
  String get dfLoadMore;

  /// No description provided for @dfRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get dfRetry;

  /// No description provided for @dfLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load catalog items. Check your connection and try again.'**
  String get dfLoadError;

  /// No description provided for @dfSectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get dfSectionPreferences;

  /// No description provided for @dfSectionAboutYou.
  ///
  /// In en, this message translates to:
  /// **'About You'**
  String get dfSectionAboutYou;

  /// No description provided for @dfSectionHealthSafety.
  ///
  /// In en, this message translates to:
  /// **'Health & Safety Screening'**
  String get dfSectionHealthSafety;

  /// No description provided for @dfPrimaryGoals.
  ///
  /// In en, this message translates to:
  /// **'Your Goal'**
  String get dfPrimaryGoals;

  /// No description provided for @dfSearchGoals.
  ///
  /// In en, this message translates to:
  /// **'Search goals...'**
  String get dfSearchGoals;

  /// No description provided for @dfSearchModalities.
  ///
  /// In en, this message translates to:
  /// **'Search modalities...'**
  String get dfSearchModalities;

  /// No description provided for @dfTrainingTypes.
  ///
  /// In en, this message translates to:
  /// **'Training Modalities'**
  String get dfTrainingTypes;

  /// No description provided for @dfDifficultyLevel.
  ///
  /// In en, this message translates to:
  /// **'Difficulty Level'**
  String get dfDifficultyLevel;

  /// No description provided for @dfEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Training Environment'**
  String get dfEnvironment;

  /// No description provided for @dfEquipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment Required'**
  String get dfEquipment;

  /// No description provided for @dfEquipmentAny.
  ///
  /// In en, this message translates to:
  /// **'Any equipment'**
  String get dfEquipmentAny;

  /// No description provided for @dfEquipmentBodyweightOnly.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight only'**
  String get dfEquipmentBodyweightOnly;

  /// No description provided for @dfEquipmentOwned.
  ///
  /// In en, this message translates to:
  /// **'Select my equipment'**
  String get dfEquipmentOwned;

  /// No description provided for @dfMaxDuration.
  ///
  /// In en, this message translates to:
  /// **'Max Session Duration'**
  String get dfMaxDuration;

  /// No description provided for @dfAnyDuration.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get dfAnyDuration;

  /// No description provided for @dfUpToMinutes.
  ///
  /// In en, this message translates to:
  /// **'Up to {minutes} min'**
  String dfUpToMinutes(int minutes);

  /// No description provided for @dfFreeSamplesOnly.
  ///
  /// In en, this message translates to:
  /// **'Free samples only'**
  String get dfFreeSamplesOnly;

  /// No description provided for @dfSexLabel.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get dfSexLabel;

  /// No description provided for @dfSexAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get dfSexAny;

  /// No description provided for @dfSexFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get dfSexFemale;

  /// No description provided for @dfSexMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get dfSexMale;

  /// No description provided for @dfAgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Age (years)'**
  String get dfAgeLabel;

  /// No description provided for @dfAgeHint.
  ///
  /// In en, this message translates to:
  /// **'Optional (10-100)'**
  String get dfAgeHint;

  /// No description provided for @dfLowImpactOnly.
  ///
  /// In en, this message translates to:
  /// **'Low impact only'**
  String get dfLowImpactOnly;

  /// No description provided for @dfPregnancySafe.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy safe'**
  String get dfPregnancySafe;

  /// No description provided for @dfPostpartumSafe.
  ///
  /// In en, this message translates to:
  /// **'Postpartum safe'**
  String get dfPostpartumSafe;

  /// No description provided for @dfLowImpactBadge.
  ///
  /// In en, this message translates to:
  /// **'Low Impact'**
  String get dfLowImpactBadge;

  /// No description provided for @dfParqTitle.
  ///
  /// In en, this message translates to:
  /// **'PAR-Q Health Questionnaire'**
  String get dfParqTitle;

  /// No description provided for @dfParqSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn ON any item that applies to you to exclude incompatible routines.'**
  String get dfParqSubtitle;

  /// No description provided for @dfMedicalDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Safety filters help reduce risk but do not replace medical advice. Always consult a healthcare professional before starting a new exercise program.'**
  String get dfMedicalDisclaimer;

  /// No description provided for @dfPhysicianClearanceWarning.
  ///
  /// In en, this message translates to:
  /// **'Based on your PAR-Q answers, physician clearance is strongly advised before performing physical activity.'**
  String get dfPhysicianClearanceWarning;

  /// No description provided for @dfInjuriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Injuries or Pain Areas (Exclude)'**
  String get dfInjuriesTitle;

  /// No description provided for @dfClinicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinical Conditions (Exclude)'**
  String get dfClinicalTitle;

  /// No description provided for @dfSafetyActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Health & safety filters are active. Some items may be hidden to protect your safety.'**
  String get dfSafetyActiveHint;

  /// No description provided for @dfEmptyWithFiltersHint.
  ///
  /// In en, this message translates to:
  /// **'No matching items found with your current filters. Try relaxing your preferences.'**
  String get dfEmptyWithFiltersHint;

  /// No description provided for @dfMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String dfMinutesShort(int minutes);

  /// No description provided for @dfLvlBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get dfLvlBeginner;

  /// No description provided for @dfLvlIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get dfLvlIntermediate;

  /// No description provided for @dfLvlAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get dfLvlAdvanced;

  /// No description provided for @dfLvlMaster.
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get dfLvlMaster;

  /// No description provided for @dfLvlTopMasters.
  ///
  /// In en, this message translates to:
  /// **'Top Masters'**
  String get dfLvlTopMasters;

  /// No description provided for @dfEnvGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get dfEnvGym;

  /// No description provided for @dfEnvHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get dfEnvHome;

  /// No description provided for @dfEnvOutdoor.
  ///
  /// In en, this message translates to:
  /// **'Outdoor'**
  String get dfEnvOutdoor;

  /// No description provided for @dfEnvInPark.
  ///
  /// In en, this message translates to:
  /// **'In-park'**
  String get dfEnvInPark;

  /// No description provided for @dfEnvSwimmingPool.
  ///
  /// In en, this message translates to:
  /// **'Swimming pool'**
  String get dfEnvSwimmingPool;

  /// No description provided for @dfEnvOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get dfEnvOffice;

  /// No description provided for @dfEnvHotelLimitedGym.
  ///
  /// In en, this message translates to:
  /// **'Hotel / limited gym'**
  String get dfEnvHotelLimitedGym;

  /// No description provided for @dfModWalking.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get dfModWalking;

  /// No description provided for @dfModHiking.
  ///
  /// In en, this message translates to:
  /// **'Hiking'**
  String get dfModHiking;

  /// No description provided for @dfModCalisthenics.
  ///
  /// In en, this message translates to:
  /// **'Calisthenics'**
  String get dfModCalisthenics;

  /// No description provided for @dfModFloorYoga.
  ///
  /// In en, this message translates to:
  /// **'Floor Yoga'**
  String get dfModFloorYoga;

  /// No description provided for @dfModChairYoga.
  ///
  /// In en, this message translates to:
  /// **'Chair Yoga'**
  String get dfModChairYoga;

  /// No description provided for @dfModTaiChi.
  ///
  /// In en, this message translates to:
  /// **'Tai Chi'**
  String get dfModTaiChi;

  /// No description provided for @dfModPilates.
  ///
  /// In en, this message translates to:
  /// **'Pilates'**
  String get dfModPilates;

  /// No description provided for @dfModBarre.
  ///
  /// In en, this message translates to:
  /// **'Barre'**
  String get dfModBarre;

  /// No description provided for @dfModBodyweightTraining.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight Training'**
  String get dfModBodyweightTraining;

  /// No description provided for @dfModBodyweightConditioning.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight Conditioning'**
  String get dfModBodyweightConditioning;

  /// No description provided for @dfModCardio.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get dfModCardio;

  /// No description provided for @dfModRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get dfModRunning;

  /// No description provided for @dfModIndoorSpinning.
  ///
  /// In en, this message translates to:
  /// **'Indoor Spinning'**
  String get dfModIndoorSpinning;

  /// No description provided for @dfModRowing.
  ///
  /// In en, this message translates to:
  /// **'Rowing'**
  String get dfModRowing;

  /// No description provided for @dfModJumpRope.
  ///
  /// In en, this message translates to:
  /// **'Jump Rope'**
  String get dfModJumpRope;

  /// No description provided for @dfModDanceFitness.
  ///
  /// In en, this message translates to:
  /// **'Dance Fitness'**
  String get dfModDanceFitness;

  /// No description provided for @dfModCircuitTraining.
  ///
  /// In en, this message translates to:
  /// **'Circuit Training'**
  String get dfModCircuitTraining;

  /// No description provided for @dfModAerobicGymnastics.
  ///
  /// In en, this message translates to:
  /// **'Aerobic Gymnastics'**
  String get dfModAerobicGymnastics;

  /// No description provided for @dfModHiit.
  ///
  /// In en, this message translates to:
  /// **'HIIT'**
  String get dfModHiit;

  /// No description provided for @dfModPlyometrics.
  ///
  /// In en, this message translates to:
  /// **'Plyometrics'**
  String get dfModPlyometrics;

  /// No description provided for @dfModResistanceTraining.
  ///
  /// In en, this message translates to:
  /// **'Resistance Training'**
  String get dfModResistanceTraining;

  /// No description provided for @dfModStrengthTraining.
  ///
  /// In en, this message translates to:
  /// **'Strength Training'**
  String get dfModStrengthTraining;

  /// No description provided for @dfModWeightlifting.
  ///
  /// In en, this message translates to:
  /// **'Weightlifting'**
  String get dfModWeightlifting;

  /// No description provided for @dfModOlympicWeightlifting.
  ///
  /// In en, this message translates to:
  /// **'Olympic Weightlifting'**
  String get dfModOlympicWeightlifting;

  /// No description provided for @dfModPowerlifting.
  ///
  /// In en, this message translates to:
  /// **'Powerlifting'**
  String get dfModPowerlifting;

  /// No description provided for @dfModBodybuilding.
  ///
  /// In en, this message translates to:
  /// **'Bodybuilding'**
  String get dfModBodybuilding;

  /// No description provided for @dfModPowerbuilding.
  ///
  /// In en, this message translates to:
  /// **'Powerbuilding'**
  String get dfModPowerbuilding;

  /// No description provided for @dfModCrossFit.
  ///
  /// In en, this message translates to:
  /// **'CrossFit'**
  String get dfModCrossFit;

  /// No description provided for @dfModKettlebellTraining.
  ///
  /// In en, this message translates to:
  /// **'Kettlebell Training'**
  String get dfModKettlebellTraining;

  /// No description provided for @dfModSuspensionTrainingTrx.
  ///
  /// In en, this message translates to:
  /// **'Suspension Training (TRX)'**
  String get dfModSuspensionTrainingTrx;

  /// No description provided for @dfModCoreTraining.
  ///
  /// In en, this message translates to:
  /// **'Core Training'**
  String get dfModCoreTraining;

  /// No description provided for @dfModFunctionalTraining.
  ///
  /// In en, this message translates to:
  /// **'Functional Training'**
  String get dfModFunctionalTraining;

  /// No description provided for @dfModStretchingAndMobility.
  ///
  /// In en, this message translates to:
  /// **'Stretching & Mobility'**
  String get dfModStretchingAndMobility;

  /// No description provided for @dfModActiveRecovery.
  ///
  /// In en, this message translates to:
  /// **'Active Recovery'**
  String get dfModActiveRecovery;

  /// No description provided for @dfModJointMobility.
  ///
  /// In en, this message translates to:
  /// **'Joint Mobility'**
  String get dfModJointMobility;

  /// No description provided for @dfModActiveStretching.
  ///
  /// In en, this message translates to:
  /// **'Active Stretching'**
  String get dfModActiveStretching;

  /// No description provided for @dfModBreathwork.
  ///
  /// In en, this message translates to:
  /// **'Breathwork'**
  String get dfModBreathwork;

  /// No description provided for @dfModPrenatalFitness.
  ///
  /// In en, this message translates to:
  /// **'Prenatal Fitness'**
  String get dfModPrenatalFitness;

  /// No description provided for @dfModPostpartumFitness.
  ///
  /// In en, this message translates to:
  /// **'Postpartum Fitness'**
  String get dfModPostpartumFitness;

  /// No description provided for @dfModSwimming.
  ///
  /// In en, this message translates to:
  /// **'Swimming'**
  String get dfModSwimming;

  /// No description provided for @dfModKickboxing.
  ///
  /// In en, this message translates to:
  /// **'Kickboxing'**
  String get dfModKickboxing;

  /// No description provided for @dfParqHeartCondition.
  ///
  /// In en, this message translates to:
  /// **'Q1: A doctor said you have a heart condition and should only do doctor-recommended activity.'**
  String get dfParqHeartCondition;

  /// No description provided for @dfParqChestPainActivity.
  ///
  /// In en, this message translates to:
  /// **'Q2: You feel chest pain when doing physical activity.'**
  String get dfParqChestPainActivity;

  /// No description provided for @dfParqChestPainRest.
  ///
  /// In en, this message translates to:
  /// **'Q3: You had chest pain at rest in the past month.'**
  String get dfParqChestPainRest;

  /// No description provided for @dfParqDizzinessSyncope.
  ///
  /// In en, this message translates to:
  /// **'Q4: You lose balance due to dizziness or lose consciousness.'**
  String get dfParqDizzinessSyncope;

  /// No description provided for @dfParqBoneJointProblem.
  ///
  /// In en, this message translates to:
  /// **'Q5: You have a bone or joint problem that could worsen with activity.'**
  String get dfParqBoneJointProblem;

  /// No description provided for @dfParqHypertensionMedication.
  ///
  /// In en, this message translates to:
  /// **'Q6: A doctor prescribes medication for your blood pressure or heart condition.'**
  String get dfParqHypertensionMedication;

  /// No description provided for @dfParqOtherMedicalReasons.
  ///
  /// In en, this message translates to:
  /// **'Q7: You know of any other medical reason why you should not exercise.'**
  String get dfParqOtherMedicalReasons;

  /// No description provided for @dfClinUncontrolledHypertension.
  ///
  /// In en, this message translates to:
  /// **'Uncontrolled hypertension'**
  String get dfClinUncontrolledHypertension;

  /// No description provided for @dfClinUnstableAngina.
  ///
  /// In en, this message translates to:
  /// **'Unstable angina'**
  String get dfClinUnstableAngina;

  /// No description provided for @dfClinRecentMi.
  ///
  /// In en, this message translates to:
  /// **'Recent heart attack (MI)'**
  String get dfClinRecentMi;

  /// No description provided for @dfClinUncontrolledArrhythmia.
  ///
  /// In en, this message translates to:
  /// **'Uncontrolled arrhythmia'**
  String get dfClinUncontrolledArrhythmia;

  /// No description provided for @dfClinSevereAorticStenosis.
  ///
  /// In en, this message translates to:
  /// **'Severe aortic stenosis'**
  String get dfClinSevereAorticStenosis;

  /// No description provided for @dfClinDecompensatedHeartFailure.
  ///
  /// In en, this message translates to:
  /// **'Decompensated heart failure'**
  String get dfClinDecompensatedHeartFailure;

  /// No description provided for @dfClinAcuteHernia.
  ///
  /// In en, this message translates to:
  /// **'Acute hernia'**
  String get dfClinAcuteHernia;

  /// No description provided for @dfClinSevereCopd.
  ///
  /// In en, this message translates to:
  /// **'Severe COPD'**
  String get dfClinSevereCopd;

  /// No description provided for @dfClinUncontrolledDiabetes.
  ///
  /// In en, this message translates to:
  /// **'Uncontrolled diabetes'**
  String get dfClinUncontrolledDiabetes;

  /// No description provided for @dfClinEpilepsy.
  ///
  /// In en, this message translates to:
  /// **'Epilepsy'**
  String get dfClinEpilepsy;

  /// No description provided for @dfClinOsteoporosis.
  ///
  /// In en, this message translates to:
  /// **'Osteoporosis'**
  String get dfClinOsteoporosis;

  /// No description provided for @dfClinGlaucomaRetinalRisk.
  ///
  /// In en, this message translates to:
  /// **'Glaucoma or retinal risk'**
  String get dfClinGlaucomaRetinalRisk;

  /// No description provided for @dfInjLumbarSpine.
  ///
  /// In en, this message translates to:
  /// **'Lower back (lumbar)'**
  String get dfInjLumbarSpine;

  /// No description provided for @dfInjCervicalSpine.
  ///
  /// In en, this message translates to:
  /// **'Neck (cervical)'**
  String get dfInjCervicalSpine;

  /// No description provided for @dfInjShoulder.
  ///
  /// In en, this message translates to:
  /// **'Shoulder'**
  String get dfInjShoulder;

  /// No description provided for @dfInjElbow.
  ///
  /// In en, this message translates to:
  /// **'Elbow'**
  String get dfInjElbow;

  /// No description provided for @dfInjWrist.
  ///
  /// In en, this message translates to:
  /// **'Wrist'**
  String get dfInjWrist;

  /// No description provided for @dfInjHip.
  ///
  /// In en, this message translates to:
  /// **'Hip'**
  String get dfInjHip;

  /// No description provided for @dfInjKnee.
  ///
  /// In en, this message translates to:
  /// **'Knee'**
  String get dfInjKnee;

  /// No description provided for @dfInjAnkle.
  ///
  /// In en, this message translates to:
  /// **'Ankle'**
  String get dfInjAnkle;

  /// No description provided for @dfEqBarbell.
  ///
  /// In en, this message translates to:
  /// **'Barbell'**
  String get dfEqBarbell;

  /// No description provided for @dfEqWeightPlates.
  ///
  /// In en, this message translates to:
  /// **'Weight plates'**
  String get dfEqWeightPlates;

  /// No description provided for @dfEqSquatRack.
  ///
  /// In en, this message translates to:
  /// **'Squat rack'**
  String get dfEqSquatRack;

  /// No description provided for @dfEqBenchFlat.
  ///
  /// In en, this message translates to:
  /// **'Flat bench'**
  String get dfEqBenchFlat;

  /// No description provided for @dfEqBenchAdjustable.
  ///
  /// In en, this message translates to:
  /// **'Adjustable bench'**
  String get dfEqBenchAdjustable;

  /// No description provided for @dfEqDumbbellsFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed dumbbells'**
  String get dfEqDumbbellsFixed;

  /// No description provided for @dfEqDumbbellsAdjustable.
  ///
  /// In en, this message translates to:
  /// **'Adjustable dumbbells'**
  String get dfEqDumbbellsAdjustable;

  /// No description provided for @dfEqKettlebell.
  ///
  /// In en, this message translates to:
  /// **'Kettlebell'**
  String get dfEqKettlebell;

  /// No description provided for @dfEqPullUpBar.
  ///
  /// In en, this message translates to:
  /// **'Pull-up bar'**
  String get dfEqPullUpBar;

  /// No description provided for @dfEqDipStation.
  ///
  /// In en, this message translates to:
  /// **'Dip station'**
  String get dfEqDipStation;

  /// No description provided for @dfEqCableStation.
  ///
  /// In en, this message translates to:
  /// **'Cable station'**
  String get dfEqCableStation;

  /// No description provided for @dfEqLatPulldownMachine.
  ///
  /// In en, this message translates to:
  /// **'Lat pulldown machine'**
  String get dfEqLatPulldownMachine;

  /// No description provided for @dfEqLegPress.
  ///
  /// In en, this message translates to:
  /// **'Leg press'**
  String get dfEqLegPress;

  /// No description provided for @dfEqLegCurlExtension.
  ///
  /// In en, this message translates to:
  /// **'Leg curl / extension'**
  String get dfEqLegCurlExtension;

  /// No description provided for @dfEqOtherMachine.
  ///
  /// In en, this message translates to:
  /// **'Other gym machine'**
  String get dfEqOtherMachine;

  /// No description provided for @dfEqResistanceBand.
  ///
  /// In en, this message translates to:
  /// **'Resistance band'**
  String get dfEqResistanceBand;

  /// No description provided for @dfEqMedicineBall.
  ///
  /// In en, this message translates to:
  /// **'Medicine ball'**
  String get dfEqMedicineBall;

  /// No description provided for @dfEqPlyoBox.
  ///
  /// In en, this message translates to:
  /// **'Plyo box'**
  String get dfEqPlyoBox;

  /// No description provided for @dfEqSled.
  ///
  /// In en, this message translates to:
  /// **'Sled'**
  String get dfEqSled;

  /// No description provided for @dfEqTreadmill.
  ///
  /// In en, this message translates to:
  /// **'Treadmill'**
  String get dfEqTreadmill;

  /// No description provided for @dfEqStationaryBike.
  ///
  /// In en, this message translates to:
  /// **'Stationary bike'**
  String get dfEqStationaryBike;

  /// No description provided for @dfEqRower.
  ///
  /// In en, this message translates to:
  /// **'Rowing machine'**
  String get dfEqRower;

  /// No description provided for @dfEqElliptical.
  ///
  /// In en, this message translates to:
  /// **'Elliptical'**
  String get dfEqElliptical;

  /// No description provided for @dfEqJumpRope.
  ///
  /// In en, this message translates to:
  /// **'Jump rope'**
  String get dfEqJumpRope;

  /// No description provided for @dfEqMat.
  ///
  /// In en, this message translates to:
  /// **'Exercise mat'**
  String get dfEqMat;

  /// No description provided for @dfEqFoamRoller.
  ///
  /// In en, this message translates to:
  /// **'Foam roller'**
  String get dfEqFoamRoller;

  /// No description provided for @dfEqChair.
  ///
  /// In en, this message translates to:
  /// **'Chair'**
  String get dfEqChair;

  /// No description provided for @dfEqYogaBlock.
  ///
  /// In en, this message translates to:
  /// **'Yoga block'**
  String get dfEqYogaBlock;

  /// No description provided for @dfEqYogaStrap.
  ///
  /// In en, this message translates to:
  /// **'Yoga strap'**
  String get dfEqYogaStrap;

  /// No description provided for @dfEqPool.
  ///
  /// In en, this message translates to:
  /// **'Swimming pool'**
  String get dfEqPool;

  /// No description provided for @dfEqKickboard.
  ///
  /// In en, this message translates to:
  /// **'Kickboard'**
  String get dfEqKickboard;

  /// No description provided for @dfEqPullBuoy.
  ///
  /// In en, this message translates to:
  /// **'Pull buoy'**
  String get dfEqPullBuoy;

  /// No description provided for @dfEqSwimFins.
  ///
  /// In en, this message translates to:
  /// **'Swim fins'**
  String get dfEqSwimFins;

  /// No description provided for @dfEqSwimPaddles.
  ///
  /// In en, this message translates to:
  /// **'Swim paddles'**
  String get dfEqSwimPaddles;

  /// No description provided for @dfEqSkates.
  ///
  /// In en, this message translates to:
  /// **'Skates'**
  String get dfEqSkates;

  /// No description provided for @dfEqCones.
  ///
  /// In en, this message translates to:
  /// **'Cones'**
  String get dfEqCones;

  /// No description provided for @dfGoalLosingWeight.
  ///
  /// In en, this message translates to:
  /// **'Losing weight'**
  String get dfGoalLosingWeight;

  /// No description provided for @dfGoalBurningBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Burning body fat'**
  String get dfGoalBurningBodyFat;

  /// No description provided for @dfGoalReducingBodyFatPct.
  ///
  /// In en, this message translates to:
  /// **'Reducing body fat percentage'**
  String get dfGoalReducingBodyFatPct;

  /// No description provided for @dfGoalGainingMuscleMass.
  ///
  /// In en, this message translates to:
  /// **'Gaining muscle mass'**
  String get dfGoalGainingMuscleMass;

  /// No description provided for @dfGoalIncreasingStrength.
  ///
  /// In en, this message translates to:
  /// **'Increasing strength'**
  String get dfGoalIncreasingStrength;

  /// No description provided for @dfGoalToningBody.
  ///
  /// In en, this message translates to:
  /// **'Toning the body'**
  String get dfGoalToningBody;

  /// No description provided for @dfGoalImprovingPosture.
  ///
  /// In en, this message translates to:
  /// **'Improving posture'**
  String get dfGoalImprovingPosture;

  /// No description provided for @dfGoalImprovingBalance.
  ///
  /// In en, this message translates to:
  /// **'Improving balance'**
  String get dfGoalImprovingBalance;

  /// No description provided for @dfGoalImprovingCoordination.
  ///
  /// In en, this message translates to:
  /// **'Improving coordination'**
  String get dfGoalImprovingCoordination;

  /// No description provided for @dfGoalIncreasingSpeed.
  ///
  /// In en, this message translates to:
  /// **'Increasing speed'**
  String get dfGoalIncreasingSpeed;

  /// No description provided for @dfGoalImprovingAgility.
  ///
  /// In en, this message translates to:
  /// **'Improving agility'**
  String get dfGoalImprovingAgility;

  /// No description provided for @dfGoalImprovingMuscularEndurance.
  ///
  /// In en, this message translates to:
  /// **'Improving muscular endurance'**
  String get dfGoalImprovingMuscularEndurance;

  /// No description provided for @dfGoalEnhancingAthleticPerformance.
  ///
  /// In en, this message translates to:
  /// **'Enhancing athletic performance'**
  String get dfGoalEnhancingAthleticPerformance;

  /// No description provided for @dfGoalIncreasingEnergyVitality.
  ///
  /// In en, this message translates to:
  /// **'Increasing energy and vitality'**
  String get dfGoalIncreasingEnergyVitality;

  /// No description provided for @dfGoalImprovingDailyActivities.
  ///
  /// In en, this message translates to:
  /// **'Improving performance in daily activities'**
  String get dfGoalImprovingDailyActivities;

  /// No description provided for @dfGoalImprovingCardioEndurance.
  ///
  /// In en, this message translates to:
  /// **'Improving cardiovascular endurance'**
  String get dfGoalImprovingCardioEndurance;

  /// No description provided for @dfGoalImprovingCardioHealth.
  ///
  /// In en, this message translates to:
  /// **'Improving cardiovascular health'**
  String get dfGoalImprovingCardioHealth;

  /// No description provided for @dfGoalStrengtheningBones.
  ///
  /// In en, this message translates to:
  /// **'Strengthening bones'**
  String get dfGoalStrengtheningBones;

  /// No description provided for @dfGoalStrengtheningJoints.
  ///
  /// In en, this message translates to:
  /// **'Strengthening joints'**
  String get dfGoalStrengtheningJoints;

  /// No description provided for @dfGoalHealthyWeightGain.
  ///
  /// In en, this message translates to:
  /// **'Increasing body weight in a healthy way'**
  String get dfGoalHealthyWeightGain;

  /// No description provided for @dfGoalImprovingBodyComposition.
  ///
  /// In en, this message translates to:
  /// **'Improving body composition'**
  String get dfGoalImprovingBodyComposition;

  /// No description provided for @dfGoalMaintainingHealthyWeight.
  ///
  /// In en, this message translates to:
  /// **'Maintaining a healthy weight'**
  String get dfGoalMaintainingHealthyWeight;

  /// No description provided for @dfGoalOverallPhysicalFitness.
  ///
  /// In en, this message translates to:
  /// **'Improving overall physical fitness'**
  String get dfGoalOverallPhysicalFitness;

  /// No description provided for @dfGoalIncreasingFlexibility.
  ///
  /// In en, this message translates to:
  /// **'Increasing flexibility'**
  String get dfGoalIncreasingFlexibility;

  /// No description provided for @dfGoalImprovingJointMobility.
  ///
  /// In en, this message translates to:
  /// **'Improving joint mobility'**
  String get dfGoalImprovingJointMobility;

  /// No description provided for @dfGoalImprovingSleepQuality.
  ///
  /// In en, this message translates to:
  /// **'Improving sleep quality'**
  String get dfGoalImprovingSleepQuality;

  /// No description provided for @dfGoalReducingStressAnxiety.
  ///
  /// In en, this message translates to:
  /// **'Reducing stress and anxiety'**
  String get dfGoalReducingStressAnxiety;

  /// No description provided for @dfGoalRegainingPhysicalFitness.
  ///
  /// In en, this message translates to:
  /// **'Regaining physical fitness'**
  String get dfGoalRegainingPhysicalFitness;

  /// No description provided for @dfGoalPreventingInjuries.
  ///
  /// In en, this message translates to:
  /// **'Preventing injuries'**
  String get dfGoalPreventingInjuries;

  /// No description provided for @dfGoalRehabAfterInjury.
  ///
  /// In en, this message translates to:
  /// **'Rehabilitating after an injury'**
  String get dfGoalRehabAfterInjury;

  /// No description provided for @dfGoalImprovingMetabolicHealth.
  ///
  /// In en, this message translates to:
  /// **'Improving metabolic health'**
  String get dfGoalImprovingMetabolicHealth;

  /// No description provided for @dfGoalIncreasingAerobicCapacity.
  ///
  /// In en, this message translates to:
  /// **'Increasing aerobic capacity'**
  String get dfGoalIncreasingAerobicCapacity;

  /// No description provided for @dfGoalIncreasingMuscularPower.
  ///
  /// In en, this message translates to:
  /// **'Increasing muscular power'**
  String get dfGoalIncreasingMuscularPower;

  /// No description provided for @dfGoalCoreStabilityStrength.
  ///
  /// In en, this message translates to:
  /// **'Improving core stability and strength'**
  String get dfGoalCoreStabilityStrength;

  /// No description provided for @dfGoalCorrectingImbalances.
  ///
  /// In en, this message translates to:
  /// **'Correcting muscle imbalances and movement dysfunctions'**
  String get dfGoalCorrectingImbalances;

  /// No description provided for @dfGoalReducingFallRisk.
  ///
  /// In en, this message translates to:
  /// **'Reducing fall risk'**
  String get dfGoalReducingFallRisk;

  /// No description provided for @dfGoalReducingSedentary.
  ///
  /// In en, this message translates to:
  /// **'Reducing sedentary behavior'**
  String get dfGoalReducingSedentary;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weightKg;

  /// No description provided for @heightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get heightCm;

  /// No description provided for @bmi.
  ///
  /// In en, this message translates to:
  /// **'Body Mass Index (BMI)'**
  String get bmi;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get profileSaved;

  /// No description provided for @invalidWeightError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid weight in kg'**
  String get invalidWeightError;

  /// No description provided for @invalidHeightError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid height in cm'**
  String get invalidHeightError;

  /// No description provided for @dfGoalAchievementLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal Achievement'**
  String get dfGoalAchievementLabel;

  /// No description provided for @dfLevelAdvancementLabel.
  ///
  /// In en, this message translates to:
  /// **'Level Advancement'**
  String get dfLevelAdvancementLabel;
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
