import 'package:flutter_test/flutter_test.dart';
import 'package:uts_movie/main.dart';

void main() {
  testWidgets('App loads Movie App', (WidgetTester tester) async {

    // Build app
    await tester.pumpWidget(MyApp());

    // Cek apakah AppBar muncul
    expect(find.text('Movie App'), findsOneWidget);

    // Cek apakah search bar ada
    expect(find.text('Search movie...'), findsOneWidget);
  });
}