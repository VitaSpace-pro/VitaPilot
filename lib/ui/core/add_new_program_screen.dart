import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/viewmodels/add_new_program_viewmodel.dart';

class AddNewProgramScreen extends StatefulWidget {
  final AddNewProgramViewModel? viewModel;

  const AddNewProgramScreen({super.key, this.viewModel});

  @override
  State<AddNewProgramScreen> createState() => _AddNewProgramScreenState();
}

class _AddNewProgramScreenState extends State<AddNewProgramScreen> {
  final _emailController = TextEditingController();
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _showSuccessDialog(
    BuildContext context,
    String programName,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          l10n.programActivatedSuccess,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(
          programName,
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.close),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              context.push('/downloaded_content');
            },
            child: Text(l10n.viewProgram),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    Widget buildContent() {
      return Consumer<AddNewProgramViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.addNewProgram),
            ),
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 450),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.activateYourProgram,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.activateProgramSubtitle,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),
                        TextField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: l10n.emailAddress,
                            hintText: 'name@example.com',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _codeController,
                          textCapitalization: TextCapitalization.characters,
                          decoration: InputDecoration(
                            labelText: l10n.activationCode,
                            hintText: 'e.g. FIT-1234',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (viewModel.errorMessage != null) ...[
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.red.shade200),
                            ),
                            child: Text(
                              viewModel.errorMessage!,
                              style: TextStyle(
                                color: Colors.red.shade800,
                                fontSize: 13,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                        SizedBox(
                          height: 52,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF3EDF7),
                              foregroundColor: const Color(0xFF6750A4),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(28),
                                side: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                            ),
                            onPressed: viewModel.isLoading
                                ? null
                                : () async {
                                    final success = await viewModel.activateAndDownload(
                                      email: _emailController.text,
                                      code: _codeController.text,
                                    );
                                    if (success && context.mounted) {
                                      final progName = viewModel.activatedProgram?.name ?? '';
                                      _showSuccessDialog(context, progName, l10n);
                                    }
                                  },
                            child: viewModel.isLoading
                                ? const SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : Text(
                                    l10n.activateAndDownload,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                        if (viewModel.isLoading) ...[
                          const SizedBox(height: 20),
                          if (viewModel.isDownloadingMedia) ...[
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: viewModel.downloadProgress > 0 ? viewModel.downloadProgress : null,
                                backgroundColor: Colors.grey.shade200,
                                color: Colors.deepPurple,
                                minHeight: 6,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              viewModel.downloadStatus.isNotEmpty
                                  ? '${l10n.downloadingMedia} (${viewModel.downloadStatus})'
                                  : l10n.downloadingMedia,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ] else ...[
                            Text(
                              l10n.activatingProgram,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      );
    }

    if (widget.viewModel != null) {
      return ChangeNotifierProvider.value(
        value: widget.viewModel!,
        child: buildContent(),
      );
    }

    return ChangeNotifierProvider(
      create: (context) => AddNewProgramViewModel(
        context.read<FitnessRepository>(),
        context.read<LocalStorageService>(),
      ),
      child: buildContent(),
    );
  }
}
