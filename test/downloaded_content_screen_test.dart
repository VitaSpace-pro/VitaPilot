import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/data/repositories/fitness_repository.dart';
import 'package:vita_pilot/data/services/local_storage_service.dart';
import 'package:vita_pilot/l10n/app_localizations.dart';
import 'package:vita_pilot/ui/core/downloaded_content_screen.dart';
import 'package:vita_pilot/ui/core/settings_screen.dart';
import 'package:vita_pilot/ui/core/viewmodels/settings_viewmodel.dart';

class FakeLocalStorageService extends LocalStorageService {
  final List<Map<String, dynamic>> fakePrograms;
  final Map<String, Map<String, dynamic>> fakeContents;

  FakeLocalStorageService({
    List<Map<String, dynamic>>? fakePrograms,
    this.fakeContents = const {},
  }) : fakePrograms = fakePrograms ?? [];

  @override
  List<Map<String, dynamic>> getMyPrograms() => fakePrograms;

  @override
  Future<Map<String, dynamic>?> getProgramContent(String programId) async =>
      fakeContents[programId];

  @override
  String? getContentLanguage() => 'en';

  @override
  bool getPromotionsEnabled() => true;

  @override
  Future<void> updateProgramStatus(String programId, String executionStatus) async {
    final index = fakePrograms.indexWhere((p) => p['id'] == programId);
    if (index != -1) {
      fakePrograms[index]['execution_status'] = executionStatus;
    }
  }
}

void main() {
  testWidgets('SettingsScreen displays View Downloaded Programs option',
      (WidgetTester tester) async {
    final fakeStorage = FakeLocalStorageService();
    final fitnessRepository = FitnessRepository(fakeStorage);
    final settingsViewModel = SettingsViewModel(fitnessRepository, fakeStorage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsViewModel>.value(value: settingsViewModel),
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

    expect(find.text('View Downloaded Programs'), findsOneWidget);
    expect(find.byIcon(Icons.folder_special_outlined), findsOneWidget);
  });

  testWidgets('DownloadedContentScreen displays empty state when no programs downloaded',
      (WidgetTester tester) async {
    final fakeStorage = FakeLocalStorageService();

    await tester.pumpWidget(
      Provider<LocalStorageService>.value(
        value: fakeStorage,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: DownloadedContentScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('View Downloaded Programs'), findsOneWidget);
    expect(find.text('Downloaded Programs Summary'), findsOneWidget);
    expect(find.text('No downloaded programs found.'), findsOneWidget);
    expect(find.text('Program Content Details'), findsOneWidget);
    expect(find.text('No program content found.'), findsOneWidget);
  });

  testWidgets('DownloadedContentScreen renders downloaded programs with dimension and execution status',
      (WidgetTester tester) async {
    final fakeStorage = FakeLocalStorageService(
      fakePrograms: [
        {
          'id': 'test-prog-1',
          'dimension': 'fitness',
          'dimension_id': 2,
          'item_type': 'catalog_fitness_programs',
          'title': 'Test Full Body Plan',
          'execution_status': 'active',
        }
      ],
      fakeContents: {
        'test-prog-1': {
          'id': 'test-prog-1',
          'name': 'Test Full Body Plan',
          'exercises_count': 5,
        }
      },
    );

    await tester.pumpWidget(
      Provider<LocalStorageService>.value(
        value: fakeStorage,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: DownloadedContentScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('ID: test-prog-1'), findsOneWidget);
    expect(find.byType(SelectableText), findsNWidgets(2));
    expect(find.textContaining('fitness'), findsOneWidget);
    expect(find.textContaining('active'), findsOneWidget);
    expect(find.textContaining('Test Full Body Plan'), findsAtLeastNWidgets(1));
    expect(find.textContaining('exercises_count'), findsOneWidget);
  });
}
