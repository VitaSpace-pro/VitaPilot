import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/repositories/promotions_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/settings_screen.dart';
import 'package:life_system/ui/core/viewmodels/navigation_viewmodel.dart';
import 'package:life_system/ui/core/viewmodels/promotion_banner_viewmodel.dart';
import 'package:life_system/ui/core/viewmodels/settings_viewmodel.dart';
import 'package:life_system/ui/core/widgets/promotion_banner_card.dart';

class FakeStorageForWidgetTest extends LocalStorageService {
  bool promotionsEnabled = true;
  bool isPurchased = true;
  List<Map<String, dynamic>> promos = [];

  @override
  bool getPromotionsEnabled() => promotionsEnabled;

  @override
  Future<void> savePromotionsEnabled(bool enabled) async {
    promotionsEnabled = enabled;
  }

  @override
  bool hasPurchasedPrograms() => isPurchased;

  @override
  List<Map<String, dynamic>> getCachedPromotions() => promos;

  @override
  List<Map<String, dynamic>> getCachedPromotionsByDimension(int dimensionId) {
    return promos.where((p) => p['dimension_id'] == dimensionId).toList();
  }

  @override
  Future<void> clearPromotions() async {
    promos.clear();
  }

  @override
  String? getContentLanguage() => 'en';
}

void main() {
  testWidgets('PromotionBannerCard displays promotional info and can be dismissed',
      (WidgetTester tester) async {
    final fakeStorage = FakeStorageForWidgetTest();
    fakeStorage.promos = [
      {
        'id': 1,
        'program_id': 101,
        'dimension_id': 1,
        'title_key': 'Mindful Mornings',
        'description_key': 'A transformative daily routine.',
        'priority': 1,
        'is_active': true,
      }
    ];

    final promoRepo = PromotionsRepository(fakeStorage);
    final promoVm = PromotionBannerViewModel(promoRepo, fakeStorage);
    final navVm = NavigationViewModel();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<LocalStorageService>.value(value: fakeStorage),
          ChangeNotifierProvider<PromotionsRepository>.value(value: promoRepo),
          ChangeNotifierProvider<PromotionBannerViewModel>.value(value: promoVm),
          ChangeNotifierProvider<NavigationViewModel>.value(value: navVm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(
            body: PromotionBannerCard(dimensionId: 1),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify banner content is rendered
    expect(find.text('Mindful Mornings'), findsOneWidget);
    expect(find.text('A transformative daily routine.'), findsOneWidget);
    expect(find.textContaining('Featured Program'), findsOneWidget);
    expect(find.textContaining('Discover'), findsOneWidget);

    // Verify close icon exists and tap it to dismiss
    expect(find.byIcon(Icons.close), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    // Banner should now be collapsed/dismissed
    expect(find.text('Mindful Mornings'), findsNothing);
  });

  testWidgets('PromotionBannerCard collapses when no promotions exist for dimension',
      (WidgetTester tester) async {
    final fakeStorage = FakeStorageForWidgetTest();
    fakeStorage.promos = []; // Empty

    final promoRepo = PromotionsRepository(fakeStorage);
    final promoVm = PromotionBannerViewModel(promoRepo, fakeStorage);
    final navVm = NavigationViewModel();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<LocalStorageService>.value(value: fakeStorage),
          ChangeNotifierProvider<PromotionsRepository>.value(value: promoRepo),
          ChangeNotifierProvider<PromotionBannerViewModel>.value(value: promoVm),
          ChangeNotifierProvider<NavigationViewModel>.value(value: navVm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(
            body: PromotionBannerCard(dimensionId: 2),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.byType(Card), findsNothing);
  });

  testWidgets('SettingsScreen includes Program Promotions switch and updates state',
      (WidgetTester tester) async {
    final fakeStorage = FakeStorageForWidgetTest();
    fakeStorage.promotionsEnabled = true;

    final fitnessRepo = FitnessRepository(fakeStorage);
    final settingsVm = SettingsViewModel(fitnessRepo, fakeStorage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsViewModel>.value(value: settingsVm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: SettingsScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify promotions setting is visible
    expect(find.text('Program Promotions'), findsOneWidget);
    expect(find.text('Show advertisements and recommendations for new programs'), findsOneWidget);

    // Find and toggle the switch
    final switchFinder = find.widgetWithText(SwitchListTile, 'Program Promotions');
    expect(switchFinder, findsOneWidget);

    await tester.tap(switchFinder);
    await tester.pumpAndSettle();

    expect(settingsVm.promotionsEnabled, isFalse);
    expect(fakeStorage.promotionsEnabled, isFalse);
  });

  testWidgets('SettingsScreen disables promotions switch with lock for free users',
      (WidgetTester tester) async {
    final fakeStorage = FakeStorageForWidgetTest();
    fakeStorage.isPurchased = false; // Free user only
    fakeStorage.promotionsEnabled = true;

    final fitnessRepo = FitnessRepository(fakeStorage);
    final settingsVm = SettingsViewModel(fitnessRepo, fakeStorage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsViewModel>.value(value: settingsVm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: SettingsScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify locked subtitle and lock icon are present
    expect(find.text('Available after purchasing your first program'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);

    // Verify switch is disabled (onChanged is null)
    final switchTile = tester.widget<SwitchListTile>(
      find.widgetWithText(SwitchListTile, 'Program Promotions'),
    );
    expect(switchTile.onChanged, isNull);
    expect(switchTile.value, isTrue);

    // Attempting to toggle does not change state
    await tester.tap(find.widgetWithText(SwitchListTile, 'Program Promotions'));
    await tester.pumpAndSettle();

    expect(settingsVm.promotionsEnabled, isTrue);
    expect(fakeStorage.promotionsEnabled, isTrue);
  });
}

