import 'package:flutter/material.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/viewmodels/purchase_fitness_discovery_viewmodel.dart';
import 'package:life_system/ui/fitness/widgets/discovery_filter_l10n.dart';

/// Compact horizontal bar shown above Programs, Training Plans, and Workouts tabs.
/// Displays the "Filters (N)" trigger button, active removable filter chips,
/// and (on Workouts tab) quick Free-Samples-Only / Max-Duration chips.
class DiscoveryFilterBar extends StatelessWidget {
  final PurchaseFitnessDiscoveryViewModel viewModel;
  final int tabIndex;
  final VoidCallback onOpenFilterSheet;

  const DiscoveryFilterBar({
    super.key,
    required this.viewModel,
    required this.tabIndex,
    required this.onOpenFilterSheet,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final profile = viewModel.profile;
    final count = viewModel.activeFilterCountForTab(tabIndex);
    final isWorkoutsTab = tabIndex == 2;

    final chips = <Widget>[
      OutlinedButton.icon(
        key: const Key('open_discovery_filters_button'),
        onPressed: onOpenFilterSheet,
        icon: const Icon(Icons.tune, size: 18),
        label: Text(
          count > 0 ? l10n.dfFiltersButtonCount(count) : l10n.dfFiltersButton,
        ),
      ),
    ];

    if (isWorkoutsTab) {
      // Free samples only filter chip commented out: Workouts tab always fetches free samples only.
      // chips.add(
      //   FilterChip(
      //     label: Text(l10n.dfFreeSamplesOnly),
      //     selected: viewModel.freeSamplesOnly,
      //     onSelected: (selected) => viewModel.setFreeSamplesOnly(selected),
      //   ),
      // );
      if (viewModel.maxWorkoutMinutes != null) {
        chips.add(
          InputChip(
            label: Text(l10n.dfUpToMinutes(viewModel.maxWorkoutMinutes!)),
            onDeleted: () => viewModel.setMaxWorkoutMinutes(null),
          ),
        );
      }
    }

    for (final goal in profile.goals) {
      chips.add(
        InputChip(
          label: Text(DiscoveryFilterL10n.goalLabel(l10n, goal)),
          onDeleted: () => viewModel.removeGoal(goal),
        ),
      );
    }

    for (final modality in profile.modalities) {
      chips.add(
        InputChip(
          label: Text(DiscoveryFilterL10n.modalityLabel(l10n, modality)),
          onDeleted: () => viewModel.removeModality(modality),
        ),
      );
    }

    for (final level in profile.levels) {
      chips.add(
        InputChip(
          label: Text(DiscoveryFilterL10n.levelLabel(l10n, level)),
          onDeleted: () => viewModel.removeLevel(level),
        ),
      );
    }

    for (final env in profile.environments) {
      chips.add(
        InputChip(
          label: Text(DiscoveryFilterL10n.environmentLabel(l10n, env)),
          onDeleted: () => viewModel.removeEnvironment(env),
        ),
      );
    }

    if (profile.equipment != null) {
      if (profile.equipment!.isEmpty) {
        chips.add(
          InputChip(
            label: Text(l10n.dfEquipmentBodyweightOnly),
            onDeleted: () => viewModel.clearEquipmentFilter(),
          ),
        );
      } else {
        for (final eq in profile.equipment!) {
          chips.add(
            InputChip(
              label: Text(DiscoveryFilterL10n.equipmentLabel(l10n, eq)),
              onDeleted: () => viewModel.removeEquipmentItem(eq),
            ),
          );
        }
      }
    }

    if (profile.sex != null) {
      chips.add(
        InputChip(
          label: Text(DiscoveryFilterL10n.sexLabel(l10n, profile.sex)),
          onDeleted: () => viewModel.clearSex(),
        ),
      );
    }

    if (profile.age != null) {
      chips.add(
        InputChip(
          label: Text('${l10n.dfAgeLabel}: ${profile.age}'),
          onDeleted: () => viewModel.clearAge(),
        ),
      );
    }

    if (profile.lowImpactOnly) {
      chips.add(
        InputChip(
          label: Text(l10n.dfLowImpactOnly),
          onDeleted: () => viewModel.setLowImpactOnly(false),
        ),
      );
    }

    if (profile.pregnant) {
      chips.add(
        InputChip(
          label: Text(l10n.dfPregnancySafe),
          onDeleted: () => viewModel.setPregnant(false),
        ),
      );
    }

    if (profile.postpartum) {
      chips.add(
        InputChip(
          label: Text(l10n.dfPostpartumSafe),
          onDeleted: () => viewModel.setPostpartum(false),
        ),
      );
    }

    for (final injury in profile.injuries) {
      chips.add(
        InputChip(
          label: Text(DiscoveryFilterL10n.injuryLabel(l10n, injury)),
          onDeleted: () => viewModel.removeInjury(injury),
        ),
      );
    }

    for (final condition in profile.conditions) {
      chips.add(
        InputChip(
          label: Text(DiscoveryFilterL10n.clinicalLabel(l10n, condition)),
          onDeleted: () => viewModel.removeCondition(condition),
        ),
      );
    }

    for (final parq in profile.parqYes) {
      chips.add(
        InputChip(
          label: Text(
            DiscoveryFilterL10n.parqLabel(l10n, parq),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          onDeleted: () => viewModel.removeParq(parq),
        ),
      );
    }

    if (count > 0) {
      chips.add(
        TextButton(
          onPressed: () => viewModel.clearAllFilters(),
          child: Text(l10n.dfResetAll),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (int i = 0; i < chips.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              chips[i],
            ],
          ],
        ),
      ),
    );
  }
}
