import 'package:flutter_test/flutter_test.dart';
import 'package:swd_project/core/di/injection.dart';
import 'package:swd_project/main.dart';

void main() {
  setUpAll(() {
    // Initialize dependencies
    configureDependencies();
  });

  testWidgets('App renders splash screen successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the Splash Screen elements are displayed
    expect(find.text('SWD PROJECT'), findsOneWidget);
    expect(find.text('Clean Architecture • Flutter'), findsOneWidget);

    // Advance virtual time by 2 seconds to complete the delayed transition
    await tester.pump(const Duration(seconds: 2));
    
    // Settle the navigation transition to the Home Screen
    await tester.pumpAndSettle();
  });
}
