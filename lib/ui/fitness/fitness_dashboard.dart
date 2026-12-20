import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/shared/shared_module_container.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';
import 'package:life_system/ui/core/widgets/promotion_banner_card.dart';

class FitnessDashboard extends StatelessWidget {
  const FitnessDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = context.watch<FitnessViewModel>();
    final activePrograms = viewModel.activePrograms;
    
    return SharedModuleContainer(
      title: l10n.dashboard,
      children: [
        const PromotionBannerCard(dimensionId: 2),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.dailyActivitiesTimeline, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
          child: Text(l10n.activeProgramsSubtitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        if (viewModel.isLoading)
          const Center(child: Padding(padding: EdgeInsets.all(16.0), child: CircularProgressIndicator()))
        else if (activePrograms.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(l10n.noProgramsAvailable),
            ),
          )
        else
          ...activePrograms.map((program) {
            final plans = viewModel.getTrainingPlansFor(program.id);
            final workouts = viewModel.getWorkoutsFor(program.id);
            final subtitleText = program.summary?.isNotEmpty == true
                ? program.summary!
                : (program.phasesSummary?.isNotEmpty == true
                    ? program.phasesSummary!
                    : '${plans.length} ${l10n.trainingPlans} • ${workouts.length} ${l10n.workouts}');

            return Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                leading: const Icon(Icons.fitness_center),
                title: Text(program.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(subtitleText),
                trailing: program.level.trim().isNotEmpty
                    ? Chip(
                        label: Text(program.level.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      )
                    : null,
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
                            if (program.level.trim().isNotEmpty) ...[
                              Text('${l10n.filterByDifficulty}: ${program.level}'),
                              const SizedBox(height: 4),
                            ],
                            if (program.executionStatus.trim().isNotEmpty) ...[
                              Text('${l10n.status}: ${program.executionStatus}', style: const TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                            ],
                            if (program.startDate != null) ...[
                              Text('${l10n.startDate}: ${program.startDate!.toIso8601String().split('T')[0]}'),
                              const SizedBox(height: 4),
                            ],
                            if (program.finalDate != null) ...[
                              Text('${l10n.finalDate}: ${program.finalDate!.toIso8601String().split('T')[0]}'),
                              const SizedBox(height: 8),
                            ],
                            if (program.summary?.isNotEmpty == true) ...[
                              Text('${l10n.summary}:', style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text(program.summary!),
                              const SizedBox(height: 12),
                            ],
                            if (program.expectedOutcomes?.isNotEmpty == true) ...[
                              Text('${l10n.expectedOutcomes}:', style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text(program.expectedOutcomes!),
                              const SizedBox(height: 12),
                            ],
                            if (plans.isNotEmpty) ...[
                              Text(l10n.trainingPlans, style: const TextStyle(fontWeight: FontWeight.bold)),
                              ...plans.map((p) => Text('• ${p.planName} (${p.splitType})')),
                              const SizedBox(height: 12),
                            ],
                            if (workouts.isNotEmpty) ...[
                              Text(l10n.workouts, style: const TextStyle(fontWeight: FontWeight.bold)),
                              ...workouts.map((w) => Text('• ${w.name} (${w.workoutType})')),
                            ],
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(l10n.close),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          }),
        if (viewModel.standaloneTrainingPlans.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
            child: Text(
              l10n.activeTrainingPlansSubtitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ...viewModel.standaloneTrainingPlans.map((plan) {
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            plan.planName,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                        if (plan.difficultyLevel.trim().isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Chip(
                            label: Text(
                              plan.difficultyLevel,
                              style: const TextStyle(fontSize: 12),
                            ),
                            padding: EdgeInsets.zero,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ],
                      ],
                    ),
                    if (plan.summary.trim().isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        plan.summary,
                        style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
        if (viewModel.sampleWorkouts.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
            child: Text(
              l10n.activeWorkoutsSubtitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ...viewModel.sampleWorkouts.map((workout) {
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            workout.name,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                        if (workout.difficultyLevel.trim().isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Chip(
                            label: Text(
                              workout.difficultyLevel,
                              style: const TextStyle(fontSize: 12),
                            ),
                            padding: EdgeInsets.zero,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ],
                      ],
                    ),
                    if (workout.summary != null && workout.summary!.trim().isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        workout.summary!,
                        style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.progressSummary, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
