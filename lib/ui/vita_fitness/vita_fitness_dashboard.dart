import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/ui/shared/shared_module_container.dart';
import 'package:vita_pilot/ui/vita_fitness/viewmodels/vita_fitness_viewmodel.dart';

class VitaFitnessDashboard extends StatelessWidget {
  const VitaFitnessDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = context.watch<VitaFitnessViewModel>();
    final activePrograms = viewModel.activePrograms;
    
    return SharedModuleContainer(
      title: l10n.dashboard,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Daily Activities Timeline', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ListTile(
                  leading: const Icon(Icons.directions_run),
                  title: Text(l10n.morningRun),
                  subtitle: Text(l10n.time7am),
                  trailing: IconButton(
                    icon: const Icon(Icons.alarm_add, color: Colors.deepPurple),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.reminderSetupPlaceholder)),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
          child: Text('Active Programs', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        if (activePrograms.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('No active programs yet. Sync your data!'),
            ),
          )
        else
          ...activePrograms.map((program) => Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  leading: const Icon(Icons.fitness_center),
                  title: Text(program.name),
                  subtitle: Text(program.mainGoal),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(program.name),
                        content: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('Level: ${program.level}'),
                              Text('Status: ${program.status.name}', style: const TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text('Initiation Date: ${program.initiationDate?.toString().split(' ')[0] ?? 'Not set'}'),
                              Text('Final Date: ${program.finalDate?.toString().split(' ')[0] ?? 'Not set'}'),
                              const SizedBox(height: 16),
                              const Text('Intermediate Goals:', style: TextStyle(fontWeight: FontWeight.bold)),
                              if (program.intermediateGoals.isEmpty)
                                const Text('None')
                              else
                                ...program.intermediateGoals.map((goal) => Text('• $goal')),
                              const SizedBox(height: 16),
                              const Text('Workouts:', style: TextStyle(fontWeight: FontWeight.bold)),
                              if (program.workouts.isEmpty)
                                const Text('No workouts currently loaded')
                              else
                                ...program.workouts.map((w) => Text('• ${w.name}')),
                              const SizedBox(height: 16),
                              const Text('Workout Plans:', style: TextStyle(fontWeight: FontWeight.bold)),
                              if (program.workoutPlans.isEmpty)
                                const Text('None')
                              else
                                ...program.workoutPlans.map((wp) => Text('• ${wp.name}')),
                              const SizedBox(height: 16),
                              const Text('Activities:', style: TextStyle(fontWeight: FontWeight.bold)),
                              if (program.activities.isEmpty)
                                const Text('None')
                              else
                                ...program.activities.map((a) => Text('• ${a.name}')),
                              const SizedBox(height: 16),
                              const Text('Habits:', style: TextStyle(fontWeight: FontWeight.bold)),
                              if (program.habits.isEmpty)
                                const Text('None')
                              else
                                ...program.habits.map((h) => Text('• ${h.name}')),
                              const SizedBox(height: 16),
                              const Text('Tracking Modules:', style: TextStyle(fontWeight: FontWeight.bold)),
                              if (program.trackingModules.isEmpty)
                                const Text('None')
                              else
                                ...program.trackingModules.map((m) {
                                  final typeStr = m.runtimeType.toString();
                                  String typeName = typeStr;
                                  if (typeStr.contains('Basic')) {
                                    typeName = 'Basic';
                                  } else if (typeStr.contains('Additional')) typeName = 'Additional';
                                  else if (typeStr.contains('SelfAssessment')) typeName = 'Self Assessment';
                                  else if (typeStr.contains('SmartDevice')) typeName = 'Smart Device';
                                  else if (typeStr.contains('MedicalDevice')) typeName = 'Medical Device';
                                  
                                  return Text('• [$typeName] ${m.name}');
                                }),
                            ],
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              )),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Progress Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(l10n.completed3Workouts),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
