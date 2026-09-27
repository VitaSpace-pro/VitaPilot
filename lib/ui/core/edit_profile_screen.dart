import 'package:flutter/material.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.editProfile),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(decoration: InputDecoration(labelText: l10n.firstName)),
            const SizedBox(height: 16),
            TextFormField(decoration: InputDecoration(labelText: l10n.lastName)),
            const SizedBox(height: 16),
            TextFormField(decoration: InputDecoration(labelText: l10n.gender)),
            const SizedBox(height: 16),
            TextFormField(decoration: InputDecoration(labelText: l10n.age), keyboardType: TextInputType.number),
            const SizedBox(height: 16),
            TextFormField(decoration: InputDecoration(labelText: l10n.weight), keyboardType: TextInputType.number),
            const SizedBox(height: 16),
            TextFormField(decoration: InputDecoration(labelText: l10n.height), keyboardType: TextInputType.number),
            const SizedBox(height: 16),
            TextFormField(decoration: InputDecoration(labelText: l10n.password), obscureText: true),
            const SizedBox(height: 16),
            TextFormField(decoration: InputDecoration(labelText: l10n.city)),
            const SizedBox(height: 16),
            TextFormField(decoration: InputDecoration(labelText: l10n.distanceUnit)),
            const SizedBox(height: 16),
            TextFormField(decoration: InputDecoration(labelText: l10n.temperatureUnit)),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {}, // Placeholder for save action
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(l10n.saveProfile, style: const TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
