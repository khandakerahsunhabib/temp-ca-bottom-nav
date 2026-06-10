// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:temp_ca_bottom_nav/core/config/config.dart';
import 'package:temp_ca_bottom_nav/app.dart';
import 'package:temp_ca_bottom_nav/features/dashboard/presentation/bloc/navigation_bloc.dart';


void main() {
  setUp(() async {
    if (!sl.isRegistered<NavigationBloc>()) {
      sl.registerFactory(() => NavigationBloc());
    }
  });

  testWidgets('Bottom navigation switches pages successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    // Verify that the initial page is Home
    expect(find.text('Home Screen'), findsOneWidget);
    expect(find.text('Cart Screen'), findsNothing);

    // Tap on the Cart tab
    await tester.tap(find.text('Cart'));
    await tester.pumpAndSettle();

    // Verify that we switched to the Cart page
    expect(find.text('Cart Screen'), findsOneWidget);
    expect(find.text('Home Screen'), findsNothing);

    // Tap on the Settings tab
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    // Verify that we switched to the Settings page
    expect(find.text('Settings'), findsNWidgets(2)); // settings tab and settings page title
    expect(find.text('Cart Screen'), findsNothing);
  });
}


