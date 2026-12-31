import 'package:ar_test/image_test.dart';
import 'package:ar_test/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // The AR view is a native platform view, so tests stub the platform side
  // and only cover the Flutter UI around it.
  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          SystemChannels.platform_views,
          (_) async => 0,
        );
  });

  testWidgets('image tracking page shows its starting status', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ImageTestPage()));

    expect(find.text('Image tracking test'), findsOneWidget);
    expect(find.text('Starting image tracking...'), findsOneWidget);
  });

  testWidgets('image tracking page can be reset', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ImageTestPage()));

    await tester.tap(find.text('Remove all'));
    await tester.pump();

    expect(find.text('Cleared. Point at an image again'), findsOneWidget);
  });

  testWidgets('surface placement page asks the user to scan', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ArTestPage()));

    expect(
      find.text('Move the phone slowly over a table or the floor'),
      findsOneWidget,
    );
  });
}
