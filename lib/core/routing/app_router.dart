import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:life_system/ui/core/main_scaffold.dart';
import 'package:life_system/ui/core/placeholder_screen.dart';
import 'package:life_system/ui/core/viewmodels/navigation_viewmodel.dart';
import 'package:life_system/ui/core/settings_screen.dart';
import 'package:life_system/ui/core/notifications_screen.dart';
import 'package:life_system/ui/core/add_new_program_screen.dart';
// DISABLED: placeholder screen replaced by PurchaseFitnessProgramsScreen.
// import 'package:life_system/ui/core/acquire_programs_screen.dart';
import 'package:life_system/ui/core/privacy_policy_screen.dart';
import 'package:life_system/ui/core/terms_screen.dart';
import 'package:life_system/ui/core/submit_suggestions_screen.dart';
import 'package:life_system/ui/core/edit_profile_screen.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/domain/models/exercise_execution_payload.dart';
import 'package:life_system/domain/models/program_details_payload.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/ui/core/onboarding/onboarding_screen.dart';
import 'package:life_system/ui/core/downloaded_content_screen.dart';

// Generic Containers
import 'package:life_system/ui/shared/dashboard_container.dart';
import 'package:life_system/ui/shared/practices_container.dart';
import 'package:life_system/ui/shared/progress_container.dart';

// Mental Specific Containers
import 'package:life_system/ui/mental/mental_dashboard.dart';
import 'package:life_system/ui/mental/mental_teachings.dart';
import 'package:life_system/ui/mental/mental_practices.dart';
import 'package:life_system/ui/mental/mental_progress.dart';

// Fitness Specific Containers
import 'package:life_system/ui/fitness/fitness_dashboard.dart';
import 'package:life_system/ui/fitness/fitness_practices.dart';
import 'package:life_system/ui/fitness/fitness_progress.dart';
// import 'package:life_system/ui/fitness/fitness_exercise_execution.dart'; // preserved for future testing
import 'package:life_system/ui/fitness/screens/purchase_fitness_programs_screen.dart';
// import 'package:life_system/ui/fitness/screens/single_exercise_execution_screen.dart'; // preserved for future testing
import 'package:life_system/ui/fitness/screens/program_details_screen.dart';
import 'package:life_system/ui/fitness/screens/workout_preparation_details.dart';
import 'package:life_system/ui/fitness/screens/active_exercise.dart';
import 'package:life_system/ui/fitness/screens/rest_logger_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/onboarding', // App starts with "Activate Your Program" screen
  redirect: (context, state) {
    // TEMPORARY: Disabled onboarding redirect logic so you can test freely
    return null;
  },
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => MainScaffold(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) {
            final dimId = context.watch<NavigationViewModel>().currentDimension.id;
            if (dimId == 1) return const MentalDashboard();
            if (dimId == 2) return const FitnessDashboard();
            return const DashboardContainer();
          },
        ),
        GoRoute(
          path: '/teachings',
          builder: (context, state) {
            final dimId = context.watch<NavigationViewModel>().currentDimension.id;
            return dimId == 1 ? const MentalTeachings() : PlaceholderScreen(title: AppLocalizations.of(context)!.teachingsNotAvailable);
          },
        ),
        GoRoute(
          path: '/practices',
          builder: (context, state) {
            final dimId = context.watch<NavigationViewModel>().currentDimension.id;
            if (dimId == 1) return const MentalPractices();
            if (dimId == 2) return const FitnessPractices();
            return const PracticesContainer();
          },
        ),
        GoRoute(
          path: '/progress',
          builder: (context, state) {
            final dimId = context.watch<NavigationViewModel>().currentDimension.id;
            if (dimId == 1) return const MentalProgress();
            if (dimId == 2) return const FitnessProgress();
            return const ProgressContainer();
          },
        ),
      ],
    ),
    GoRoute(
      path: '/onboarding',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/downloaded_content',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const DownloadedContentScreen(),
    ),
    GoRoute(
      path: '/settings',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/notifications',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: '/add_new_program',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const AddNewProgramScreen(),
    ),
    // DISABLED: placeholder route; the lateral menu now opens
    // '/purchase_fitness_programs'.
    // GoRoute(
    //   path: '/acquire_programs',
    //   parentNavigatorKey: _rootNavigatorKey,
    //   builder: (context, state) => const AcquireProgramsScreen(),
    // ),
    GoRoute(
      path: '/privacy',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const PrivacyPolicyScreen(),
    ),
    GoRoute(
      path: '/terms',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const TermsScreen(),
    ),
    GoRoute(
      path: '/submit_suggestions',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const SubmitSuggestionsScreen(),
    ),
    GoRoute(
      path: '/edit_profile',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const EditProfileScreen(),
    ),
    GoRoute(
      path: '/exercise_execution',
      parentNavigatorKey: _rootNavigatorKey, // Full screen for exercise execution
      builder: (context, state) {
        final payload = state.extra;
        // Legacy screen call preserved in comments per requirement:
        // return FitnessExerciseExecution(payload: payload);
        if (payload is ProgramDetailsPayload || payload is UserTrainingPlan) {
          return ProgramDetailsScreen(payload: payload);
        }
        return WorkoutPreparationDetails(payload: payload);
      },
    ),
    GoRoute(
      path: '/purchase_fitness_programs',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const PurchaseFitnessProgramsScreen(),
    ),
    GoRoute(
      path: '/single_exercise_execution',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final extra = state.extra;
        if (extra is ExerciseExecutionPayload) {
          // Legacy screen call preserved in comments per requirement:
          // return SingleExerciseExecutionScreen(payload: extra);
          return ActiveExercise(payload: extra);
        } else if (extra is Map) {
          final exercises = (extra['exercises'] as List?)?.cast<ExerciseExecutionPayload>() ?? [];
          final initialIndex = (extra['initialIndex'] as int?) ?? 0;
          // Legacy screen call preserved in comments per requirement:
          // return SingleExerciseExecutionScreen(
          //   exercises: exercises,
          //   initialIndex: initialIndex,
          // );
          return ActiveExercise(
            exercises: exercises,
            initialIndex: initialIndex,
          );
        }
        return const Scaffold(body: Center(child: Text('Invalid Exercise')));
      },
    ),
    GoRoute(
      path: '/rest_logger',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final Map<String, dynamic> extra = state.extra as Map<String, dynamic>;
        return RestLoggerScreen(
          moduleId: extra['moduleId'].toString(),
          programId: extra['programId'].toString(),
        );
      },
    ),
  ],
);
