import 'package:flutter/material.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/shared/shared_module_container.dart';

class RewardsContainer extends StatelessWidget {
  const RewardsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SharedModuleContainer(
      title: 'Rewards',
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0, left: 4.0),
          child: Text('Your Achievements', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Icon(Icons.star, size: 48, color: Colors.amber),
                const SizedBox(height: 8),
                const Text('Level 5 Explorer', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const Text('You have earned 500 Life-Points.'),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: () {}, child: Text(l10n.redeem)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
