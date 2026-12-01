import 'package:flutter_test/flutter_test.dart';
import 'package:mixmatch/app.dart';

void main() {
  testWidgets('Menampilkan SplashScreen awal dengan identitas MixMatch', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MixMatchApp());

    expect(find.text('MixMatch'), findsOneWidget);
    expect(find.text('Your Wardrobe, Your Style.'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Masuk dengan Google'), findsOneWidget);
  });
}
