import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:vita_pilot/main.dart';
import 'package:vita_pilot/ui/core/viewmodels/navigation_viewmodel.dart';

void main() {
  testWidgets('Vita-Pilot app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame, wrapping it with the required Provider.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => NavigationViewModel()),
        ],
        child: const VitaPilotApp(),
      ),
    );

    // Verify that the app loads and the router works without crashing.
    // We expect to find the LateralMenu or Dashboard container.
    await tester.pumpAndSettle(); // Wait for navigation animations to finish
    
    expect(find.text('Vita-Mental Home'), findsWidgets);
  });
}
