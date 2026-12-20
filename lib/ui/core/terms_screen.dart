import 'package:flutter/material.dart';
import 'package:life_system/l10n/app_localizations.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.termsOfUse)),
      body: Center(
        child: Text(AppLocalizations.of(context)!.comingSoon, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
