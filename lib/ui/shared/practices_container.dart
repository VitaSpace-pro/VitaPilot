import 'package:flutter/material.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/shared/shared_module_container.dart';

class PracticesContainer extends StatelessWidget {
  const PracticesContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SharedModuleContainer(
      title: 'Practices',
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0, left: 4.0),
          child: Text('Available Practices', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        Card(
          margin: const EdgeInsets.only(bottom: 12.0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: const Icon(Icons.self_improvement),
              title: Text(l10n.guidedBreathing),
              subtitle: Text(l10n.fiveMinutes),
              trailing: ElevatedButton(onPressed: () {}, child: Text(l10n.start)),
            ),
          ),
        ),
        Card(
          margin: const EdgeInsets.only(bottom: 12.0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: const Icon(Icons.quiz),
              title: Text(l10n.stressCheckinQuiz),
              subtitle: Text(l10n.threeQuestions),
              trailing: ElevatedButton(onPressed: () {}, child: Text(l10n.start)),
            ),
          ),
        ),
      ],
    );
  }
}
