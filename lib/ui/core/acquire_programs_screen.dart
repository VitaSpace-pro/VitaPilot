import 'package:flutter/material.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';

class AcquireProgramsScreen extends StatelessWidget {
  const AcquireProgramsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.acquirePrograms)),
      body: Center(
        child: Text(AppLocalizations.of(context)!.comingSoon, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
