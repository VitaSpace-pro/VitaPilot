import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/ui/shared/shared_module_container.dart';
import 'package:vita_pilot/ui/vita_fitness/viewmodels/vita_fitness_viewmodel.dart';
import 'package:vita_pilot/domain/models/execution_status.dart';

class VitaFitnessPractices extends StatelessWidget {
  const VitaFitnessPractices({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = context.watch<VitaFitnessViewModel>();
    
    final activePrograms = viewModel.activePrograms;

    return SharedModuleContainer(
      title: l10n.practices,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12.0, left: 4.0),
          child: Text(l10n.activeProgramsSubtitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        if (activePrograms.isEmpty)
          Card(
            margin: const EdgeInsets.only(bottom: 12.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(l10n.noProgramsAvailable),
            ),
          )
        else
          ...activePrograms.map((program) => Card(
                margin: const EdgeInsets.only(bottom: 16.0),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Program Name
                      Text(program.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                      const Divider(),
                      
                      // Workout Plans
                      Text(l10n.workoutPlans, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      if (program.workoutPlans.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0, bottom: 8.0),
                          child: Text(l10n.noWorkoutPlans, style: const TextStyle(color: Colors.grey)),
                        )
                      else
                        ...program.workoutPlans.map((plan) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.list_alt, size: 24),
                          title: Text(plan.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                          subtitle: Row(
                            children: [
                              const Icon(Icons.fitness_center, size: 14, color: Colors.grey), 
                              const SizedBox(width: 4), 
                              Text('${plan.workouts.length}')
                            ]
                          ),
                          trailing: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                            ),
                            onPressed: plan.workouts.isEmpty ? null : () {
                              context.push('/exercise_execution', extra: plan);
                            }, 
                            child: Text(l10n.start)
                          ),
                        )),
                      const SizedBox(height: 12),

                      // Standalone Workouts
                      Text(l10n.workouts, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      if (program.workouts.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0, bottom: 8.0),
                          child: Text(l10n.noWorkouts, style: const TextStyle(color: Colors.grey)),
                        )
                      else
                        ...program.workouts.map((workout) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.fitness_center, size: 24),
                          title: Text(workout.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                          subtitle: Row(
                            children: [
                              const Icon(Icons.sports_gymnastics, size: 14, color: Colors.grey), 
                              const SizedBox(width: 4), 
                              Text('${workout.exercises.length}')
                            ]
                          ),
                          trailing: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                            ),
                            onPressed: workout.exercises.isEmpty ? null : () {
                              context.push('/exercise_execution', extra: workout);
                            }, 
                            child: Text(l10n.start)
                          ),
                        )),
                      const SizedBox(height: 12),

                      // Tracking Modules
                      Text(l10n.trackingModules, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      if (program.trackingModules.where((m) => m.executionStatus == ExecutionStatus.active).isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(l10n.noTrackingModules, style: const TextStyle(color: Colors.grey)),
                        )
                      else
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Wrap(
                            spacing: 8.0,
                            runSpacing: 4.0,
                            children: program.trackingModules
                                .where((m) => m.executionStatus == ExecutionStatus.active)
                                .map((m) => ActionChip(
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
                                        // TODO: handle other tracking modules
                                      },
                                    ))
                                .toList(),
                          ),
                        ),
                    ],
                  ),
                ),
              )),
      ],
    );
  }
}
