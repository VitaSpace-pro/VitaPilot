import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/date_format_helpers.dart';

class DownloadedContentScreen extends StatefulWidget {
  const DownloadedContentScreen({super.key});

  @override
  State<DownloadedContentScreen> createState() => _DownloadedContentScreenState();
}

class _DownloadedContentScreenState extends State<DownloadedContentScreen> {
  List<Map<String, dynamic>> _myPrograms = [];
  Map<String, Map<String, dynamic>> _programsContent = {};
  List<Map<String, dynamic>> _myTrainingPlans = [];
  Map<String, Map<String, dynamic>> _trainingPlansContent = {};
  List<Map<String, dynamic>> _myWorkouts = [];
  Map<String, Map<String, dynamic>> _workoutsContent = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  static const Set<String> _fitnessProgramItemTypes = {
    'catalog_fitness_programs',
    'fitness_programs',
    'cat_fit_programs',
  };

  bool _isFitnessProgram(Map<String, dynamic> program) {
    final itemType = program['item_type']?.toString().trim().toLowerCase();
    if (itemType != null && itemType.isNotEmpty) {
      return _fitnessProgramItemTypes.contains(itemType);
    }
    if (program.containsKey('workout_id') || program.containsKey('training_plan_id')) {
      return false;
    }
    final dimension = program['dimension']?.toString().trim().toLowerCase();
    return dimension == 'fitness' ||
        program.containsKey('fitness_program_id') ||
        program.containsKey('program_name');
  }

  Map<String, dynamic> _projectProgramSummary(Map<String, dynamic> raw) {
    final programId = raw['fitness_program_id'] ?? raw['id'];
    return {
      'id': raw['id'] ?? programId,
      'fitness_program_id': programId,
      'dimension': raw['dimension'] ?? 'fitness',
      'dimension_id': raw['dimension_id'] ?? 2,
      'program_name': raw['program_name'] ?? raw['title'] ?? raw['name'],
      'summary': raw['summary'],
      'training_modalities': raw['training_modalities'] ?? raw['sports_disciplines'] ?? const <String>[],
      'difficulty_level': raw['difficulty_level'],
      'primary_goals': raw['primary_goals'] ?? const <String>[],
      'execution_status': raw['execution_status'],
      'acquisition_type': raw['acquisition_type'],
      'start_date': normalizeDateYmd(raw['start_date']),
      'duration_weeks_min': raw['duration_weeks_min'],
      'final_date': normalizeDateYmd(raw['final_date']),
    };
  }

  Map<String, dynamic> _projectTrainingPlanSummary(Map<String, dynamic> raw) =>
      LocalStorageService.buildTrainingPlanBoxRecord(raw);

  Map<String, dynamic> _projectWorkoutSummary(Map<String, dynamic> raw) =>
      LocalStorageService.buildWorkoutBoxRecord(raw);

  Future<void> _loadContent() async {
    final storage = context.read<LocalStorageService>();

    // 1. Fitness Programs — strictly from my_programs_box & program_<id>_box
    final rawPrograms = storage.getMyPrograms().where(_isFitnessProgram).toList();
    final programs = rawPrograms.map(_projectProgramSummary).toList();
    final Map<String, Map<String, dynamic>> programsContent = {};
    for (final program in rawPrograms) {
      final rawId = program['fitness_program_id'] ?? program['id'];
      final id = rawId?.toString();
      if (id == null || id.isEmpty) continue;
      final content = await storage.getProgramContent(id);
      if (content != null && content.isNotEmpty) {
        programsContent[id] = content;
      }
    }

    // 2. Training Plans — strictly from my_trainingplans_box & trainingplan_<id>_box
    final rawTrainingPlans = storage.getMyTrainingPlans();
    final trainingPlans = rawTrainingPlans.map(_projectTrainingPlanSummary).toList();
    final Map<String, Map<String, dynamic>> trainingPlansContent = {};
    for (final plan in rawTrainingPlans) {
      final rawId = plan['training_plan_id'] ?? plan['id'];
      final id = rawId?.toString();
      if (id == null || id.isEmpty) continue;
      final parsedId = int.tryParse(id);
      if (parsedId != null) {
        final bundle =
            storage.getStandaloneTrainingPlan(parsedId) ??
            await storage.getTrainingPlanContent(parsedId);
        if (bundle != null && bundle.isNotEmpty) {
          trainingPlansContent[id] = bundle;
        }
      }
    }

    // 3. Workouts — strictly from my_workouts_box & workout_<id>_box
    final rawWorkouts = storage.getMyWorkouts();
    final Map<String, Map<String, dynamic>> workoutsContent = {};
    final List<Map<String, dynamic>> workouts = [];
    for (final workout in rawWorkouts) {
      final rawId = workout['workout_id'] ?? workout['id'];
      final id = rawId?.toString();
      Map<String, dynamic>? bundle;
      if (id != null && id.isNotEmpty) {
        final parsedId = int.tryParse(id);
        if (parsedId != null) {
          bundle =
              storage.getSampleWorkout(parsedId) ??
              await storage.getWorkoutContent(parsedId);
          if (bundle != null && bundle.isNotEmpty) {
            workoutsContent[id] = bundle;
          }
        }
      }
      final hydrated = Map<String, dynamic>.from(workout);
      if (hydrated['estimated_duration_minutes'] == null && bundle != null) {
        final bundleWorkout = bundle['workout'];
        if (bundleWorkout is Map) {
          hydrated['estimated_duration_minutes'] =
              bundleWorkout['estimated_duration_minutes'];
        }
      }
      workouts.add(_projectWorkoutSummary(hydrated));
    }

    if (mounted) {
      setState(() {
        _myPrograms = programs;
        _programsContent = programsContent;
        _myTrainingPlans = trainingPlans;
        _trainingPlansContent = trainingPlansContent;
        _myWorkouts = workouts;
        _workoutsContent = workoutsContent;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.viewDownloadedPrograms)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.viewDownloadedPrograms),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DownloadedEntitySection(
              summaryTitle: l10n.downloadedProgramsSummary,
              emptySummaryMessage: l10n.noDownloadedPrograms,
              detailsTitle: l10n.programContentDetails,
              emptyDetailsMessage: l10n.noProgramContentFound,
              summaries: _myPrograms,
              detailsMap: _programsContent,
            ),
            const SizedBox(height: 24),
            _DownloadedEntitySection(
              summaryTitle: l10n.downloadedTrainingPlanSummary,
              emptySummaryMessage: l10n.noDownloadedTrainingPlans,
              detailsTitle: l10n.trainingPlanContentDetails,
              emptyDetailsMessage: l10n.noTrainingPlanContentFound,
              summaries: _myTrainingPlans,
              detailsMap: _trainingPlansContent,
            ),
            const SizedBox(height: 24),
            _DownloadedEntitySection(
              summaryTitle: l10n.downloadedWorkoutSummary,
              emptySummaryMessage: l10n.noDownloadedWorkouts,
              detailsTitle: l10n.workoutContentDetails,
              emptyDetailsMessage: l10n.noWorkoutContentFound,
              summaries: _myWorkouts,
              detailsMap: _workoutsContent,
            ),
          ],
        ),
      ),
    );
  }
}

class _DownloadedEntitySection extends StatelessWidget {
  final String summaryTitle;
  final String emptySummaryMessage;
  final String detailsTitle;
  final String emptyDetailsMessage;
  final List<Map<String, dynamic>> summaries;
  final Map<String, Map<String, dynamic>> detailsMap;

  const _DownloadedEntitySection({
    required this.summaryTitle,
    required this.emptySummaryMessage,
    required this.detailsTitle,
    required this.emptyDetailsMessage,
    required this.summaries,
    required this.detailsMap,
  });

  String _formatJson(dynamic value) {
    try {
      return const JsonEncoder.withIndent('  ').convert(value);
    } catch (_) {
      return value.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        );
    final bodyStyle = Theme.of(context).textTheme.bodyMedium;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(summaryTitle, style: titleStyle),
        const SizedBox(height: 8),
        if (summaries.isEmpty)
          Card(
            margin: const EdgeInsets.symmetric(vertical: 4.0),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(emptySummaryMessage, style: bodyStyle),
            ),
          )
        else
          for (final item in summaries)
            Card(
              margin: const EdgeInsets.symmetric(vertical: 4.0),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SelectableText(
                  _formatJson(item),
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
                ),
              ),
            ),
        const SizedBox(height: 16),
        Text(detailsTitle, style: titleStyle),
        const SizedBox(height: 8),
        if (detailsMap.isEmpty)
          Card(
            margin: const EdgeInsets.symmetric(vertical: 4.0),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(emptyDetailsMessage, style: bodyStyle),
            ),
          )
        else
          for (final entry in detailsMap.entries)
            Card(
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ID: ${entry.key}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Divider(),
                    SelectableText(
                      _formatJson(entry.value),
                      style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}
