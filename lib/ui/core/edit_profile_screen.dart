import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/viewmodels/settings_viewmodel.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _weightController;
  late final TextEditingController _heightController;
  late final TextEditingController _bmiController;

  @override
  void initState() {
    super.initState();
    final settingsVm = context.read<SettingsViewModel>();
    _weightController = TextEditingController(
      text: _formatMetric(settingsVm.userWeightKg),
    );
    _heightController = TextEditingController(
      text: _formatMetric(settingsVm.userHeightCm),
    );
    final initialBmi = settingsVm.userBmi ??
        LocalStorageService.calculateBmi(
          weightKg: settingsVm.userWeightKg,
          heightCm: settingsVm.userHeightCm,
        );
    _bmiController = TextEditingController(
      text: initialBmi != null ? initialBmi.toStringAsFixed(1) : '',
    );
  }

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    _bmiController.dispose();
    super.dispose();
  }

  String _formatMetric(double? value) {
    if (value == null) return '';
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }

  double? _parsePositiveDouble(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) return null;
    final parsed = double.tryParse(normalized);
    if (parsed == null || parsed <= 0) return null;
    return parsed;
  }

  void _recalculateBmi() {
    final weightKg = _parsePositiveDouble(_weightController.text);
    final heightCm = _parsePositiveDouble(_heightController.text);
    final bmi = LocalStorageService.calculateBmi(
      weightKg: weightKg,
      heightCm: heightCm,
    );
    final nextText = bmi != null ? bmi.toStringAsFixed(1) : '';
    if (_bmiController.text != nextText) {
      setState(() {
        _bmiController.text = nextText;
      });
    }
  }

  Future<void> _saveProfile() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final weightKg = _parsePositiveDouble(_weightController.text)!;
    final heightCm = _parsePositiveDouble(_heightController.text)!;
    final savedBmi = await context.read<SettingsViewModel>().saveBodyMetrics(
          weightKg: weightKg,
          heightCm: heightCm,
        );

    if (!mounted) return;
    if (savedBmi != null) {
      setState(() {
        _bmiController.text = savedBmi.toStringAsFixed(1);
      });
    }
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.profileSaved)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.editProfile),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: l10n.firstName),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: l10n.lastName),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: l10n.gender),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: l10n.age),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const Key('edit_profile_weight_field'),
                controller: _weightController,
                decoration: InputDecoration(labelText: l10n.weightKg),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => _recalculateBmi(),
                validator: (value) {
                  if (_parsePositiveDouble(value ?? '') == null) {
                    return l10n.invalidWeightError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const Key('edit_profile_height_field'),
                controller: _heightController,
                decoration: InputDecoration(labelText: l10n.heightCm),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => _recalculateBmi(),
                validator: (value) {
                  if (_parsePositiveDouble(value ?? '') == null) {
                    return l10n.invalidHeightError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const Key('edit_profile_bmi_field'),
                controller: _bmiController,
                readOnly: true,
                decoration: InputDecoration(labelText: l10n.bmi),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: l10n.password),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: l10n.city),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: l10n.distanceUnit),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: l10n.temperatureUnit),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                key: const Key('edit_profile_save_button'),
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  l10n.saveProfile,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
