import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/services/local_storage_service.dart';

class RestLoggerScreen extends StatefulWidget {
  final String moduleId;
  final String programId;

  const RestLoggerScreen({
    super.key,
    required this.moduleId,
    required this.programId,
  });

  @override
  State<RestLoggerScreen> createState() => _RestLoggerScreenState();
}

class _RestLoggerScreenState extends State<RestLoggerScreen> {
  final _hoursController = TextEditingController();
  bool _isSaving = false;

  @override
  void dispose() {
    _hoursController.dispose();
    super.dispose();
  }

  Future<void> _saveLog() async {
    final hoursText = _hoursController.text;
    final hours = double.tryParse(hoursText);
    
    if (hours == null || hours < 0 || hours > 24) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid number of hours (0-24)')),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final storage = context.read<LocalStorageService>();
    final entry = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'trackingModuleId': widget.moduleId,
      'programId': widget.programId,
      'date': DateTime.now().toIso8601String(),
      'value': hours,
      'unit': 'hours',
      'type': 'RestLogger',
    };

    await storage.saveTrackingLog(entry);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rest log saved successfully!')),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rest Logger'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'How many hours did you sleep last night?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _hoursController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Hours',
                border: OutlineInputBorder(),
                suffixText: 'hrs',
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _saveLog,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Save Log'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
