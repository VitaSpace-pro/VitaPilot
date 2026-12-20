import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/user_tracking_module.dart';
import 'package:life_system/domain/models/program_details_payload.dart';
import 'package:life_system/domain/models/fitness_contract_mappers.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/shared/shared_module_container.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';

class FitnessPractices extends StatelessWidget {
  const FitnessPractices({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = context.watch<FitnessViewModel>();
    final activePrograms = viewModel.activePrograms;
    final localStorage = context.watch<LocalStorageService>();
    final allUserTrackingModules = localStorage
        .getUserTrackingModules()
        .map((m) => UserTrackingModule.fromJson(m))
        .toList();

    return SharedModuleContainer(
      title: l10n.practices,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12.0, left: 4.0),
          child: Text(l10n.activeProgramsSubtitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        if (viewModel.isLoading)
          const Center(child: Padding(padding: EdgeInsets.all(16.0), child: CircularProgressIndicator()))
        else if (activePrograms.isEmpty)
          Card(
            margin: const EdgeInsets.only(bottom: 12.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(l10n.noProgramsAvailable),
            ),
          )
        else
          ...activePrograms.map((program) {
            final trainingPlans = viewModel.getTrainingPlansFor(program.id, program.fitnessProgramId);
            // Workouts are accessed hierarchically via Training Plan details
            // final workouts = viewModel.getWorkoutsFor(program.id, program.fitnessProgramId);
            final programModules = allUserTrackingModules
                .where((m) =>
                    m.linkedProgramId == program.id ||
                    m.linkedProgramId == program.fitnessProgramId)
                .toList();

            return Card(
              margin: const EdgeInsets.only(bottom: 16.0),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Program Name
                    Text(
                      program.name,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                    ),
                    if (trainingPlans.isNotEmpty || programModules.isNotEmpty) const Divider(),
                    
                    // Training Plans (v3 UserTrainingPlan)
                    if (trainingPlans.isNotEmpty) ...[
                      Text(l10n.trainingPlans, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ...trainingPlans.map((plan) {
                        // Legacy subtitle fields commented out per Rule 16:
                        // final hasSplit = plan.splitType.trim().isNotEmpty;
                        // final hasWeeks = plan.cycleLengthWeeks != null && plan.cycleLengthWeeks! > 0;
                        final focusLabels = plan.trainingFocus
                            .map((f) => FitnessContractMappers.cleanSlugLabel(f))
                            .where((f) => f.isNotEmpty)
                            .toList();
                        final hasDurationMin =
                            plan.durationWeeksMin != null && plan.durationWeeksMin! > 0;
                        final subtitleParts = <String>[];
                        if (focusLabels.isNotEmpty) {
                          subtitleParts.add(focusLabels.join(', '));
                        }
                        if (hasDurationMin) {
                          subtitleParts.add('${plan.durationWeeksMin} ${l10n.weeks}');
                        }

                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.list_alt, size: 24),
                          title: Text(plan.planName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                          subtitle: subtitleParts.isNotEmpty
                              ? Row(
                                  children: [
                                    const Icon(Icons.fitness_center, size: 14, color: Colors.grey), 
                                    const SizedBox(width: 4), 
                                    Expanded(
                                      child: Text(
                                        subtitleParts.join(' • '),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                )
                              : null,
                          trailing: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                              visualDensity: VisualDensity.compact,
                            ),
                            onPressed: () {
                              final phases = viewModel.getPhasesFor(program.id, program.fitnessProgramId);
                              final workouts = viewModel.getWorkoutsFor(program.id, program.fitnessProgramId);
                              final payload = ProgramDetailsPayload(
                                program: program,
                                phases: phases,
                                trainingPlans: trainingPlans,
                                workouts: workouts,
                                initialPlan: plan,
                              );
                              context.push('/exercise_execution', extra: payload);
                            }, 
                            child: Text(l10n.showDetails),
                          ),
                        );
                      }),
                      const SizedBox(height: 12),
                    ],

                    // Workouts (v3 UserWorkout) are now accessed hierarchically via Training Plan -> Show Details
                    /*
                    Text(l10n.workouts, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    if (workouts.isEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0, bottom: 8.0),
                        child: Text(l10n.noWorkouts, style: const TextStyle(color: Colors.grey)),
                      )
                    else
                      ...workouts.map((workout) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.fitness_center, size: 24),
                        title: Text(workout.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                        subtitle: Row(
                          children: [
                            const Icon(Icons.sports_gymnastics, size: 14, color: Colors.grey), 
                            const SizedBox(width: 4), 
                            Text('${workout.workoutType} • ${workout.estimatedDurationMinutes ?? 45} min'),
                          ],
                        ),
                        trailing: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                          ),
                          onPressed: () {
                            context.push('/exercise_execution', extra: workout);
                          }, 
                          child: Text(l10n.start),
                        ),
                      )),
                    const SizedBox(height: 12),
                    */

                    // Tracking Modules
                    if (programModules.isNotEmpty) ...[
                      Text(l10n.trackingModules, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Wrap(
                          spacing: 8.0,
                          runSpacing: 4.0,
                          children: programModules.map((m) => ActionChip(
                            label: Text(m.translatedName, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                            backgroundColor: Colors.deepPurple.withValues(alpha: 0.1),
                            side: BorderSide.none,
                            onPressed: () {
                              if (m.translatedName.contains('RestLogger')) {
                                context.push('/rest_logger', extra: {
                                  'moduleId': m.trackingModuleId,
                                  'programId': program.id,
                                });
                              }
                            },
                          )).toList(),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}
