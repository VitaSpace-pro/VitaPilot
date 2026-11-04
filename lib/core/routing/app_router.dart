import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/ui/core/main_scaffold.dart';
import 'package:vita_pilot/ui/core/placeholder_screen.dart';
import 'package:vita_pilot/ui/core/viewmodels/navigation_viewmodel.dart';
import 'package:vita_pilot/ui/core/settings_screen.dart';
import 'package:vita_pilot/ui/core/notifications_screen.dart';
import 'package:vita_pilot/ui/core/add_new_program_screen.dart';
// DISABLED: placeholder screen replaced by PurchaseFitnessProgramsScreen.
// import 'package:vita_pilot/ui/core/acquire_programs_screen.dart';
import 'package:vita_pilot/ui/core/privacy_policy_screen.dart';
import 'package:vita_pilot/ui/core/terms_screen.dart';
import 'package:vita_pilot/ui/core/submit_suggestions_screen.dart';
import 'package:vita_pilot/ui/core/edit_profile_screen.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/domain/models/exercise_prescription.dart';
import 'package:vita_pilot/ui/core/onboarding/onboarding_screen.dart';
import 'package:vita_pilot/ui/core/downloaded_content_screen.dart';

// Generic Containers
import 'package:vita_pilot/ui/shared/dashboard_container.dart';
import 'package:vita_pilot/ui/shared/practices_container.dart';
import 'package:vita_pilot/ui/shared/progress_container.dart';

// Vita-Mental Specific Containers
import 'package:vita_pilot/ui/vita_mental/vita_mental_dashboard.dart';
import 'package:vita_pilot/ui/vita_mental/vita_mental_teachings.dart';
import 'package:vita_pilot/ui/vita_mental/vita_mental_practices.dart';
import 'package:vita_pilot/ui/vita_mental/vita_mental_progress.dart';

// Vita-Fitness Specific Containers
import 'package:vita_pilot/ui/vita_fitness/vita_fitness_dashboard.dart';
import 'package:vita_pilot/ui/vita_fitness/vita_fitness_practices.dart';
import 'package:vita_pilot/ui/vita_fitness/vita_fitness_progress.dart';
import 'package:vita_pilot/ui/vita_fitness/vita_fitness_exercise_execution.dart';
import 'package:vita_pilot/ui/vita_fitness/screens/purchase_fitness_programs_screen.dart';
import 'package:vita_pilot/ui/vita_fitness/screens/single_exercise_execution_screen.dart';
import 'package:vita_pilot/ui/vita_fitness/screens/rest_logger_screen.dart';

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
            if (dimId == 1) return const VitaMentalDashboard();
            if (dimId == 2) return const VitaFitnessDashboard();
            return const DashboardContainer();
          },
        ),
        GoRoute(
          path: '/teachings',
          builder: (context, state) {
            final dimId = context.watch<NavigationViewModel>().currentDimension.id;
            return dimId == 1 ? const VitaMentalTeachings() : PlaceholderScreen(title: AppLocalizations.of(context)!.teachingsNotAvailable);
          },
        ),
        GoRoute(
          path: '/practices',
          builder: (context, state) {
            final dimId = context.watch<NavigationViewModel>().currentDimension.id;
            if (dimId == 1) return const VitaMentalPractices();
            if (dimId == 2) return const VitaFitnessPractices();
            return const PracticesContainer();
          },
        ),
        GoRoute(
          path: '/progress',
          builder: (context, state) {
            final dimId = context.watch<NavigationViewModel>().currentDimension.id;
            if (dimId == 1) return const VitaMentalProgress();
            if (dimId == 2) return const VitaFitnessProgress();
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
        return VitaFitnessExerciseExecution(payload: payload);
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
        final payload = state.extra as ExercisePrescription;
        return SingleExerciseExecutionScreen(exercise: payload);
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
