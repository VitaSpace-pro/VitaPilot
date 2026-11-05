import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/data/repositories/fitness_repository.dart';
import 'package:vita_pilot/data/services/local_storage_service.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/ui/core/add_new_program_screen.dart';
import 'package:vita_pilot/ui/core/viewmodels/add_new_program_viewmodel.dart';
import 'package:vita_pilot/ui/core/viewmodels/navigation_viewmodel.dart';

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
}
