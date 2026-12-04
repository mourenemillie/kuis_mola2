import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2/main.dart';

void main() {
  testWidgets('Menampilkan halaman Daftar Pengguna dan sapaan', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Daftar Pengguna'), findsOneWidget);
    expect(find.text('Halo, Hasna'), findsOneWidget);
  });
}
