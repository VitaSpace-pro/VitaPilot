// ignore_for_file: depend_on_referenced_packages

import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/repositories/promotions_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/main.dart';
import 'package:life_system/ui/core/viewmodels/navigation_viewmodel.dart';
import 'package:life_system/ui/core/viewmodels/promotion_banner_viewmodel.dart';
import 'package:life_system/ui/core/viewmodels/settings_viewmodel.dart';

class FakeLocalStorageForSmokeTest extends LocalStorageService {
  @override
  String? getContentLanguage() => 'en';

  @override
  bool getPromotionsEnabled() => true;

  @override
  List<Map<String, dynamic>> getCachedPromotions() => [];

  @override
  List<Map<String, dynamic>> getCachedPromotionsByDimension(int dimensionId) => [];
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    try {
      await Supabase.initialize(
        url: 'https://placeholder.supabase.co',
        publishableKey: 'placeholder-key',
      );
    } catch (_) {
      // Already initialized
    }
  });

  testWidgets('Life System app smoke test', (WidgetTester tester) async {
    final fakeStorage = FakeLocalStorageForSmokeTest();
    final fitnessRepo = FitnessRepository(fakeStorage);
    final promoRepo = PromotionsRepository(fakeStorage);
    final navVm = NavigationViewModel();
    final settingsVm = SettingsViewModel(fitnessRepo, fakeStorage);
    final promoVm = PromotionBannerViewModel(promoRepo, fakeStorage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<LocalStorageService>.value(value: fakeStorage),
          ChangeNotifierProvider<FitnessRepository>.value(value: fitnessRepo),
          ChangeNotifierProvider<PromotionsRepository>.value(value: promoRepo),
          ChangeNotifierProvider<NavigationViewModel>.value(value: navVm),
          ChangeNotifierProvider<SettingsViewModel>.value(value: settingsVm),
          ChangeNotifierProvider<PromotionBannerViewModel>.value(value: promoVm),
        ],
        child: const PilotApp(),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.byType(PilotApp), findsOneWidget);
  });
}
