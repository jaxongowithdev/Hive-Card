import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:user_screen/user_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('welcome opens the shelf, cupboards, and door', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ProviderScope(child: UserScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Hive Card'), findsOneWidget);
    expect(find.text('Open the hive'), findsOneWidget);
    expect(find.text('SKIP'), findsOneWidget);

    await tester.tap(find.text('Open the hive'));
    await tester.pumpAndSettle();

    expect(find.text('this week’s check'), findsOneWidget);
    expect(find.text('THE SUPERS'), findsOneWidget);
    expect(find.text('No frames in the super yet.'), findsOneWidget);
    expect(find.text('hang a frame >'), findsOneWidget);
    expect(find.text('IN THE COMB'), findsOneWidget);
    expect(find.textContaining('Saturday'), findsOneWidget);

    await tester.tap(find.text('SUPER'));
    await tester.pumpAndSettle();
    expect(find.text('No supers yet'), findsOneWidget);
    expect(
      find.text('Start a deep super, a medium super, or a shallow super.'),
      findsOneWidget,
    );

    await tester.tap(find.text('PIN'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing starred'), findsOneWidget);

    await tester.tap(find.text('FLOW'));
    await tester.pumpAndSettle();
    expect(find.text('The flow is clear'), findsOneWidget);

    await tester.tap(find.text('GATE'));
    await tester.pumpAndSettle();
    expect(find.text('Day wax'), findsOneWidget);
    expect(find.text('Night hive'), findsOneWidget);
    expect(find.text('Match the phone'), findsOneWidget);
    expect(find.text('Export hive'), findsOneWidget);
    expect(find.text('Restore hive'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Version 1.0.0  ·  Offline hive log'),
      120,
    );
    expect(find.text('Version 1.0.0  ·  Offline hive log'), findsOneWidget);
    expect(find.text('No account. No tracking. Local only.'), findsOneWidget);
  });

  testWidgets('a cupboard can hold a jar on the week', (tester) async {
    tester.view.physicalSize = const Size(430, 2600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ProviderScope(child: UserScreen()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SKIP'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('+ new super'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Willow');
    await tester.tap(find.text('save this super >'));
    await tester.pumpAndSettle();

    expect(find.text('Willow'), findsWidgets);

    await tester.tap(find.text('hang a frame >'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Brood frame');
    await tester.tap(find.text('save this frame >'));
    await tester.pumpAndSettle();

    expect(find.text('Brood frame'), findsOneWidget);
    expect(find.text('No frames in the super yet.'), findsNothing);
  });
}
