import 'package:flutter/material.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/ui/shared/shared_module_container.dart';

class VitaMentalPractices extends StatelessWidget {
  const VitaMentalPractices({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SharedModuleContainer(
      title: l10n.practices,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Trackers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ListTile(
                  leading: const Icon(Icons.mood),
                  title: Text(l10n.moodStressTracker),
                  trailing: ElevatedButton(onPressed: () {}, child: Text(l10n.logMood)),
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
                const Text('Quizzes & Exercises', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ListTile(
                  leading: const Icon(Icons.quiz),
                  title: Text(l10n.dailyAnxietyCheckin),
                  trailing: ElevatedButton(onPressed: () {}, child: Text(l10n.start)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
