import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking_system/main.dart';

void main() {
  testWidgets('App loads and displays Login page', (WidgetTester tester) async {
    await tester.pumpWidget(const HotelBookingApp());

    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
