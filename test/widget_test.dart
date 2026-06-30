import 'package:flutter_test/flutter_test.dart';

import 'package:uhn_classmate/main.dart';
import 'package:uhn_classmate/services/jadwal_service.dart';

void main() {
  testWidgets('menampilkan halaman login UHN ClassMate', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(UhnClassMateApp(jadwalService: JadwalService()));

    expect(find.text('UHN ClassMate'), findsOneWidget);
    expect(find.text('Aplikasi Jadwal Kelas'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });
}
