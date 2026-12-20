import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/exercise_execution_payload.dart';
import 'package:life_system/domain/models/fitness_contract_mappers.dart';
import 'package:life_system/domain/models/program_details_payload.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';

/// Screen representing Workout Details and Preparation (Contract v6 T9 & T10)
class WorkoutPreparationDetails extends StatefulWidget {
  final dynamic payload;

  const WorkoutPreparationDetails({super.key, required this.payload});

  @override
  State<WorkoutPreparationDetails> createState() => _WorkoutPreparationDetailsState();
}

class _WorkoutPreparationDetailsState extends State<WorkoutPreparationDetails> {
  bool _isLoading = true;
  List<ExerciseExecutionPayload> _workoutExercises = [];
  String _userUnit = 'kg';
  double _plateIncrementKg = 2.5;
  int _selectedPhaseIndex = 0;

  // Track canonical exercise IDs whose starting loads were skipped ("not now") in this visit
  final Set<int> _skippedStartingLoadExerciseIds = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadData());
  }

  Future<void> _loadData() async {
    final storage = context.read<LocalStorageService>();
    _userUnit = storage.getUserUnit();
    _plateIncrementKg = storage.getPlateIncrementKg();

    final payload = widget.payload;

    if (payload is ProgramDetailsPayload) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    if (payload is ExerciseExecutionPayload) {
      if (mounted) {
        setState(() {
          _workoutExercises = [payload];
          _isLoading = false;
        });
      }
      return;
    }

    if (payload is UserTrainingPlan) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    if (payload is UserWorkout) {
      final progId = payload.fitnessProgramId?.toString();
      if (progId != null) {
        final exercisesMap = await storage.getProgramExercisesMap(progId);

        // Resolve cycle week (Section 1)
        final plans = await storage.getProgramTrainingPlans(progId);
        final currentPlan = plans.isNotEmpty
            ? plans.firstWhere(
                (p) => p.trainingPlanId == payload.trainingPlanId,
                orElse: () => plans.first,
              )
            : null;
        final cycleLength = currentPlan?.cycleLengthWeeks ?? 4;
        final programWeek = payload.weekNumber ?? 1;
        final cycleWeek = cycleLength > 0 ? (((programWeek - 1) % cycleLength) + 1) : programWeek;

        final weList = await storage.getWorkoutExercises(progId, payload.id);
        final fullPayloads = <ExerciseExecutionPayload>[];

        for (final we in weList) {
          final sets = await storage.getExerciseSets(
            progId,
            we.workoutExerciseId,
            weekNumber: cycleWeek,
            stage: 1,
          );
          final exercise = we.exerciseId != null ? exercisesMap[we.exerciseId] : null;
          fullPayloads.add(
            ExerciseExecutionPayload(
              workoutExercise: we,
              exercise: exercise,
              sets: sets,
              workout: payload,
            ),
          );
        }

        if (mounted) {
          setState(() {
            _workoutExercises = fullPayloads;
            _isLoading = false;
          });
        }
        return;
      }
    }

    if (mounted) setState(() => _isLoading = false);
  }

  /// Checks if an exercise requires a starting load (T10 Rule)
  bool _isExerciseLoadPending(ExerciseExecutionPayload item) {
    final storage = context.read<LocalStorageService>();
    final ex = item.exercise;
    if (ex == null) return false;
    if (_skippedStartingLoadExerciseIds.contains(ex.exerciseId)) return false;

    final hasPendingSet = item.sets.any((s) {
      final intensity = s.intensityType?.trim().toLowerCase();
      final isPercent = intensity == '%1rm' || intensity == '%tm';
      final hasNoLoad = s.loadValue == null || s.loadValue! <= 0;
      return isPercent && hasNoLoad;
    });

    if (!hasPendingSet) return false;

    // Check if maximum exists in local history
    final hasOneRm = storage.getLatestExerciseMax(ex.exerciseId, 'one_rm') != null;
    final hasTm = storage.getLatestExerciseMax(ex.exerciseId, 'training_max') != null;
    return !hasOneRm && !hasTm;
  }

  /// Gets all items in the workout that are currently pending a starting load
  List<ExerciseExecutionPayload> _getPendingLoadExercises() {
    return _workoutExercises.where(_isExerciseLoadPending).toList();
  }

  /// Computes load display string for an exercise row
  String? _resolveExerciseRowLoadText(ExerciseExecutionPayload item) {
    if (item.sets.isEmpty) return null;
    final storage = context.read<LocalStorageService>();
    final firstSet = item.sets.first;
    final intensityType = firstSet.intensityType;
    final intensityVal = firstSet.intensityValue;
    final exId = item.exercise?.exerciseId;

    if (firstSet.loadValue != null && firstSet.loadValue! > 0) {
      return FitnessContractMappers.formatLoadText(
        loadValue: firstSet.loadValue,
        loadUnit: firstSet.loadUnit,
        userUnit: _userUnit,
        plateIncrementKg: _plateIncrementKg,
        intensityType: intensityType,
      );
    }

    final normalizedIntensity = intensityType?.trim().toLowerCase();
    if (normalizedIntensity == 'bodyweight') {
      return 'Bodyweight';
    }

    if ((normalizedIntensity == '%1rm' || normalizedIntensity == '%tm') &&
        intensityVal != null &&
        intensityVal > 0 &&
        exId != null) {
      final latestTm = storage.getLatestExerciseMax(exId, 'training_max');
      final latest1Rm = storage.getLatestExerciseMax(exId, 'one_rm');

      double? usableMaxKg;
      if (normalizedIntensity == '%tm') {
        usableMaxKg = (latestTm?['value_kg'] as num?)?.toDouble() ??
            (((latest1Rm?['value_kg'] as num?)?.toDouble() ?? 0.0) * 0.9);
      } else {
        usableMaxKg = (latest1Rm?['value_kg'] as num?)?.toDouble();
      }

      if (usableMaxKg != null && usableMaxKg > 0) {
        return FitnessContractMappers.computeAndFormatPercentageLoad(
          intensityValue: intensityVal,
          maxKg: usableMaxKg,
          intensityType: intensityType!,
          plateIncrementKg: _plateIncrementKg,
          userUnit: _userUnit,
        );
      }
    }

    return null;
  }

  void _openStartingLoadSheet(BuildContext context, ExerciseExecutionPayload item, {VoidCallback? onCompleted}) {
    final ex = item.exercise;
    if (ex == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) {
        return _StartingLoadSheet(
          exercise: ex,
          userUnit: _userUnit,
          plateIncrementKg: _plateIncrementKg,
          onSaved: (weightKg, metric, source, basisWeight, basisReps) async {
            final storage = context.read<LocalStorageService>();
            await storage.saveExerciseMax(
              exerciseId: ex.exerciseId,
              metric: metric,
              valueKg: weightKg,
              displayUnit: _userUnit,
              source: source,
              basisWeightKg: basisWeight,
              basisReps: basisReps,
            );
            if (mounted) {
              setState(() {});
              onCompleted?.call();
            }
          },
          onSkipped: () {
            setState(() {
              _skippedStartingLoadExerciseIds.add(ex.exerciseId);
            });
            onCompleted?.call();
          },
        );
      },
    );
  }

  void _onPlayExerciseTapped(int index) {
    if (index >= _workoutExercises.length) return;
    final item = _workoutExercises[index];

    if (_isExerciseLoadPending(item)) {
      _openStartingLoadSheet(context, item, onCompleted: () {
        _launchActiveExercisePlayer(index);
      });
    } else {
      _launchActiveExercisePlayer(index);
    }
  }

  void _launchActiveExercisePlayer(int initialIndex) {
    context.push(
      '/single_exercise_execution',
      extra: {
        'exercises': _workoutExercises,
        'initialIndex': initialIndex,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final payload = widget.payload;

    if (payload is ProgramDetailsPayload) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            payload.program.title.isNotEmpty ? payload.program.title : l10n.trainingPlan,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: _buildProgramDetailsView(context, payload, l10n),
        ),
      );
    }

    final userWorkout = payload is UserWorkout
        ? payload
        : (payload is ExerciseExecutionPayload ? payload.workout : null);
    final screenTitle = userWorkout != null ? userWorkout.name : l10n.workoutDetails;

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
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (userWorkout != null) ...[
                    if (userWorkout.summary != null && userWorkout.summary!.trim().isNotEmpty) ...[
                      Text(userWorkout.summary!, style: const TextStyle(fontSize: 14, color: Colors.black54)),
                      const SizedBox(height: 8),
                    ],

                    // Header chips: type, calories, intensity, duration
                    Builder(
                      builder: (context) {
                        final chips = <Widget>[];
                        if (userWorkout.workoutType.trim().isNotEmpty) {
                          chips.add(Chip(label: Text('${l10n.type}: ${FitnessContractMappers.cleanSlugLabel(userWorkout.workoutType)}')));
                        }
                        if (userWorkout.caloriesBurnedEstimateMin != null && userWorkout.caloriesBurnedEstimateMin! > 0) {
                          chips.add(Chip(label: Text('${l10n.calToBurn}: ${userWorkout.caloriesBurnedEstimateMin!.round()} kCal')));
                        }
                        if (userWorkout.intensityTarget != null && userWorkout.intensityTarget!.trim().isNotEmpty) {
                          chips.add(Chip(label: Text('${l10n.intensity}: ${userWorkout.intensityTarget}')));
                        }
                        if (userWorkout.estimatedDurationMinutes != null && userWorkout.estimatedDurationMinutes! > 0) {
                          chips.add(Chip(label: Text('${userWorkout.estimatedDurationMinutes} min')));
                        }
                        if (chips.isEmpty) return const SizedBox.shrink();
                        return Wrap(spacing: 8, runSpacing: 4, children: chips);
                      },
                    ),

                    // T10 Summary Banner for Pending Starting Loads
                    Builder(
                      builder: (context) {
                        final pending = _getPendingLoadExercises();
                        if (pending.isEmpty) return const SizedBox.shrink();
                        return Container(
                          margin: const EdgeInsets.only(top: 12.0),
                          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade50,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.amber.shade400),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.warning_amber_rounded, color: Colors.amber.shade900),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  pending.length == 1
                                      ? l10n.exercisesNeedStartingLoadSingular
                                      : l10n.exercisesNeedStartingLoad(pending.length),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                    color: Colors.amber.shade900,
                                  ),
                                ),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.amber.shade800,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  minimumSize: const Size(0, 32),
                                ),
                                onPressed: () {
                                  if (pending.isNotEmpty) {
                                    _openStartingLoadSheet(context, pending.first);
                                  }
                                },
                                child: Text(l10n.setLoads, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const Divider(height: 24),
                    Text(l10n.exercisesInWorkout, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),

                    // Exercise Rows (T9 improvements)
                    Expanded(
                      child: ListView.builder(
                        itemCount: _workoutExercises.length,
                        itemBuilder: (context, index) {
                          final item = _workoutExercises[index];
                          final ex = item.exercise;
                          final we = item.workoutExercise;
                          final sets = item.sets;

                          final exerciseName = ex?.exerciseName ?? '${l10n.exercises} ${we.exerciseOrder}';
                          final isPending = _isExerciseLoadPending(item);
                          final computedLoadStr = _resolveExerciseRowLoadText(item);

                          // T3: Format set summary
                          final repsStr = sets.isNotEmpty
                              ? FitnessContractMappers.formatRepsText(
                                  repsMin: sets.first.repsMin,
                                  repsMax: sets.first.repsMax,
                                  isAmrap: sets.first.isAmrap,
                                  laterality: ex?.laterality,
                                )
                              : '';
                          final setsSummary = FitnessContractMappers.formatSetSummary(
                            setCount: sets.length,
                            repsText: repsStr,
                          );

                          // Subtitle line 1: setsSummary + computedLoad + block
                          final subtitleParts = <String>[setsSummary];
                          if (computedLoadStr != null && computedLoadStr.isNotEmpty) {
                            subtitleParts.add(computedLoadStr);
                          }

                          // Clean equipment string
                          final cleanEquipment = ex != null && ex.equipment.isNotEmpty
                              ? ex.equipment
                                  .where((e) => e.trim().isNotEmpty)
                                  .map(FitnessContractMappers.cleanSlugLabel)
                                  .join(', ')
                              : null;

                          // Group text: only when superset/circuit/giant_set (hide straight_set)
                          final isGrouped = we.groupType != 'straight_set' && we.groupType.isNotEmpty;
                          final groupText = isGrouped
                              ? '${FitnessContractMappers.getGroupTypeLabel(we.groupType)} ${we.groupLetter}'
                              : null;

                          return Card(
                            margin: const EdgeInsets.only(bottom: 10.0),
                            elevation: 1.5,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: Colors.deepPurple.shade100,
                                  child: Text(
                                    '${we.exerciseOrder}',
                                    style: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                title: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        exerciseName,
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                      ),
                                    ),
                                    if (isPending)
                                      InkWell(
                                        onTap: () => _openStartingLoadSheet(context, item),
                                        borderRadius: BorderRadius.circular(4),
                                        child: Container(
                                          margin: const EdgeInsets.only(left: 6),
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.amber.shade100,
                                            borderRadius: BorderRadius.circular(4),
                                            border: Border.all(color: Colors.amber.shade400),
                                          ),
                                          child: Text(
                                            l10n.setLoad,
                                            style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.amber.shade900,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            subtitleParts.join(' • '),
                                            style: const TextStyle(fontSize: 13, color: Colors.black87),
                                          ),
                                        ),
                                        // Block chip
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade200,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            we.block.toUpperCase(),
                                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (cleanEquipment != null && cleanEquipment.isNotEmpty) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        cleanEquipment,
                                        style: const TextStyle(fontSize: 12, color: Colors.black54),
                                      ),
                                    ],
                                    if (groupText != null) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        groupText,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.deepPurple.shade700,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.info_outline),
                                      tooltip: l10n.details,
                                      onPressed: () => _showExerciseDefinitionDialog(context, item, l10n),
                                    ),
                                    ElevatedButton(
                                      onPressed: () => _onPlayExerciseTapped(index),
                                      child: Text(l10n.play),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(l10n.endWorkout),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  void _showExerciseDefinitionDialog(BuildContext context, ExerciseExecutionPayload item, AppLocalizations l10n) {
    final ex = item.exercise;
    final we = item.workoutExercise;

    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text('${ex?.exerciseName ?? l10n.details} ${l10n.definition}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (ex?.movementPattern != null && ex!.movementPattern.isNotEmpty)
                _buildModalRow(l10n.movementPattern, FitnessContractMappers.cleanSlugLabel(ex.movementPattern)),
              if (ex?.primaryMuscles.isNotEmpty == true)
                _buildModalRow(l10n.primaryMuscles, ex!.primaryMuscles.map(FitnessContractMappers.cleanSlugLabel).join(', ')),
              if (ex?.equipment.isNotEmpty == true)
                _buildModalRow(l10n.equipment, ex!.equipment.map(FitnessContractMappers.cleanSlugLabel).join(', ')),
              if (ex?.difficultyLevel != null)
                _buildModalRow(l10n.difficulty, FitnessContractMappers.cleanSlugLabel(ex!.difficultyLevel)),
              _buildModalRow(l10n.block, we.block.toUpperCase()),
              if (we.groupType != 'straight_set')
                _buildModalRow(l10n.groupType, FitnessContractMappers.getGroupTypeLabel(we.groupType)),
              if (ex?.setupInstructions != null && ex!.setupInstructions!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(l10n.setupInstructions, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 2),
                Text(ex.setupInstructions!, style: const TextStyle(fontSize: 13)),
              ],
              if (ex?.executionSteps.isNotEmpty == true) ...[
                const SizedBox(height: 8),
                Text(l10n.executionSteps, style: const TextStyle(fontWeight: FontWeight.bold)),
                ...ex!.executionSteps.asMap().entries.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(top: 2.0),
                        child: Text('${e.key + 1}. ${e.value}'),
                      ),
                    ),
              ],
              if (ex?.commonMistakes.isNotEmpty == true) ...[
                const SizedBox(height: 8),
                Text(l10n.mistakesToAvoid, style: const TextStyle(fontWeight: FontWeight.bold)),
                ...ex!.commonMistakes.map(
                      (m) => Padding(
                        padding: const EdgeInsets.only(top: 2.0),
                        child: Text('• $m'),
                      ),
                    ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  Widget _buildModalRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }

  Widget _buildProgramDetailsView(BuildContext context, ProgramDetailsPayload payload, AppLocalizations l10n) {
    final program = payload.program;
    final phases = payload.phases;
    final workouts = payload.workouts;

    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(program.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                if (program.summary != null && program.summary!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(program.summary!, style: const TextStyle(fontSize: 13, color: Colors.black54)),
                ],
              ],
            ),
          ),
        ),
        if (phases.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(l10n.programPhases, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: phases.asMap().entries.map((entry) {
                final idx = entry.key;
                final ph = entry.value;
                final isSelected = idx == _selectedPhaseIndex;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text('${l10n.phase} ${ph.phaseOrder}'),
                    selected: isSelected,
                    onSelected: (val) => setState(() => _selectedPhaseIndex = idx),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
        if (workouts.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(l10n.currentWeekWorkouts, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 8),
          ...workouts.map((w) => Card(
                margin: const EdgeInsets.only(bottom: 8.0),
                child: ListTile(
                  leading: const Icon(Icons.fitness_center, color: Colors.deepPurple),
                  title: Text(w.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  trailing: ElevatedButton(
                    onPressed: () {
                      context.push('/exercise_execution', extra: w);
                    },
                    child: Text(l10n.details),
                  ),
                ),
              )),
        ],
      ],
    );
  }
}

/// T10: Bottom Sheet to resolve starting loads (1RM / TM)
class _StartingLoadSheet extends StatefulWidget {
  final UserExercise exercise;
  final String userUnit;
  final double plateIncrementKg;
  final Function(double weightKg, String metric, String source, double? basisWeight, int? basisReps) onSaved;
  final VoidCallback onSkipped;

  const _StartingLoadSheet({
    required this.exercise,
    required this.userUnit,
    required this.plateIncrementKg,
    required this.onSaved,
    required this.onSkipped,
  });

  @override
  State<_StartingLoadSheet> createState() => _StartingLoadSheetState();
}

class _StartingLoadSheetState extends State<_StartingLoadSheet> {
  int _selectedTab = 0; // 0 = Known Max, 1 = Epley Estimate
  final TextEditingController _knownMaxController = TextEditingController();
  final TextEditingController _estWeightController = TextEditingController();
  final TextEditingController _estRepsController = TextEditingController();

  late String _selectedUnit;
  String _selectedMetric = 'one_rm'; // 'one_rm' or 'training_max'

  @override
  void initState() {
    super.initState();
    _selectedUnit = widget.userUnit;
  }

  @override
  void dispose() {
    _knownMaxController.dispose();
    _estWeightController.dispose();
    _estRepsController.dispose();
    super.dispose();
  }

  double _convertToKg(double val, String unit) {
    if (unit.toLowerCase() == 'lb') {
      return val * 0.45359237;
    }
    return val;
  }

  void _submitKnownMax() {
    final parsed = double.tryParse(_knownMaxController.text.trim());
    if (parsed == null || parsed <= 0) return;
    final inKg = _convertToKg(parsed, _selectedUnit);
    widget.onSaved(inKg, _selectedMetric, 'entered', null, null);
    Navigator.pop(context);
  }

  void _submitEstimate() {
    final weight = double.tryParse(_estWeightController.text.trim());
    final reps = int.tryParse(_estRepsController.text.trim());
    if (weight == null || weight <= 0 || reps == null || reps < 1) return;

    final inKg = _convertToKg(weight, _selectedUnit);
    final est1RmKg = FitnessContractMappers.epleyEstimate1Rm(inKg, reps);

    widget.onSaved(est1RmKg, _selectedMetric, 'estimated_from_set', inKg, reps);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: bottomInset + 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '${l10n.setStartingLoadTitle}: ${widget.exercise.exerciseName}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Segmented Tab: Known Max vs Estimate
          SegmentedButton<int>(
            segments: [
              ButtonSegment(value: 0, label: Text(l10n.iKnowMyMax)),
              ButtonSegment(value: 1, label: Text(l10n.estimateFromRecentSet)),
            ],
            selected: {_selectedTab},
            onSelectionChanged: (val) => setState(() => _selectedTab = val.first),
          ),
          const SizedBox(height: 16),

          // Metric selector (1RM vs TM)
          Row(
            children: [
              ChoiceChip(
                label: Text(l10n.oneRepMax),
                selected: _selectedMetric == 'one_rm',
                onSelected: (val) => setState(() => _selectedMetric = 'one_rm'),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(l10n.trainingMax),
                selected: _selectedMetric == 'training_max',
                onSelected: (val) => setState(() => _selectedMetric = 'training_max'),
              ),
              const Spacer(),
              // Unit toggle (kg / lb)
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'kg', label: Text('kg')),
                  ButtonSegment(value: 'lb', label: Text('lb')),
                ],
                selected: {_selectedUnit},
                onSelectionChanged: (val) => setState(() => _selectedUnit = val.first),
              ),
            ],
          ),
          const SizedBox(height: 16),

          if (_selectedTab == 0) ...[
            TextField(
              controller: _knownMaxController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: '${l10n.weightLifted} ($_selectedUnit)',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.fitness_center),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitKnownMax,
                child: Text(l10n.saveAndApply),
              ),
            ),
          ] else ...[
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _estWeightController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: '${l10n.weightLifted} ($_selectedUnit)',
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _estRepsController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: l10n.repsPerformed,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitEstimate,
                child: Text(l10n.saveAndApply),
              ),
            ),
          ],

          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pop(context);
                widget.onSkipped();
              },
              child: Text(
                l10n.dontKnowNotNow,
                style: const TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
