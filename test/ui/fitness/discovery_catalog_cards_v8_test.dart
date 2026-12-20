import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/widgets/discovery_catalog_cards.dart';

Widget _wrapWithApp(Widget child) {
  return MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  group('v8 Discovery RPC Deserialization', () {
    test(
      'CatalogFitnessProgram should parse all 5 appended v8 RPC columns and handle nulls',
      () {
        final full = CatalogFitnessProgram.fromJson({
          'fitness_program_id': 101,
          'program_name': 'Strength Foundations',
          'summary': 'Build total-body strength',
          'difficulty_level': 'beginner',
          'match_score': 3,
          'commercial_pitch': 'Transform your strength in 8 weeks',
          'goal_achievement_summary': 'Hit +20% compound lift strength',
          'level_advancement_summary': 'Advance to Intermediate after Week 8',
          'equipment_optional': '{resistance_bands,foam_roller}',
          'category_id': 7,
        });

        expect(full.commercialPitch, 'Transform your strength in 8 weeks');
        expect(full.goalAchievementSummary, 'Hit +20% compound lift strength');
        expect(
          full.levelAdvancementSummary,
          'Advance to Intermediate after Week 8',
        );
        expect(full.equipmentOptional, ['resistance_bands', 'foam_roller']);
        expect(full.categoryId, 7);

        final withNulls = CatalogFitnessProgram.fromJson({
          'fitness_program_id': 102,
          'program_name': 'Minimal Program',
          'commercial_pitch': null,
          'goal_achievement_summary': null,
          'level_advancement_summary': null,
          'equipment_optional': null,
          'category_id': null,
        });

        expect(withNulls.commercialPitch, '');
        expect(withNulls.goalAchievementSummary, isNull);
        expect(withNulls.levelAdvancementSummary, isNull);
        expect(withNulls.equipmentOptional, isEmpty);
        expect(withNulls.categoryId, isNull);
      },
    );

    test(
      'UserTrainingPlan should parse all 5 appended v8 RPC columns and handle nulls',
      () {
        final full = UserTrainingPlan.fromJson({
          'training_plan_id': 201,
          'plan_name': 'Upper/Lower Split',
          'summary': '4-day hypertrophy plan',
          'difficulty_level': 'intermediate',
          'split_type': 'upper_lower',
          'match_score': 4,
          'commercial_pitch': 'Sculpt balanced muscle in 4 days/week',
          'goal_achievement_summary': 'Add measurable upper/lower volume',
          'level_advancement_summary': 'Progress to Advanced split',
          'equipment_optional': ['dip_belt', 'lifting_straps'],
          'category_id': 12,
        });

        expect(full.commercialPitch, 'Sculpt balanced muscle in 4 days/week');
        expect(full.goalAchievementSummary, 'Add measurable upper/lower volume');
        expect(full.levelAdvancementSummary, 'Progress to Advanced split');
        expect(full.equipmentOptional, ['dip_belt', 'lifting_straps']);
        expect(full.categoryId, 12);
      },
    );

    test(
      'UserWorkout should parse appended equipment_optional from v8 RPC',
      () {
        final workout = UserWorkout.fromJson({
          'workout_id': 301,
          'workout_name': 'Quick Core Blast',
          'match_score': 2,
          'equipment_optional': '{yoga_mat,ab_wheel}',
        });

        expect(workout.equipmentOptional, ['yoga_mat', 'ab_wheel']);
      },
    );
  });

  group('DiscoveryProgramCard', () {
    testWidgets(
      'should display commercial_pitch, goal_achievement_summary, and level_advancement_summary when present',
      (tester) async {
        const program = CatalogFitnessProgram(
          fitnessProgramId: 1,
          programName: 'Core Strength',
          summary: 'Base summary text',
          commercialPitch: 'Build a rock-solid core fast',
          goalAchievementSummary: 'Hold a 2-minute plank cleanly',
          levelAdvancementSummary: 'Unlock Intermediate Core track',
        );

        await tester.pumpWidget(
          _wrapWithApp(
            DiscoveryProgramCard(program: program, onRedeem: () {}),
          ),
        );

        expect(find.text('Build a rock-solid core fast'), findsOneWidget);
        expect(find.text('Base summary text'), findsOneWidget);
        expect(
          find.text('Goal Achievement: Hold a 2-minute plank cleanly'),
          findsOneWidget,
        );
        expect(
          find.text('Level Advancement: Unlock Intermediate Core track'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'should omit commercial_pitch, goal_achievement_summary, and level_advancement_summary when null or empty',
      (tester) async {
        const program = CatalogFitnessProgram(
          fitnessProgramId: 2,
          programName: 'Basic Mobility',
          summary: '',
          commercialPitch: '',
          goalAchievementSummary: null,
          levelAdvancementSummary: '   ',
        );

        await tester.pumpWidget(
          _wrapWithApp(
            DiscoveryProgramCard(program: program, onRedeem: () {}),
          ),
        );

        expect(find.textContaining('Goal Achievement'), findsNothing);
        expect(find.textContaining('Level Advancement'), findsNothing);
      },
    );
  });

  group('DiscoveryTrainingPlanCard', () {
    testWidgets(
      'should display commercial_pitch, goal_achievement_summary, and level_advancement_summary when present',
      (tester) async {
        const plan = UserTrainingPlan(
          trainingPlanId: 10,
          planName: 'PPL 6-Day',
          summary: 'Push Pull Legs structure',
          difficultyLevel: 'advanced',
          splitType: 'ppl',
          commercialPitch: 'Maximize hypertrophy with 6 targeted sessions',
          goalAchievementSummary: 'Track weekly progressive overload',
          levelAdvancementSummary: 'Graduate to Master specialization',
        );

        await tester.pumpWidget(
          _wrapWithApp(
            DiscoveryTrainingPlanCard(plan: plan, onRedeem: () {}),
          ),
        );

        expect(
          find.text('Maximize hypertrophy with 6 targeted sessions'),
          findsOneWidget,
        );
        expect(find.text('Push Pull Legs structure'), findsOneWidget);
        expect(
          find.text('Goal Achievement: Track weekly progressive overload'),
          findsOneWidget,
        );
        expect(
          find.text('Level Advancement: Graduate to Master specialization'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'should omit v8 summary labels when null or empty',
      (tester) async {
        const plan = UserTrainingPlan(
          trainingPlanId: 11,
          planName: 'Simple Plan',
          summary: '',
          difficultyLevel: 'beginner',
          splitType: 'full_body',
          commercialPitch: '',
          goalAchievementSummary: '',
          levelAdvancementSummary: null,
        );

        await tester.pumpWidget(
          _wrapWithApp(
            DiscoveryTrainingPlanCard(plan: plan, onRedeem: () {}),
          ),
        );

        expect(find.textContaining('Goal Achievement'), findsNothing);
        expect(find.textContaining('Level Advancement'), findsNothing);
      },
    );
  });
}
