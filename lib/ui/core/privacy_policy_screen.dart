import 'package:flutter/material.dart';
import 'package:life_system/l10n/app_localizations.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.privacyPolicy)),
      body: Center(
        child: Text(AppLocalizations.of(context)!.comingSoon, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
