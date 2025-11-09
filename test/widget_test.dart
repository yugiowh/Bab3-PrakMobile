import 'package:flutter_test/flutter_test.dart';

import 'package:bab3/main.dart';

void main() {
  testWidgets('LatihanBabTigaApp Tab 1 shows expected texts', (WidgetTester tester) async {
    await tester.pumpWidget(const LatihanBabTigaApp());

    // Verify Tab 1 header and some contents from Latihan Dasar are present
    expect(find.text('Latihan 1: Column & Row'), findsOneWidget);
    expect(find.text('1. Teks Judul'), findsOneWidget);
    expect(find.text('Gambar Detail A'), findsOneWidget);
    expect(find.text('Lapisan Dasar'), findsOneWidget);
  });
}
