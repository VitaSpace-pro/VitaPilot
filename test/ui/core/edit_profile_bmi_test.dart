import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/edit_profile_screen.dart';
import 'package:life_system/ui/core/viewmodels/settings_viewmodel.dart';

class _InMemoryProfileStorage extends LocalStorageService {
  double? savedWeightKg;
  double? savedHeightCm;
  double? savedBmi;

  _InMemoryProfileStorage({
    this.savedWeightKg,
    this.savedHeightCm,
    this.savedBmi,
  });

  @override
  String? getContentLanguage() => 'en';

  @override
  bool getPromotionsEnabled() => true;

  @override
  double? getSavedUserWeightKg() => savedWeightKg;

  @override
  double getUserWeightKg() => savedWeightKg ?? 70.0;

  @override
  Future<void> saveUserWeightKg(double weight) async {
    savedWeightKg = weight;
  }

  @override
  double? getUserHeightCm() => savedHeightCm;

  @override
  Future<void> saveUserHeightCm(double heightCm) async {
    savedHeightCm = heightCm;
  }

  @override
  double? getUserBmi() => savedBmi;

  @override
  Future<void> saveUserBmi(double bmi) async {
    savedBmi = bmi;
  }
}

void main() {
  group('LocalStorageService', () {
    late Directory tempDir;
    late LocalStorageService storage;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      tempDir = await Directory.systemTemp.createTemp('hive_profile_bmi_test_');
      storage = LocalStorageService();
      await storage.init(tempDir.path);
    });

    tearDown(() async {
      await Hive.close();
      try {
        await tempDir.delete(recursive: true);
      } catch (_) {}
    });

    test('should calculate BMI rounded to one decimal place and reject invalid inputs', () {
      expect(
        LocalStorageService.calculateBmi(weightKg: 70, heightCm: 175),
        22.9,
      );
      expect(
        LocalStorageService.calculateBmi(weightKg: 82.5, heightCm: 180),
        25.5,
      );
      expect(
        LocalStorageService.calculateBmi(weightKg: 0, heightCm: 175),
        isNull,
      );
      expect(
        LocalStorageService.calculateBmi(weightKg: 70, heightCm: -10),
        isNull,
      );
      expect(
        LocalStorageService.calculateBmi(weightKg: null, heightCm: 175),
        isNull,
      );
    });

    test('should persist and read weight, height, and calculated BMI in settings_box', () async {
      expect(storage.getSavedUserWeightKg(), isNull);
      expect(storage.getUserWeightKg(), 70.0);
      expect(storage.getUserHeightCm(), isNull);
      expect(storage.getUserBmi(), isNull);

      final bmi = await storage.saveUserBodyMetrics(
        weightKg: 76.5,
        heightCm: 180,
      );

      expect(bmi, 23.6);
      expect(storage.getSavedUserWeightKg(), 76.5);
      expect(storage.getUserWeightKg(), 76.5);
      expect(storage.getUserHeightCm(), 180.0);
      expect(storage.getUserBmi(), 23.6);
    });
  });

  group('SettingsViewModel', () {
    test('should load persisted body metrics and notify listeners on saveBodyMetrics', () async {
      final storage = _InMemoryProfileStorage(
        savedWeightKg: 68,
        savedHeightCm: 170,
        savedBmi: 23.5,
      );
      final fitnessRepo = FitnessRepository(storage);
      final vm = SettingsViewModel(fitnessRepo, storage);

      expect(vm.userWeightKg, 68.0);
      expect(vm.userHeightCm, 170.0);
      expect(vm.userBmi, 23.5);

      var notified = 0;
      vm.addListener(() => notified++);

      final savedBmi = await vm.saveBodyMetrics(weightKg: 80, heightCm: 180);

      expect(savedBmi, 24.7);
      expect(vm.userWeightKg, 80.0);
      expect(vm.userHeightCm, 180.0);
      expect(vm.userBmi, 24.7);
      expect(storage.savedWeightKg, 80.0);
      expect(storage.savedHeightCm, 180.0);
      expect(storage.savedBmi, 24.7);
      expect(notified, 1);
    });
  });

  group('EditProfileScreen', () {
    Widget buildTestApp(SettingsViewModel vm) {
      return ChangeNotifierProvider<SettingsViewModel>.value(
        value: vm,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: EditProfileScreen(),
        ),
      );
    }

    testWidgets('should prefill saved weight, height, and BMI and recalculate BMI live on input', (tester) async {
      final storage = _InMemoryProfileStorage(
        savedWeightKg: 70,
        savedHeightCm: 175,
        savedBmi: 22.9,
      );
      final vm = SettingsViewModel(FitnessRepository(storage), storage);

      await tester.pumpWidget(buildTestApp(vm));
      await tester.pumpAndSettle();

      final weightField = tester.widget<TextFormField>(
        find.byKey(const Key('edit_profile_weight_field')),
      );
      final heightField = tester.widget<TextFormField>(
        find.byKey(const Key('edit_profile_height_field')),
      );
      final bmiField = tester.widget<TextFormField>(
        find.byKey(const Key('edit_profile_bmi_field')),
      );

      expect(weightField.controller?.text, '70');
      expect(heightField.controller?.text, '175');
      expect(bmiField.controller?.text, '22.9');

      // Update weight using comma decimal separator and verify live BMI recalculation
      await tester.enterText(find.byKey(const Key('edit_profile_weight_field')), '82,5');
      await tester.enterText(find.byKey(const Key('edit_profile_height_field')), '180');
      await tester.pump();

      expect(bmiField.controller?.text, '25.5');

      // Scroll to Save button and save
      final saveButton = find.byKey(const Key('edit_profile_save_button'));
      await tester.ensureVisible(saveButton);
      await tester.tap(saveButton);
      await tester.pumpAndSettle();

      expect(storage.savedWeightKg, 82.5);
      expect(storage.savedHeightCm, 180.0);
      expect(storage.savedBmi, 25.5);
      expect(find.text('Profile saved'), findsOneWidget);
    });

    testWidgets('should show validation errors and skip saving when weight or height is invalid', (tester) async {
      final storage = _InMemoryProfileStorage();
      final vm = SettingsViewModel(FitnessRepository(storage), storage);

      await tester.pumpWidget(buildTestApp(vm));
      await tester.pumpAndSettle();

      final saveButton = find.byKey(const Key('edit_profile_save_button'));
      await tester.ensureVisible(saveButton);
      await tester.tap(saveButton);
      await tester.pumpAndSettle();

      expect(find.text('Enter a valid weight in kg'), findsOneWidget);
      expect(find.text('Enter a valid height in cm'), findsOneWidget);
      expect(storage.savedWeightKg, isNull);
      expect(storage.savedHeightCm, isNull);
      expect(storage.savedBmi, isNull);
    });
  });
}
