import 'package:cic_training/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network_image_mock/network_image_mock.dart';

void main() {
  group('Products Screen UI Tests', () {
    testWidgets('Should display AppBar title, Categories, and Search Icon', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;

      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(
          MaterialApp(home: Scaffold(body: HomeScreen())),
        );

        expect(find.text('Kicker'), findsOneWidget);
        expect(find.text('Explore'), findsOneWidget);
        expect(find.byIcon(Icons.search), findsOneWidget);
      });

      addTearDown(tester.view.resetPhysicalSize);
    });

    testWidgets('Should be able to enter text in the Search field', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 1.0;

      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(
          MaterialApp(home: Scaffold(body: HomeScreen())),
        );

        final searchField = find.byType(TextFormField);
        expect(searchField, findsOneWidget);

        await tester.enterText(searchField, 'Nike Air');
        await tester.pump();

        expect(find.text('Nike Air'), findsOneWidget);
      });

      addTearDown(tester.view.resetPhysicalSize);
    });
  });
}
