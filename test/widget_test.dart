import 'package:flutter_test/flutter_test.dart';
import 'package:secure_http/main.dart';

void main() {
  testWidgets('aplikasi menampilkan halaman login', (tester) async {
    await tester.pumpWidget(const SecureHttpApp());
    expect(find.text('Selamat datang\nkembali!'), findsOneWidget);
    expect(find.text('Login akun'), findsOneWidget);
    expect(find.text('Masuk ke dashboard'), findsOneWidget);
  });
}
