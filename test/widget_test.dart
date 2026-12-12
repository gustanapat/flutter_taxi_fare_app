import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_taxi_fare_app/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Shows splash, calculates the fare, and clears the form', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(412, 915);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const FlutterTaxiFareApp());
    expect(find.text('Taxi Fare Calculator'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('0.00'), findsOneWidget);

    final calculate = find.text('คำนวณค่าโดยสาร');
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('กรุณากรอกข้อมูลให้ครบถ้วน'), findsOneWidget);

    final distance = find.byType(TextField).at(0);
    final traffic = find.byType(TextField).at(1);
    await tester.enterText(distance, '25');
    await tester.enterText(traffic, '7');
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('224.50'), findsOneWidget);

    await tester.enterText(distance, '81.5');
    await tester.enterText(traffic, '0');
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('689.25'), findsOneWidget);

    await tester.enterText(distance, 'NaN');
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('กรุณากรอกระยะทางและเวลารถติดให้ถูกต้อง'), findsOneWidget);

    await tester.tap(find.text('ยกเลิก'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(distance).controller!.text, isEmpty);
    expect(tester.widget<TextField>(traffic).controller!.text, isEmpty);
    expect(find.text('0.00'), findsOneWidget);
  });
}
