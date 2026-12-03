import 'package:flutter_test/flutter_test.dart';
import 'package:galitravel_mobile/main.dart';

void main() {
  testWidgets('App renders home screen smoke test', (WidgetTester tester) async {
    // Build aplikasi utama
    await tester.pumpWidget(const FlightBookingWhiteLabelApp());
    await tester.pumpAndSettle();

    // Verifikasi elemen utama halaman beranda tampil
    expect(find.text('Cari Tiket Pesawat'), findsOneWidget);
  });
}