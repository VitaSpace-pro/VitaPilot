import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/data/services/local_storage_service.dart';

class DownloadedContentScreen extends StatefulWidget {
  const DownloadedContentScreen({super.key});

  @override
  State<DownloadedContentScreen> createState() => _DownloadedContentScreenState();
}

class _DownloadedContentScreenState extends State<DownloadedContentScreen> {
  List<Map<String, dynamic>> _myPrograms = [];
  Map<String, Map<String, dynamic>> _programsContent = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  Future<void> _loadContent() async {
    final storage = context.read<LocalStorageService>();
    
    final programs = storage.getMyPrograms();
    final Map<String, Map<String, dynamic>> contentMap = {};
    
    for (var program in programs) {
      final id = program['id'].toString();
      final content = await storage.getProgramContent(id);
      if (content != null) {
        contentMap[id] = content;
      }
    }

    if (mounted) {
      setState(() {
        _myPrograms = programs;
        _programsContent = contentMap;
        _isLoading = false;
      });
    }
  }

  String _formatJson(dynamic value) {
    try {
      return const JsonEncoder.withIndent('  ').convert(value);
    } catch (_) {
      return value.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.viewDownloadedPrograms)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.viewDownloadedPrograms),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.downloadedProgramsSummary,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            if (_myPrograms.isEmpty)
              Text(
                l10n.noDownloadedPrograms,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            for (var program in _myPrograms)
              Card(
                margin: const EdgeInsets.symmetric(vertical: 4.0),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: SelectableText(
                    _formatJson(program),
                    style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
                  ),
                ),
              ),
            const SizedBox(height: 24),
            Text(
              l10n.programContentDetails,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            if (_programsContent.isEmpty)
              Text(
                l10n.noProgramContentFound,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            for (var entry in _programsContent.entries)
              Card(
                margin: const EdgeInsets.symmetric(vertical: 8.0),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ID: ${entry.key}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Divider(),
                      SelectableText(
                        _formatJson(entry.value),
                        style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
