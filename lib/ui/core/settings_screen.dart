import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/viewmodels/settings_viewmodel.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settingsViewModel = context.watch<SettingsViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Theme Toggle
          SwitchListTile(
            title: Text(settingsViewModel.themeMode == ThemeMode.dark ? l10n.darkMode : l10n.lightMode),
            value: settingsViewModel.themeMode == ThemeMode.dark,
            onChanged: (_) => settingsViewModel.toggleTheme(),
            secondary: const Icon(Icons.brightness_6),
          ),
          
          // Language Selector
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.language),
            trailing: DropdownButton<String>(
              value: settingsViewModel.locale.languageCode,
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'es', child: Text('Español')),
                DropdownMenuItem(value: 'pt', child: Text('Português')),
                DropdownMenuItem(value: 'fr', child: Text('Français')),
                DropdownMenuItem(value: 'it', child: Text('Italiano')),
                DropdownMenuItem(value: 'de', child: Text('Deutsch')),
              ],
              onChanged: (String? newValue) {
                if (newValue != null) {
                  settingsViewModel.setLocale(Locale(newValue));
                }
              },
            ),
          ),
          const Divider(),

          // Program Promotions Opt-in/Opt-out Toggle
          SwitchListTile(
            title: Text(l10n.promotionsSettingsTitle),
            subtitle: Text(
              settingsViewModel.canDisablePromotions
                  ? l10n.promotionsSettingsSubtitle
                  : l10n.promotionsLockedSubtitle,
            ),
            value: settingsViewModel.canDisablePromotions
                ? settingsViewModel.promotionsEnabled
                : true,
            onChanged: settingsViewModel.canDisablePromotions
                ? (bool value) => settingsViewModel.setPromotionsEnabled(value)
                : null,
            secondary: Icon(
              settingsViewModel.canDisablePromotions
                  ? Icons.campaign
                  : Icons.lock_outline,
            ),
          ),
          const Divider(),

          // Edit Profile Section
          ListTile(
            leading: const Icon(Icons.person),
            title: Text(l10n.editProfile),
            onTap: () => context.push('/edit_profile'),
          ),
          const Divider(),

          // Notifications Section
          ListTile(
            leading: const Icon(Icons.notifications),
            title: Text(l10n.notifications),
            onTap: () => context.push('/notifications'),
          ),
          const Divider(),

          // Privacy Policy
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: Text(l10n.privacyPolicy),
            onTap: () => context.push('/privacy'),
          ),

          // Terms of Use
          ListTile(
            leading: const Icon(Icons.description),
            title: Text(l10n.termsOfUse),
            onTap: () => context.push('/terms'),
          ),
          const Divider(),

          // View Downloaded Programs
          ListTile(
            leading: const Icon(Icons.folder_special_outlined),
            title: Text(l10n.viewDownloadedPrograms),
            onTap: () => context.push('/downloaded_content'),
          ),
          const Divider(),

          // Simulate Supabase Download
          // MOVED: Relocated to AddNewProgramScreen as "Download a Program"
          // ListTile(
          //   leading: settingsViewModel.isSyncing 
          //       ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator())
          //       : const Icon(Icons.cloud_download, color: Colors.deepPurple),
          //   title: const Text('Descargar de Supabase (Simulación)'),
          //   subtitle: settingsViewModel.syncResult.isNotEmpty 
          //       ? Text(settingsViewModel.syncResult) 
          //       : null,
          //   onTap: settingsViewModel.isSyncing 
          //       ? null 
          //       : () async {
          //           await settingsViewModel.simulateSupabaseSync();
          //           if (context.mounted) {
          //             ScaffoldMessenger.of(context).showSnackBar(
          //               SnackBar(content: Text(settingsViewModel.syncResult)),
          //             );
          //           }
          //         },
          // ),
          // const Divider(),

          // Submit Suggestions Section
          ListTile(
            leading: const Icon(Icons.feedback),
            title: Text(l10n.submitSuggestions),
            onTap: () => context.push('/submit_suggestions'),
          ),
        ],
      ),
    );
  }
}
