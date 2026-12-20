import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/exercise_execution_payload.dart';
import 'package:life_system/domain/models/program_details_payload.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
// import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';

class FitnessExerciseExecution extends StatefulWidget {
  final Object? payload;

  const FitnessExerciseExecution({super.key, this.payload});

  @override
  State<FitnessExerciseExecution> createState() => _FitnessExerciseExecutionState();
}

class _FitnessExerciseExecutionState extends State<FitnessExerciseExecution> {
  List<ExerciseExecutionPayload> _v3Exercises = [];
  List<UserWorkout> _planWorkouts = [];
  bool _isLoadingV3 = false;
  int _selectedPhaseIndex = 0;
  double _userWeightKg = 70.0;

  @override
  void initState() {
    super.initState();
    _loadV3ExercisesIfAvailable();
  }

  Future<void> _loadV3ExercisesIfAvailable() async {
    final payload = widget.payload;
    final storage = context.read<LocalStorageService>();
    try {
      _userWeightKg = storage.getUserWeightKg();
    } catch (_) {
      _userWeightKg = 70.0;
    }

    if (payload is UserTrainingPlan) {
      final activePrograms = storage.getMyUserPrograms();
      String? programId;
      if (activePrograms.isNotEmpty) {
        programId = activePrograms.first.fitnessProgramId > 0
            ? activePrograms.first.fitnessProgramId.toString()
            : activePrograms.first.id.toString();
      }
      if (programId != null) {
        setState(() => _isLoadingV3 = true);
        try {
          final workouts = await storage.getProgramWorkouts(programId, payload.trainingPlanId);
          if (mounted) {
            setState(() {
              _planWorkouts = workouts
                  .map((w) => w.copyWith(fitnessProgramId: int.tryParse(programId!)))
                  .toList();
              _isLoadingV3 = false;
            });
          }
        } catch (_) {
          if (mounted) setState(() => _isLoadingV3 = false);
        }
      }
    } else if (payload is UserWorkout) {
      final workoutId = payload.workoutId ?? payload.id;
      String? programId = (payload.fitnessProgramId != null && payload.fitnessProgramId! > 0)
          ? payload.fitnessProgramId.toString()
          : null;

      if (programId == null) {
        final activePrograms = storage.getMyUserPrograms();
        if (activePrograms.isNotEmpty) {
          programId = activePrograms.first.fitnessProgramId > 0
              ? activePrograms.first.fitnessProgramId.toString()
              : activePrograms.first.id.toString();
        }
      }

      if (programId != null && workoutId > 0) {
        setState(() => _isLoadingV3 = true);
        try {
          final workoutExercises = await storage.getWorkoutExercises(programId, workoutId);
          final exercisesMap = await storage.getProgramExercisesMap(programId);

          final List<ExerciseExecutionPayload> payloads = [];
          for (final we in workoutExercises) {
            final sets = await storage.getExerciseSets(programId, we.workoutExerciseId);
            final ex = we.exerciseId != null ? exercisesMap[we.exerciseId] : null;
            payloads.add(ExerciseExecutionPayload(
              workoutExercise: we,
              exercise: ex,
              sets: sets,
              workout: payload,
            ));
          }

          if (mounted) {
            setState(() {
              _v3Exercises = payloads;
              _isLoadingV3 = false;
            });
          }
        } catch (_) {
          if (mounted) setState(() => _isLoadingV3 = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final payload = widget.payload;

    ProgramDetailsPayload? programPayload;
    if (payload is ProgramDetailsPayload) {
      programPayload = payload;
    } else if (payload is UserTrainingPlan) {
      // Legacy fallback adapter
      programPayload = ProgramDetailsPayload(
        program: UserFitnessProgram(
          id: payload.trainingPlanId,
          fitnessProgramId: payload.trainingPlanId,
          title: payload.planName,
          difficultyLevel: payload.difficultyLevel,
          durationWeeksMin: payload.durationWeeksMin ?? payload.durationWeeksMax ?? 10,
        ),
        trainingPlans: [payload],
        workouts: _planWorkouts,
        initialPlan: payload,
      );
    }

    final userWorkout = payload is UserWorkout ? payload : null;
    final calculatedCalories = userWorkout != null
        ? _calculateTotalCaloriesBurned(_v3Exercises, userWorkout, _userWeightKg)
        : 0;

    final screenTitle = programPayload != null
        ? (programPayload.program.title.isNotEmpty
            ? programPayload.program.title
            : (programPayload.program.programName ?? l10n.trainingPlan))
        : (userWorkout != null ? l10n.workoutDetails : l10n.trainingPlan);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          screenTitle,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Redesigned Program & Training Plan View
            if (programPayload != null)
              Expanded(
                child: _buildProgramDetailsView(context, programPayload, l10n),
              ),

            // 2. User Workout View (v3 Relational Session)
            if (userWorkout != null) ...[
              Text(
                userWorkout.name,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ),
              const SizedBox(height: 4),
              if (userWorkout.summary != null && userWorkout.summary!.isNotEmpty)
                Text(userWorkout.summary!, style: const TextStyle(fontSize: 14, color: Colors.black54)),
              const SizedBox(height: 8),
              Builder(
                builder: (context) {
                  final chips = <Widget>[];
                  if (userWorkout.workoutType.trim().isNotEmpty) {
                    chips.add(Chip(label: Text('${l10n.type}: ${userWorkout.workoutType}')));
                  }
                  if (calculatedCalories > 0) {
                    chips.add(Chip(label: Text('${l10n.calToBurn}: $calculatedCalories kCal')));
                  }
                  if (userWorkout.intensityTarget != null && userWorkout.intensityTarget!.trim().isNotEmpty) {
                    chips.add(Chip(label: Text('${l10n.intensity}: ${userWorkout.intensityTarget}')));
                  }
                  if (userWorkout.estimatedDurationMinutes != null && userWorkout.estimatedDurationMinutes! > 0) {
                    chips.add(Chip(label: Text('${userWorkout.estimatedDurationMinutes} min')));
                  }
                  if (chips.isEmpty) return const SizedBox.shrink();
                  return Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: chips,
                  );
                },
              ),
              if (_isLoadingV3) ...[
                const Divider(height: 24),
                const Expanded(child: Center(child: CircularProgressIndicator())),
              ] else if (_v3Exercises.isNotEmpty) ...[
                const Divider(height: 24),
                Text(l10n.exercisesInWorkout, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: _v3Exercises.length,
                    itemBuilder: (context, index) {
                      final item = _v3Exercises[index];
                      final ex = item.exercise;
                      final we = item.workoutExercise;
                      final sets = item.sets;

                      final exerciseName = ex?.exerciseName ?? '${l10n.exercises} ${we.exerciseOrder}';
                      final setsDesc = sets.isNotEmpty
                          ? '${sets.length} ${l10n.sets} (${sets.first.repsMin ?? 8}-${sets.first.repsMax ?? 12} ${l10n.reps})'
                          : l10n.exercises;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12.0),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.deepPurple.shade100,
                            child: Text('${we.exerciseOrder}', style: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
                          ),
                          title: Text(exerciseName, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('$setsDesc • ${we.block.toUpperCase()}'),
                              if (ex != null && ex.equipment.any((e) => e.trim().isNotEmpty))
                                Text(ex.equipment.where((e) => e.trim().isNotEmpty).join(', ')),
                              if (((we.groupLabel ?? '').trim() + we.groupType.trim()).isNotEmpty)
                                Text([
                                  (we.groupLabel ?? '').trim(),
                                  we.groupType.trim(),
                                ].where((s) => s.isNotEmpty).join(' ')),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.info_outline),
                                tooltip: l10n.details,
                                onPressed: () => _showV3ExerciseDetails(context, item, l10n),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  context.push(
                                    '/single_exercise_execution',
                                    extra: {
                                      'exercises': _v3Exercises,
                                      'initialIndex': index,
                                    },
                                  );
                                },
                                child: Text(l10n.play),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ] else ...[
                const Spacer(),
              ],

              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.endWorkout),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }

  String _cleanPhaseName(String? rawName, int phaseOrder, String defaultPhaseLabel) {
    if (rawName == null || rawName.trim().isEmpty) {
      return '$defaultPhaseLabel $phaseOrder';
    }
    final cleaned = rawName
        .replaceFirst(
          RegExp(r'^(Phase|Fase|Phasen|Fases?)\s*\d+[\s:–-]*', caseSensitive: false),
          '',
        )
        .trim();
    return cleaned.isNotEmpty ? cleaned : rawName;
  }

  int _calculateTotalCaloriesBurned(
    List<ExerciseExecutionPayload> exercises,
    UserWorkout workout,
    double weightKg,
  ) {
    if (exercises.isEmpty) {
      if (workout.caloriesBurnedEstimateMin != null && workout.caloriesBurnedEstimateMin! > 0) {
        return workout.caloriesBurnedEstimateMin!.round();
      }
      if (workout.caloriesBurnedStatedMin != null && workout.caloriesBurnedStatedMin! > 0) {
        return workout.caloriesBurnedStatedMin!.round();
      }
      final durMin = workout.estimatedDurationMinutes ?? 45;
      // Standard moderate-to-vigorous resistance training MET ~ 5.0
      return (5.0 * weightKg * (durMin / 60.0)).round();
    }

    double totalCalories = 0.0;
    for (final item in exercises) {
      final we = item.workoutExercise;
      final ex = item.exercise;
      final sets = item.sets;

      final met = we.metValueOverride ??
          ((ex?.metValue != null && ex!.metValue > 0) ? ex.metValue : 5.0);

      double exerciseDurationSeconds = 0;
      if (we.estimatedTimeSeconds != null && we.estimatedTimeSeconds! > 0) {
        exerciseDurationSeconds = we.estimatedTimeSeconds!.toDouble();
      } else if (sets.isNotEmpty) {
        for (final s in sets) {
          final int workSec;
          if (s.durationSeconds != null && s.durationSeconds! > 0) {
            workSec = s.durationSeconds!;
          } else {
            final reps = s.repsMin ?? s.repsMax ?? 10;
            final secPerRep = _parseCadenceSeconds(s.cadence);
            workSec = reps * secPerRep;
          }
          final restSec = s.restSeconds ?? (we.restAfterExerciseSeconds ?? 60);
          exerciseDurationSeconds += (workSec + restSec);
        }
      } else {
        // Fallback: 5 minutes (300 seconds) per exercise
        exerciseDurationSeconds = 300.0;
      }

      // ACSM formula: Calories = MET * weight_kg * (seconds / 3600)
      final exerciseCalories = met * weightKg * (exerciseDurationSeconds / 3600.0);
      totalCalories += exerciseCalories;
    }

    return totalCalories.round();
  }

  int _parseCadenceSeconds(String? cadence) {
    if (cadence == null || cadence.isEmpty) return 3;
    final parts = cadence.split(RegExp(r'[-/:]'));
    if (parts.length >= 3) {
      int total = 0;
      for (final p in parts) {
        total += int.tryParse(p.trim()) ?? 0;
      }
      if (total > 0) return total;
    }
    return 3;
  }

  Widget _buildProgramDetailsView(
    BuildContext context,
    ProgramDetailsPayload payload,
    AppLocalizations l10n,
  ) {
    final program = payload.program;
    final phases = payload.phases;
    final trainingPlans = payload.trainingPlans;
    final workouts = payload.workouts;

    // Current Week and Progress (Option A)
    final totalWeeks = program.durationWeeksMin ?? 10;
    final int currentWeek;
    if (program.startDate != null) {
      final days = DateTime.now().difference(program.startDate!).inDays;
      currentWeek = ((days / 7).floor() + 1).clamp(1, totalWeeks);
    } else {
      currentWeek = 1;
    }
    final progressRatio = (currentWeek / totalWeeks).clamp(0.0, 1.0);
    final progressPercent = (progressRatio * 100).toInt();

    // Clamp selected phase index
    final selectedPhase = phases.isNotEmpty
        ? phases[_selectedPhaseIndex.clamp(0, phases.length - 1)]
        : null;

    // Active Training Plan
    final activePlan = payload.initialPlan ??
        (trainingPlans.isNotEmpty
            ? (selectedPhase != null && selectedPhase.trainingPlanId != 0
                ? trainingPlans.firstWhere(
                    (p) => p.trainingPlanId == selectedPhase.trainingPlanId,
                    orElse: () => trainingPlans.first,
                  )
                : trainingPlans.first)
            : null);

    // Filter workouts for current week (falling back if null/empty)
    List<UserWorkout> displayWorkouts = [];
    if (activePlan != null) {
      displayWorkouts = workouts
          .where((w) => w.trainingPlanId == activePlan.trainingPlanId && w.weekNumber == currentWeek)
          .toList();
      if (displayWorkouts.isEmpty) {
        displayWorkouts = workouts
            .where((w) => w.trainingPlanId == activePlan.trainingPlanId)
            .toList();
      }
    }
    if (displayWorkouts.isEmpty) {
      displayWorkouts = workouts;
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Program Overview Header Card
          Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (program.difficultyLevel != null && program.difficultyLevel!.trim().isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.deepPurple.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.deepPurple.shade200),
                          ),
                          child: Text(
                            program.difficultyLevel!.toUpperCase(),
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      if (program.durationWeeksMin != null && program.durationWeeksMin! > 0)
                        Text(
                          '${program.durationWeeksMin} ${l10n.weeksTotal}',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      const Spacer(),
                      Text(
                        '${l10n.week} $currentWeek',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    program.title.isNotEmpty ? program.title : (program.programName ?? ''),
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.overallProgress, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      Text('$progressPercent%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progressRatio,
                      backgroundColor: Colors.grey.shade200,
                      color: Colors.green,
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Program Phases Section (Shown only if phases.isNotEmpty)
          if (phases.isNotEmpty && selectedPhase != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.programPhases.toUpperCase(),
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                ),
                Text(
                  '${l10n.phase} ${selectedPhase.phaseOrder} ${l10n.phaseOf} ${phases.length} ${l10n.active}',
                  style: const TextStyle(fontSize: 12, color: Colors.green, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Horizontal Phase Selector Cards
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: phases.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final phase = entry.value;
                  final isSelected = idx == _selectedPhaseIndex;
                  final isPhase1 = phase.phaseOrder == 1;
                  final statusLabel = isPhase1 ? l10n.inProgress : l10n.locked;
                  final statusColor = isPhase1 ? Colors.green : Colors.grey;

                  final startWk = phase.phaseStartDayOffset ~/ 7 + 1;
                  final dur = phase.durationWeeksMin;
                  final endWk = dur != null && dur > 0 ? startWk + dur - 1 : null;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedPhaseIndex = idx;
                      });
                    },
                    child: Container(
                      width: 180,
                      margin: const EdgeInsets.only(right: 10.0),
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.deepPurple.shade50 : Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
                          width: isSelected ? 2.0 : 1.0,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: isPhase1 ? Colors.green.shade100 : Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  '${l10n.phase.toUpperCase()} ${phase.phaseOrder}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: isPhase1 ? Colors.green.shade800 : Colors.grey.shade700,
                                  ),
                                ),
                              ),
                              Icon(
                                isPhase1 ? Icons.circle : Icons.lock,
                                size: 14,
                                color: statusColor,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _cleanPhaseName(phase.phaseName, phase.phaseOrder, l10n.phase),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              if (endWk != null)
                                Text('Wks $startWk–$endWk', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  statusLabel,
                                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: statusColor),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),

            // Selected Phase Details Card
            Card(
              margin: const EdgeInsets.only(bottom: 16.0),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Builder(
                            builder: (context) {
                              final cleanName = _cleanPhaseName(
                                selectedPhase.phaseName,
                                selectedPhase.phaseOrder,
                                l10n.phase,
                              );
                              final suffix = cleanName.isNotEmpty ? ': ${cleanName.toUpperCase()}' : '';
                              final durText = selectedPhase.durationWeeksMin != null && selectedPhase.durationWeeksMin! > 0
                                  ? ' (${selectedPhase.durationWeeksMin} ${l10n.weeksTotal.toUpperCase()})'
                                  : '';
                              return Text(
                                '${l10n.phase.toUpperCase()} ${selectedPhase.phaseOrder}$suffix$durText',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green),
                              );
                            },
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: selectedPhase.phaseOrder == 1 ? Colors.green.shade100 : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            selectedPhase.phaseOrder == 1 ? l10n.active.toUpperCase() : l10n.locked.toUpperCase(),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: selectedPhase.phaseOrder == 1 ? Colors.green.shade800 : Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (selectedPhase.phaseFocus != null && selectedPhase.phaseFocus!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text.rich(
                        TextSpan(
                          style: const TextStyle(fontSize: 13, color: Colors.black87),
                          children: [
                            TextSpan(text: '${l10n.physiologicalFocus}: ', style: const TextStyle(fontWeight: FontWeight.bold)),
                            TextSpan(text: selectedPhase.phaseFocus!),
                          ],
                        ),
                      ),
                    ],
                    if ((selectedPhase.entryCriteria != null && selectedPhase.entryCriteria!.isNotEmpty) ||
                        (selectedPhase.exitCriteria != null && selectedPhase.exitCriteria!.isNotEmpty)) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10.0),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (selectedPhase.entryCriteria != null && selectedPhase.entryCriteria!.isNotEmpty)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.check_circle_outline, size: 16, color: Colors.deepPurple),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      '${l10n.entryGate}: ${selectedPhase.entryCriteria}',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            if (selectedPhase.exitCriteria != null && selectedPhase.exitCriteria!.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.flag_outlined, size: 16, color: Colors.deepPurple),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      '${l10n.exitGate}: ${selectedPhase.exitCriteria}',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],

          // 3. Active Training Plan Card (Shown only if trainingPlans.isNotEmpty)
          if (activePlan != null) ...[
            Card(
              margin: const EdgeInsets.only(bottom: 16.0),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.fitness_center, size: 18, color: Colors.deepPurple),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${l10n.activeTrainingPlan}: ${activePlan.planName}',
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Builder(
                      builder: (context) {
                        final statBoxes = <Widget>[];
                        final freqVal = activePlan.strengthDaysPerWeekMin ?? activePlan.strengthDaysPerWeekMax;
                        if (freqVal != null && freqVal > 0) {
                          statBoxes.add(_buildStatBox(
                            label: l10n.frequency.toUpperCase(),
                            value: '$freqVal ${l10n.daysPerWeek}',
                          ));
                        }

                        final durMin = activePlan.sessionDurationMinMinutes;
                        final durMax = activePlan.sessionDurationMaxMinutes;
                        if (durMin != null || durMax != null) {
                          final String durStr;
                          if (durMin != null && durMax != null) {
                            durStr = '$durMin–$durMax Min';
                          } else {
                            durStr = '${durMin ?? durMax} Min';
                          }
                          statBoxes.add(_buildStatBox(
                            label: l10n.duration.toUpperCase(),
                            value: durStr,
                          ));
                        }

                        if (activePlan.intensityMethod != null && activePlan.intensityMethod!.trim().isNotEmpty) {
                          statBoxes.add(_buildStatBox(
                            label: l10n.intensity.toUpperCase(),
                            value: activePlan.intensityMethod!,
                          ));
                        }

                        if (statBoxes.isEmpty) return const SizedBox.shrink();

                        final spacedBoxes = <Widget>[];
                        for (int i = 0; i < statBoxes.length; i++) {
                          if (i > 0) spacedBoxes.add(const SizedBox(width: 8));
                          spacedBoxes.add(statBoxes[i]);
                        }

                        return Column(
                          children: [
                            Row(children: spacedBoxes),
                            const SizedBox(height: 12),
                          ],
                        );
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (activePlan.splitType.trim().isNotEmpty)
                          Expanded(
                            child: Text(
                              '${l10n.split}: ${activePlan.splitType}',
                              style: const TextStyle(fontSize: 12, color: Colors.black87),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        if (activePlan.schedulePattern != null && activePlan.schedulePattern!.trim().isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Text(
                            '${l10n.pattern}: ${activePlan.schedulePattern}',
                            style: const TextStyle(fontSize: 12, color: Colors.black87),
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],

          // 4. Current Week Workouts Section
          if (displayWorkouts.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.currentWeekWorkouts.toUpperCase(),
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                ),
                Text(
                  '${l10n.week} $currentWeek',
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...displayWorkouts.map((w) {
              final subtitleParts = <String>[];
              if (w.workoutType.trim().isNotEmpty) subtitleParts.add(w.workoutType);
              if (w.estimatedDurationMinutes != null && w.estimatedDurationMinutes! > 0) {
                subtitleParts.add('${w.estimatedDurationMinutes} min');
              }

              return Card(
                margin: const EdgeInsets.only(bottom: 8.0),
                child: ListTile(
                  leading: const Icon(Icons.fitness_center, color: Colors.deepPurple),
                  title: Text(w.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: subtitleParts.isNotEmpty ? Text(subtitleParts.join(' • ')) : null,
                  trailing: ElevatedButton(
                    onPressed: () {
                      context.push('/exercise_execution', extra: w);
                    },
                    child: Text(l10n.details),
                  ),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Widget _buildStatBox({required String label, required String value}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 6.0),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  /*
  Widget _buildStaticPreviewControls(AppLocalizations l10n) {
    return Column(
      children: [
        Container(
          height: 180,
          width: double.infinity,
          color: Colors.black87,
          child: const Center(
            child: Icon(Icons.play_circle_outline, color: Colors.white, size: 64),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildCounterCard(l10n.sets, '2 / 4'),
            _buildCounterCard(l10n.reps, '10 / 12'),
          ],
        ),
        const SizedBox(height: 16),
        Text(l10n.countdownTimer, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        const Text('00:45', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildCounterCard(String title, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
  */

  void _showV3ExerciseDetails(BuildContext context, ExerciseExecutionPayload item, AppLocalizations l10n) {
    final ex = item.exercise;
    final we = item.workoutExercise;
    final sets = item.sets;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            '${ex?.exerciseName ?? l10n.details} ${l10n.definition}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Divider(),
                _buildDetailRow(l10n.movementPattern, ex?.movementPattern),
                _buildDetailRow(l10n.primaryMuscles, ex?.primaryMuscles.join(', ')),
                _buildDetailRow(l10n.equipment, ex?.equipment.join(', ')),
                _buildDetailRow(l10n.difficulty, ex?.difficultyLevel),
                _buildDetailRow(l10n.block, we.block),
                _buildDetailRow(l10n.groupType, we.groupType),
                _buildDetailRow(l10n.mechanics, ex?.mechanics),
                _buildDetailRow(l10n.laterality, ex?.laterality),
                _buildDetailRow(l10n.setupInstructions, ex?.setupInstructions),
                _buildDetailRow(l10n.executionSteps, _formatExecutionSteps(ex?.executionSteps)),
                _buildDetailRow(l10n.mistakesToAvoid, _formatCommonMistakes(ex?.commonMistakes)),

                if (sets.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    '${l10n.prescription}:',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                  ),
                  const Divider(),
                  _buildDetailRow(l10n.sets, '${sets.length}'),
                  Builder(
                    builder: (context) {
                      final firstSet = sets.first;
                      final minR = firstSet.repsMin;
                      final maxR = firstSet.repsMax;
                      String? repsText;
                      if (minR != null && maxR != null) {
                        repsText = minR == maxR ? '$minR' : '$minR - $maxR';
                      } else if (minR != null || maxR != null) {
                        repsText = '${minR ?? maxR}';
                      }

                      final rest = firstSet.restSeconds ?? we.restAfterExerciseSeconds;
                      final restText = rest != null && rest > 0 ? '${rest}s' : null;

                      String? intensityText;
                      if (firstSet.intensityValue != null) {
                        final valStr = firstSet.intensityValue!.toString();
                        intensityText = (firstSet.intensityType != null && firstSet.intensityType!.trim().isNotEmpty)
                            ? '${firstSet.intensityType}: $valStr'
                            : valStr;
                      }

                      final loadText = firstSet.loadValue != null
                          ? '${firstSet.loadValue} ${firstSet.loadUnit ?? 'kg'}'
                          : null;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (repsText != null) _buildDetailRow(l10n.reps, repsText),
                          if (restText != null) _buildDetailRow(l10n.restSeconds, restText),
                          if (firstSet.cadence != null && firstSet.cadence!.trim().isNotEmpty)
                            _buildDetailRow(l10n.tempoCadence, firstSet.cadence),
                          if (intensityText != null) _buildDetailRow(l10n.intensity, intensityText),
                          if (loadText != null) _buildDetailRow(l10n.load, loadText),
                        ],
                      );
                    },
                  ),
                ],
                if (we.restAfterExerciseSeconds != null && we.restAfterExerciseSeconds! > 0)
                  _buildDetailRow(l10n.restAfterExercise, '${we.restAfterExerciseSeconds}s'),
                // MET Value removed per user request (kept in comment per Rule 16)
                // _buildDetailRow(l10n.metValue, '${we.metValueOverride ?? ex?.metValue ?? 1.0} METs'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.close),
            ),
          ],
        );
      },
    );
  }

  String? _formatExecutionSteps(List<dynamic>? steps) {
    if (steps == null || steps.isEmpty) return null;
    final formatted = <String>[];
    for (var i = 0; i < steps.length; i++) {
      final item = steps[i];
      String stepText = '';
      if (item is String) {
        stepText = item.trim();
      } else if (item is Map) {
        stepText = (item['instruction'] ??
                item['text'] ??
                item['step'] ??
                item['description'] ??
                item.values.firstOrNull ??
                '')
            .toString()
            .trim();
      } else {
        stepText = item.toString().trim();
      }

      if (stepText.isEmpty) continue;

      final hasNumberPrefix = RegExp(r'^(step\s*)?\d+[\.\)\-:]\s*', caseSensitive: false).hasMatch(stepText);
      if (hasNumberPrefix) {
        formatted.add(stepText);
      } else {
        formatted.add('${formatted.length + 1}. $stepText');
      }
    }
    return formatted.isEmpty ? null : formatted.join('\n');
  }

  String? _formatCommonMistakes(List<String>? mistakes) {
    if (mistakes == null || mistakes.isEmpty) return null;
    final formatted = <String>[];
    for (final m in mistakes) {
      final trimmed = m.trim();
      if (trimmed.isEmpty) continue;
      if (trimmed.startsWith('•') || trimmed.startsWith('-') || trimmed.startsWith('*')) {
        formatted.add(trimmed);
      } else {
        formatted.add('• $trimmed');
      }
    }
    return formatted.isEmpty ? null : formatted.join('\n');
  }

  Widget _buildDetailRow(String label, String? value) {
    if (value == null || value.trim().isEmpty) return const SizedBox.shrink();
    final formattedLabel = label.endsWith(':') ? label : '$label:';
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$formattedLabel ',
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            TextSpan(
              text: value.trim(),
              style: const TextStyle(color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
