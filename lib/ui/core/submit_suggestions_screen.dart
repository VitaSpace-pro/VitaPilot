import 'package:flutter/material.dart';
import 'package:life_system/l10n/app_localizations.dart';

class SubmitSuggestionsScreen extends StatelessWidget {
  const SubmitSuggestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.submitSuggestions),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.question1,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextFormField(
              maxLines: 5,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Type your answer here...',
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.question2,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextFormField(
              maxLines: 5,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Type your answer here...',
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.question3,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextFormField(
              maxLines: 5,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Type your answer here...',
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {}, // Placeholder
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(l10n.submit, style: const TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
