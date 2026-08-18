import 'package:flutter_test/flutter_test.dart';
import 'package:parcel_app/main.dart';

void main() {
  testWidgets('App boots to the splash screen', (tester) async {
    await tester.pumpWidget(const ParcelApp());
    expect(find.text('Parcel'), findsOneWidget);
  });
}
