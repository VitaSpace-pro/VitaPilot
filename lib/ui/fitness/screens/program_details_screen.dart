import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/program_details_payload.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';

/// Displays the full Program & Training Plan overview (header, phases,
/// active training plan, and current week workouts).
///
/// Tapping "Details" on any workout pushes `/exercise_execution` with that
/// [UserWorkout], which opens `WorkoutPreparationDetails`.
class ProgramDetailsScreen extends StatefulWidget {
  final Object? payload;

  const ProgramDetailsScreen({super.key, required this.payload});

  @override
  State<ProgramDetailsScreen> createState() => _ProgramDetailsScreenState();
}

class _ProgramDetailsScreenState extends State<ProgramDetailsScreen> {
  List<UserWorkout> _planWorkouts = [];
  bool _isLoading = false;
  int _selectedPhaseIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadPlanWorkoutsIfNeeded();
  }

  Future<void> _loadPlanWorkoutsIfNeeded() async {
    final payload = widget.payload;
    if (payload is! UserTrainingPlan) return;

    final storage = context.read<LocalStorageService>();
    final activePrograms = storage.getMyUserPrograms();
    String? programId;
    if (activePrograms.isNotEmpty) {
      programId = activePrograms.first.fitnessProgramId > 0
          ? activePrograms.first.fitnessProgramId.toString()
          : activePrograms.first.id.toString();
    }

    if (programId == null) return;

    setState(() => _isLoading = true);
    try {
      final workouts = await storage.getProgramWorkouts(
        programId,
        payload.trainingPlanId,
      );
      if (mounted) {
        setState(() {
          _planWorkouts = workouts
              .map((w) => w.copyWith(fitnessProgramId: int.tryParse(programId!)))
              .toList();
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  ProgramDetailsPayload? _resolvePayload() {
    final payload = widget.payload;
    if (payload is ProgramDetailsPayload) {
      return payload;
    }
    if (payload is UserTrainingPlan) {
      return ProgramDetailsPayload(
        program: UserFitnessProgram(
          id: payload.trainingPlanId,
          fitnessProgramId: payload.trainingPlanId,
          title: payload.planName,
          difficultyLevel: payload.difficultyLevel,
          durationWeeksMin:
              payload.durationWeeksMin ?? payload.durationWeeksMax ?? 10,
        ),
        trainingPlans: [payload],
        workouts: _planWorkouts,
        initialPlan: payload,
      );
    }
    return null;
  }

  String _cleanPhaseName(
    String? rawName,
    int phaseOrder,
    String defaultPhaseLabel,
  ) {
    if (rawName == null || rawName.trim().isEmpty) {
      return '$defaultPhaseLabel $phaseOrder';
    }
    final cleaned = rawName
        .replaceFirst(
          RegExp(
            r'^(Phase|Fase|Phasen|Fases?)\s*\d+[\s:–-]*',
            caseSensitive: false,
          ),
          '',
        )
        .trim();
    return cleaned.isNotEmpty ? cleaned : rawName;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final programPayload = _resolvePayload();

    final screenTitle = programPayload != null
        ? (programPayload.program.title.isNotEmpty
            ? programPayload.program.title
            : (programPayload.program.programName ?? l10n.trainingPlan))
        : l10n.trainingPlan;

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
          : programPayload == null
              ? const SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: _buildProgramDetailsView(context, programPayload, l10n),
                ),
    );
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

    final selectedPhase = phases.isNotEmpty
        ? phases[_selectedPhaseIndex.clamp(0, phases.length - 1)]
        : null;

    final activePlan = payload.initialPlan ??
        (trainingPlans.isNotEmpty
            ? (selectedPhase != null && selectedPhase.trainingPlanId != 0
                ? trainingPlans.firstWhere(
                    (p) => p.trainingPlanId == selectedPhase.trainingPlanId,
                    orElse: () => trainingPlans.first,
                  )
                : trainingPlans.first)
            : null);

    List<UserWorkout> displayWorkouts = [];
    if (activePlan != null) {
      displayWorkouts = workouts
          .where(
            (w) =>
                w.trainingPlanId == activePlan.trainingPlanId &&
                w.weekNumber == currentWeek,
          )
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
          _buildProgramHeaderCard(
            program: program,
            currentWeek: currentWeek,
            progressRatio: progressRatio,
            progressPercent: progressPercent,
            l10n: l10n,
          ),
          if (phases.isNotEmpty && selectedPhase != null)
            _buildPhasesSection(
              phases: phases,
              selectedPhase: selectedPhase,
              l10n: l10n,
            ),
          if (activePlan != null)
            _buildActiveTrainingPlanCard(activePlan: activePlan, l10n: l10n),
          if (displayWorkouts.isNotEmpty)
            _buildCurrentWeekWorkoutsSection(
              context: context,
              displayWorkouts: displayWorkouts,
              currentWeek: currentWeek,
              l10n: l10n,
            ),
        ],
      ),
    );
  }

  Widget _buildProgramHeaderCard({
    required UserFitnessProgram program,
    required int currentWeek,
    required double progressRatio,
    required int progressPercent,
    required AppLocalizations l10n,
  }) {
    final hasSummary =
        program.summary != null && program.summary!.trim().isNotEmpty;

    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasSummary) ...[
              Text(
                '${l10n.programSummary}:',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                program.summary!.trim(),
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
            ],
            Row(
              children: [
                if (program.difficultyLevel != null &&
                    program.difficultyLevel!.trim().isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.deepPurple.shade200),
                    ),
                    child: Text(
                      program.difficultyLevel!.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                if (program.durationWeeksMin != null &&
                    program.durationWeeksMin! > 0)
                  Text(
                    '${program.durationWeeksMin} ${l10n.weeksTotal}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                const Spacer(),
                Text(
                  '${l10n.week} $currentWeek',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.overallProgress,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  '$progressPercent%',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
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
    );
  }

  Widget _buildPhasesSection({
    required List<UserProgramPhase> phases,
    required UserProgramPhase selectedPhase,
    required AppLocalizations l10n,
  }) {
    final cleanSelectedName = _cleanPhaseName(
      selectedPhase.phaseName,
      selectedPhase.phaseOrder,
      l10n.phase,
    );
    final selectedSuffix =
        cleanSelectedName.isNotEmpty ? ': ${cleanSelectedName.toUpperCase()}' : '';
    final selectedDurText = selectedPhase.durationWeeksMin != null &&
            selectedPhase.durationWeeksMin! > 0
        ? ' (${selectedPhase.durationWeeksMin} ${l10n.weeksTotal.toUpperCase()})'
        : '';

    final isSelectedPhaseActive = selectedPhase.phaseOrder == 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.programPhases.toUpperCase(),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            Text(
              '${l10n.phase} ${selectedPhase.phaseOrder} ${l10n.phaseOf} ${phases.length} ${isSelectedPhaseActive ? l10n.active : l10n.locked}',
              style: TextStyle(
                fontSize: 12,
                color: isSelectedPhaseActive ? Colors.green : Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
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
                      color:
                          isSelected ? Colors.deepPurple : Colors.grey.shade300,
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
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isPhase1
                                  ? Colors.green.shade100
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${l10n.phase.toUpperCase()} ${phase.phaseOrder}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: isPhase1
                                    ? Colors.green.shade800
                                    : Colors.grey.shade700,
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
                        _cleanPhaseName(
                          phase.phaseName,
                          phase.phaseOrder,
                          l10n.phase,
                        ),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (endWk != null)
                            Text(
                              '${l10n.week} $startWk–$endWk',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              statusLabel,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: statusColor,
                              ),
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
                      child: Text(
                        '${l10n.phase.toUpperCase()} ${selectedPhase.phaseOrder}$selectedSuffix$selectedDurText',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: selectedPhase.phaseOrder == 1
                            ? Colors.green.shade100
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        selectedPhase.phaseOrder == 1
                            ? l10n.active.toUpperCase()
                            : l10n.locked.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: selectedPhase.phaseOrder == 1
                              ? Colors.green.shade800
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
                if (selectedPhase.phaseFocus != null &&
                    selectedPhase.phaseFocus!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text.rich(
                    TextSpan(
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                      children: [
                        TextSpan(
                          text: '${l10n.physiologicalFocus}: ',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: selectedPhase.phaseFocus!),
                      ],
                    ),
                  ),
                ],
                if ((selectedPhase.entryCriteria != null &&
                        selectedPhase.entryCriteria!.isNotEmpty) ||
                    (selectedPhase.exitCriteria != null &&
                        selectedPhase.exitCriteria!.isNotEmpty)) ...[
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
                        if (selectedPhase.entryCriteria != null &&
                            selectedPhase.entryCriteria!.isNotEmpty)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle_outline,
                                size: 16,
                                color: Colors.deepPurple,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  '${l10n.entryGate}: ${selectedPhase.entryCriteria}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        if (selectedPhase.exitCriteria != null &&
                            selectedPhase.exitCriteria!.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.flag_outlined,
                                size: 16,
                                color: Colors.deepPurple,
                              ),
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
    );
  }

  Widget _buildActiveTrainingPlanCard({
    required UserTrainingPlan activePlan,
    required AppLocalizations l10n,
  }) {
    final statBoxes = <Widget>[];
    final freqVal =
        activePlan.strengthDaysPerWeekMin ?? activePlan.strengthDaysPerWeekMax;
    if (freqVal != null && freqVal > 0) {
      statBoxes.add(
        _buildStatBox(
          label: l10n.frequency.toUpperCase(),
          value: '$freqVal ${l10n.daysPerWeek}',
        ),
      );
    }

    final durMin = activePlan.sessionDurationMinMinutes;
    final durMax = activePlan.sessionDurationMaxMinutes;
    if (durMin != null || durMax != null) {
      final durStr = (durMin != null && durMax != null)
          ? '$durMin–$durMax min'
          : '${durMin ?? durMax} min';
      statBoxes.add(
        _buildStatBox(label: l10n.duration.toUpperCase(), value: durStr),
      );
    }

    if (activePlan.intensityMethod != null &&
        activePlan.intensityMethod!.trim().isNotEmpty) {
      statBoxes.add(
        _buildStatBox(
          label: l10n.intensity.toUpperCase(),
          value: activePlan.intensityMethod!,
        ),
      );
    }

    final spacedBoxes = <Widget>[];
    for (int i = 0; i < statBoxes.length; i++) {
      if (i > 0) spacedBoxes.add(const SizedBox(width: 8));
      spacedBoxes.add(statBoxes[i]);
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.fitness_center,
                  size: 18,
                  color: Colors.deepPurple,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${l10n.activeTrainingPlan}: ${activePlan.planName}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (spacedBoxes.isNotEmpty) ...[
              Row(children: spacedBoxes),
              const SizedBox(height: 12),
            ],
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (activePlan.splitType.trim().isNotEmpty)
                  Expanded(
                    child: Text(
                      '${l10n.split}: ${activePlan.splitType}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                if (activePlan.schedulePattern != null &&
                    activePlan.schedulePattern!.trim().isNotEmpty) ...[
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
    );
  }

  Widget _buildCurrentWeekWorkoutsSection({
    required BuildContext context,
    required List<UserWorkout> displayWorkouts,
    required int currentWeek,
    required AppLocalizations l10n,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.currentWeekWorkouts.toUpperCase(),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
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
          if (w.workoutType.trim().isNotEmpty) {
            subtitleParts.add(w.workoutType);
          }
          if (w.estimatedDurationMinutes != null &&
              w.estimatedDurationMinutes! > 0) {
            subtitleParts.add('${w.estimatedDurationMinutes} min');
          }

          return Card(
            margin: const EdgeInsets.only(bottom: 8.0),
            child: ListTile(
              leading: const Icon(
                Icons.fitness_center,
                color: Colors.deepPurple,
              ),
              title: Text(
                w.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: subtitleParts.isNotEmpty
                  ? Text(subtitleParts.join(' • '))
                  : null,
              trailing: ElevatedButton(
                onPressed: () {
                  // Opens WorkoutPreparationDetails for this workout
                  context.push('/exercise_execution', extra: w);
                },
                child: Text(l10n.details),
              ),
            ),
          );
        }),
      ],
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
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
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
}
