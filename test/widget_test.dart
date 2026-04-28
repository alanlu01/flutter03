import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter03ebook/main.dart';

void main() {
  testWidgets('AI ebook home page navigates to company list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('AI 產業地圖'), findsWidgets);
    expect(find.text('GPU、CPU、光通\nRubin × Agent'), findsOneWidget);
    expect(find.text('AI 公司清單'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('AI 公司清單'),
      250,
      scrollable: find.byType(Scrollable),
    );
    await tester.tap(find.text('AI 公司清單'));
    await tester.pumpAndSettle();

    expect(find.text('NVDA'), findsOneWidget);
    expect(find.text('AVGO'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('PLTR'),
      500,
      scrollable: find.byType(Scrollable),
    );

    expect(find.text('PLTR'), findsOneWidget);
  });

  testWidgets('AI ebook opens tab chapter page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.scrollUntilVisible(
      find.text('三大章節分頁'),
      250,
      scrollable: find.byType(Scrollable),
    );
    await tester.drag(find.byType(Scrollable), const Offset(0, -260));
    await tester.pumpAndSettle();

    await tester.tap(find.text('三大章節分頁'));
    await tester.pumpAndSettle();

    expect(find.text('設備股'), findsOneWidget);
    expect(find.text('軟體 Agent'), findsOneWidget);
    expect(find.text('關鍵趨勢'), findsOneWidget);

    await tester.tap(find.text('關鍵趨勢'));
    await tester.pumpAndSettle();

    expect(find.textContaining('CPU：資料處理'), findsOneWidget);
  });

  testWidgets('music button is available on home page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byIcon(Icons.music_note), findsOneWidget);
  });

  testWidgets('background music asset is bundled', (WidgetTester tester) async {
    final audio = await rootBundle.load('assets/audio/tech_bg.mp3');

    expect(audio.lengthInBytes, greaterThan(0));
  });
}
