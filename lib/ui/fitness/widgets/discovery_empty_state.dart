import 'package:flutter/material.dart';
import 'package:life_system/l10n/app_localizations.dart';

/// Empty-state / error-state display for filtered discovery tabs.
/// Explains active safety/preference exclusions without showing unscreened items.
class DiscoveryEmptyState extends StatelessWidget {
  final String defaultEmptyMessage;
  final bool hasError;
  final String? errorDetail;
  final bool hasSafetyFilters;
  final bool hasPreferenceFilters;
  final VoidCallback onRetry;
  final VoidCallback onAdjustFilters;
  final VoidCallback onClearPreferences;

  const DiscoveryEmptyState({
    super.key,
    required this.defaultEmptyMessage,
    required this.hasError,
    this.errorDetail,
    required this.hasSafetyFilters,
    required this.hasPreferenceFilters,
    required this.onRetry,
    required this.onAdjustFilters,
    required this.onClearPreferences,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, size: 48, color: Colors.grey),
              const SizedBox(height: 12),
              Text(l10n.dfLoadError, textAlign: TextAlign.center),
              if (errorDetail != null && errorDetail!.trim().isNotEmpty) ...[
                const SizedBox(height: 8),
                SelectableText(
                  errorDetail!,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                        fontFamily: 'monospace',
                      ),
                ),
              ],
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: onRetry,
                child: Text(l10n.dfRetry),
              ),
            ],
          ),
        ),
      );
    }

    final hasAnyFilters = hasSafetyFilters || hasPreferenceFilters;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.filter_list_off, size: 48, color: Colors.grey),
            const SizedBox(height: 12),
            Text(
              hasAnyFilters ? l10n.dfEmptyWithFiltersHint : defaultEmptyMessage,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (hasSafetyFilters) ...[
              const SizedBox(height: 8),
              Text(
                l10n.dfSafetyActiveHint,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (hasAnyFilters) ...[
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: onAdjustFilters,
                    icon: const Icon(Icons.tune),
                    label: Text(l10n.dfAdjustFilters),
                  ),
                  if (hasPreferenceFilters)
                    OutlinedButton(
                      onPressed: onClearPreferences,
                      child: Text(l10n.dfClearPreferences),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
