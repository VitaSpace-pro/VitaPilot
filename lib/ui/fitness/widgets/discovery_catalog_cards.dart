import 'package:flutter/material.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/catalog_tracking_module.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/widgets/discovery_filter_l10n.dart';

/// Card for a filtered [CatalogFitnessProgram] with strict conditional rendering (Rule 21).
class DiscoveryProgramCard extends StatelessWidget {
  final CatalogFitnessProgram program;
  final VoidCallback onRedeem;

  const DiscoveryProgramCard({
    super.key,
    required this.program,
    required this.onRedeem,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final imageUrl = program.thumbnailUrl ?? program.mediaUrl;
    final commercialPitch = program.commercialPitch.trim();
    final summaryText = program.summary?.trim() ?? '';
    final showSummary =
        summaryText.isNotEmpty && summaryText != commercialPitch;
    final goalAchievement = program.goalAchievementSummary?.trim() ?? '';
    final levelAdvancement = program.levelAdvancementSummary?.trim() ?? '';

    final chips = <Widget>[
      if (program.difficultyLevel != null && program.difficultyLevel!.trim().isNotEmpty)
        _compactChip(DiscoveryFilterL10n.levelLabel(l10n, program.difficultyLevel!)),
      if (program.durationWeeksMax != null && program.durationWeeksMax! > 0)
        _compactChip('${program.durationWeeksMax} ${l10n.weeks}'),
      if (program.price > 0)
        _compactChip(
          '\$${program.price.toStringAsFixed(2)}',
          backgroundColor: Colors.green.shade50,
          bold: true,
        ),
      if (program.isLowImpact)
        _compactChip(l10n.dfLowImpactBadge, backgroundColor: Colors.teal.shade50),
      if (program.isPregnancySafe)
        _compactChip(l10n.dfPregnancySafe, backgroundColor: Colors.pink.shade50),
      if (program.isPostpartumSafe)
        _compactChip(l10n.dfPostpartumSafe, backgroundColor: Colors.purple.shade50),
    ];

    final hasSubtitleContent = commercialPitch.isNotEmpty ||
        showSummary ||
        goalAchievement.isNotEmpty ||
        levelAdvancement.isNotEmpty ||
        chips.isNotEmpty;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: _leadingThumbnail(imageUrl, Icons.fitness_center),
        title: Text(program.name),
        subtitle: hasSubtitleContent
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (commercialPitch.isNotEmpty) ...[
                    Text(
                      commercialPitch,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (showSummary) ...[
                    Text(
                      summaryText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (goalAchievement.isNotEmpty) ...[
                    _labeledSummaryLine(
                      l10n.dfGoalAchievementLabel,
                      goalAchievement,
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (levelAdvancement.isNotEmpty) ...[
                    _labeledSummaryLine(
                      l10n.dfLevelAdvancementLabel,
                      levelAdvancement,
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (chips.isNotEmpty)
                    Wrap(spacing: 6, runSpacing: 4, children: chips),
                ],
              )
            : null,
        trailing: ElevatedButton(
          onPressed: onRedeem,
          child: Text(l10n.redeem),
        ),
      ),
    );
  }
}

/// Card for a filtered standalone [UserTrainingPlan] with strict conditional rendering (Rule 21).
class DiscoveryTrainingPlanCard extends StatelessWidget {
  final UserTrainingPlan plan;
  final VoidCallback onRedeem;

  const DiscoveryTrainingPlanCard({
    super.key,
    required this.plan,
    required this.onRedeem,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final imageUrl = plan.thumbnailUrl ?? plan.mediaUrl;
    final commercialPitch = plan.commercialPitch.trim();
    final summaryText = plan.summary.trim();
    final showSummary =
        summaryText.isNotEmpty && summaryText != commercialPitch;
    final goalAchievement = plan.goalAchievementSummary?.trim() ?? '';
    final levelAdvancement = plan.levelAdvancementSummary?.trim() ?? '';

    final chips = <Widget>[
      if (plan.difficultyLevel.trim().isNotEmpty)
        _compactChip(DiscoveryFilterL10n.levelLabel(l10n, plan.difficultyLevel)),
      if (plan.durationWeeksMax != null && plan.durationWeeksMax! > 0)
        _compactChip('${plan.durationWeeksMax} ${l10n.weeks}'),
      if (plan.price > 0)
        _compactChip(
          '\$${plan.price.toStringAsFixed(2)}',
          backgroundColor: Colors.green.shade50,
          bold: true,
        ),
      if (plan.isLowImpact)
        _compactChip(l10n.dfLowImpactBadge, backgroundColor: Colors.teal.shade50),
      if (plan.isPregnancySafe)
        _compactChip(l10n.dfPregnancySafe, backgroundColor: Colors.pink.shade50),
      if (plan.isPostpartumSafe)
        _compactChip(l10n.dfPostpartumSafe, backgroundColor: Colors.purple.shade50),
    ];

    final hasSubtitleContent = commercialPitch.isNotEmpty ||
        showSummary ||
        goalAchievement.isNotEmpty ||
        levelAdvancement.isNotEmpty ||
        chips.isNotEmpty;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: _leadingThumbnail(imageUrl, Icons.assignment),
        title: Text(plan.planName),
        subtitle: hasSubtitleContent
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (commercialPitch.isNotEmpty) ...[
                    Text(
                      commercialPitch,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (showSummary) ...[
                    Text(
                      summaryText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (goalAchievement.isNotEmpty) ...[
                    _labeledSummaryLine(
                      l10n.dfGoalAchievementLabel,
                      goalAchievement,
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (levelAdvancement.isNotEmpty) ...[
                    _labeledSummaryLine(
                      l10n.dfLevelAdvancementLabel,
                      levelAdvancement,
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (chips.isNotEmpty)
                    Wrap(spacing: 6, runSpacing: 4, children: chips),
                ],
              )
            : null,
        trailing: ElevatedButton(
          onPressed: onRedeem,
          child: Text(l10n.redeem),
        ),
      ),
    );
  }
}

/// Card for a filtered [UserWorkout] with strict conditional rendering (Rule 21).
class DiscoveryWorkoutCard extends StatelessWidget {
  final UserWorkout workout;
  final VoidCallback onRedeem;

  const DiscoveryWorkoutCard({
    super.key,
    required this.workout,
    required this.onRedeem,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final imageUrl = workout.thumbnailUrl ?? workout.mediaUrl;
    final summaryText = workout.summary?.trim() ?? '';

    final chips = <Widget>[
      if (workout.difficultyLevel.trim().isNotEmpty)
        _compactChip(DiscoveryFilterL10n.levelLabel(l10n, workout.difficultyLevel)),
      if (workout.estimatedDurationMinutes != null &&
          workout.estimatedDurationMinutes! > 0)
        _compactChip(l10n.dfMinutesShort(workout.estimatedDurationMinutes!)),
      if (workout.price > 0)
        _compactChip(
          '\$${workout.price.toStringAsFixed(2)}',
          backgroundColor: Colors.green.shade50,
          bold: true,
        ),
      if (workout.isFreeSample)
        _compactChip(
          l10n.freeSample,
          backgroundColor: Colors.blue.shade50,
          bold: true,
        ),
      if (workout.isLowImpact)
        _compactChip(l10n.dfLowImpactBadge, backgroundColor: Colors.teal.shade50),
      if (workout.isPregnancySafe)
        _compactChip(l10n.dfPregnancySafe, backgroundColor: Colors.pink.shade50),
      if (workout.isPostpartumSafe)
        _compactChip(l10n.dfPostpartumSafe, backgroundColor: Colors.purple.shade50),
    ];

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: _leadingThumbnail(imageUrl, Icons.timer),
        title: Text(workout.name),
        subtitle: (summaryText.isNotEmpty || chips.isNotEmpty)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (summaryText.isNotEmpty) ...[
                    Text(
                      summaryText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (chips.isNotEmpty) const SizedBox(height: 4),
                  ],
                  if (chips.isNotEmpty)
                    Wrap(spacing: 6, runSpacing: 4, children: chips),
                ],
              )
            : null,
        trailing: ElevatedButton(
          onPressed: onRedeem,
          child: Text(l10n.redeem),
        ),
      ),
    );
  }
}

/// Card for a [CatalogTrackingModule] with conditional rendering.
class DiscoveryTrackingModuleCard extends StatelessWidget {
  final CatalogTrackingModule module;
  final VoidCallback onRedeem;

  const DiscoveryTrackingModuleCard({
    super.key,
    required this.module,
    required this.onRedeem,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final description = module.translatedDescription.trim();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            _leadingThumbnail(module.thumbnailUrl, Icons.track_changes),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (module.translatedName.trim().isNotEmpty)
                    Text(
                      module.translatedName,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  if (description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: onRedeem,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                minimumSize: const Size(60, 30),
              ),
              child: Text(l10n.redeem),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pagination footer button shown at the end of a filtered list when more pages exist.
class DiscoveryLoadMoreButton extends StatelessWidget {
  final bool isLoadingMore;
  final VoidCallback onPressed;

  const DiscoveryLoadMoreButton({
    super.key,
    required this.isLoadingMore,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: isLoadingMore
            ? const CircularProgressIndicator()
            : OutlinedButton(
                onPressed: onPressed,
                child: Text(l10n.dfLoadMore),
              ),
      ),
    );
  }
}

Widget _labeledSummaryLine(String label, String text) {
  return Text(
    '$label: $text',
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: const TextStyle(fontSize: 12),
  );
}

Widget _leadingThumbnail(String? imageUrl, IconData fallbackIcon) {
  if (imageUrl != null && imageUrl.trim().isNotEmpty) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        imageUrl,
        width: 60,
        height: 60,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Icon(fallbackIcon, size: 40),
      ),
    );
  }
  return Icon(fallbackIcon, size: 40);
}

Widget _compactChip(
  String label, {
  Color? backgroundColor,
  bool bold = false,
}) {
  return Chip(
    label: Text(
      label,
      style: TextStyle(
        fontSize: 11,
        fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      ),
    ),
    backgroundColor: backgroundColor,
    padding: EdgeInsets.zero,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );
}
