import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/ui/core/viewmodels/settings_viewmodel.dart';

class AddNewProgramScreen extends StatelessWidget {
  const AddNewProgramScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settingsViewModel = context.watch<SettingsViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.addNewProgram)),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Option to download program from Supabase (simulation)
          ListTile(
            leading: settingsViewModel.isSyncing
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(),
                  )
                : const Icon(Icons.cloud_download, color: Colors.deepPurple),
            title: Text(l10n.downloadProgram),
            subtitle: settingsViewModel.syncResult.isNotEmpty
                ? Text(settingsViewModel.syncResult)
                : null,
            onTap: settingsViewModel.isSyncing
                ? null
                : () async {
                    await settingsViewModel.simulateSupabaseSync();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(settingsViewModel.syncResult)),
                      );
                    }
                  },
          ),
          const Divider(),
          // Previously:
          // Center(
          //   child: Text(AppLocalizations.of(context)!.comingSoon, style: const TextStyle(fontSize: 24)),
          // ),
        ],
      ),
    );
  }
}
