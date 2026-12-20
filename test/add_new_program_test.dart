import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/add_new_program_screen.dart';
import 'package:life_system/ui/core/viewmodels/add_new_program_viewmodel.dart';
import 'package:life_system/ui/core/viewmodels/navigation_viewmodel.dart';

class _SuccessAddNewProgramViewModel extends AddNewProgramViewModel {
  _SuccessAddNewProgramViewModel(super.fitnessRepository, super.localStorageService);

  CatalogFitnessProgram? _fakeActivated;

  @override
  CatalogFitnessProgram? get activatedProgram => _fakeActivated;

  @override
  Future<bool> activateAndDownload({
    required String email,
    required String code,
  }) async {
    _fakeActivated = const CatalogFitnessProgram(
      fitnessProgramId: 30,
      programName: 'Full Body Express',
    );
    notifyListeners();
    return true;
  }
}

void main() {
  testWidgets('AddNewProgramScreen renders activation form and validates empty fields',
      (WidgetTester tester) async {
    final localStorageService = LocalStorageService();
    final fitnessRepository = FitnessRepository(localStorageService);
    final navigationViewModel = NavigationViewModel();
    final viewModel = AddNewProgramViewModel(
      fitnessRepository,
      localStorageService,
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: fitnessRepository),
          Provider.value(value: localStorageService),
          ChangeNotifierProvider.value(value: navigationViewModel),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: AddNewProgramScreen(viewModel: viewModel),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify UI components rendered
    expect(find.text('Activate Your Program'), findsOneWidget);
    expect(
      find.text(
        'Enter your email and activation code to download your personalized transformation program.',
      ),
      findsOneWidget,
    );
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('Activate and Download'), findsOneWidget);

    // Tap button without entering email or code
    await tester.tap(find.text('Activate and Download'));
    await tester.pumpAndSettle();

    // Verify validation error
    expect(find.text('Please enter both email and activation code.'), findsOneWidget);
  });

  group('AddNewProgramScreen success dialog', () {
    testWidgets(
      'should navigate to /downloaded_content when tapping View Program',
      (WidgetTester tester) async {
        final localStorageService = LocalStorageService();
        final fitnessRepository = FitnessRepository(localStorageService);
        final viewModel = _SuccessAddNewProgramViewModel(
          fitnessRepository,
          localStorageService,
        );

        final router = GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => AddNewProgramScreen(viewModel: viewModel),
            ),
            GoRoute(
              path: '/downloaded_content',
              builder: (context, state) => const Scaffold(
                body: Text('DOWNLOADED_CONTENT_ROUTE'),
              ),
            ),
          ],
        );

        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider.value(value: fitnessRepository),
              Provider.value(value: localStorageService),
            ],
            child: MaterialApp.router(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: const Locale('en'),
              routerConfig: router,
            ),
          ),
        );

        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField).at(0), 'user@example.com');
        await tester.enterText(find.byType(TextField).at(1), 'FIT-1234');
        await tester.tap(find.text('Activate and Download'));
        await tester.pumpAndSettle();

        expect(find.text('View Program'), findsOneWidget);
        await tester.tap(find.text('View Program'));
        await tester.pumpAndSettle();

        expect(find.text('DOWNLOADED_CONTENT_ROUTE'), findsOneWidget);
      },
    );
  });
}
