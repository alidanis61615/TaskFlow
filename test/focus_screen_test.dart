import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/screens/focus_screen.dart';

void main() {
  testWidgets('Focus duration, pause and reset controls', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FocusScreen()));
    expect(find.text('25:00'), findsOneWidget);
    await tester.tap(find.text('5 dk'));
    await tester.pump();
    expect(find.text('05:00'), findsOneWidget);
    await tester.ensureVisible(find.text('Başlat'));
    await tester.tap(find.text('Başlat'));
    await tester.pump();
    expect(find.text('Duraklat'), findsOneWidget);
    await tester.tap(find.text('Duraklat'));
    await tester.pump();
    await tester.ensureVisible(find.text('Sıfırla'));
    await tester.tap(find.text('Sıfırla'));
    await tester.pump();
    expect(find.text('05:00'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
