import 'package:flutter/material.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/shared/shared_module_container.dart';

class ProgressContainer extends StatelessWidget {
  const ProgressContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SharedModuleContainer(
      title: 'Progress & Analysis',
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Consistency', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Container(
                  height: 100,
                  color: Colors.grey.shade200,
                  child: Center(child: Text(l10n.chartPlaceholder)),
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
                const Text('Insights', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ListTile(
                  leading: const Icon(Icons.lightbulb),
                  title: Text(l10n.mostActiveMornings),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
