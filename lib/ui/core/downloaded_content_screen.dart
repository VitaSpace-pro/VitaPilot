import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_pilot/ui/core/viewmodels/navigation_viewmodel.dart';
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

    setState(() {
      _myPrograms = programs;
      _programsContent = contentMap;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Downloaded Content (Test)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '--- MY PROGRAMS BOX ---',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            if (_myPrograms.isEmpty) const Text('No programs found in my_programs_box.'),
            for (var program in _myPrograms)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(program.toString()),
              ),
            const SizedBox(height: 32),
            const Text(
              '--- PROGRAM CONTENT BOXES ---',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            if (_programsContent.isEmpty) const Text('No program contents found.'),
            for (var entry in _programsContent.entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Program ID: ${entry.key}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(entry.value.toString()),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  context.read<NavigationViewModel>().selectBottomNavIndex(1);
                  context.go('/teachings');
                },
                child: const Text('Go to Teachings'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
