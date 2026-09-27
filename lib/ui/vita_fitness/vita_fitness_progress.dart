import 'package:flutter/material.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/ui/shared/shared_module_container.dart';

class VitaFitnessProgress extends StatelessWidget {
  const VitaFitnessProgress({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SharedModuleContainer(
      title: l10n.fitnessProgress,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Workout Consistency', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Container(
                  height: 120,
                  color: Colors.green.shade50,
                  child: Center(child: Text(l10n.barChartPlaceholder)),
                ),
              ],
            ),
          ),
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Calories Burned', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Container(
                  height: 120,
                  color: Colors.orange.shade50,
                  child: Center(child: Text(l10n.lineChartPlaceholder)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
