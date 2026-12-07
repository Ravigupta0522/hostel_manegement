import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  testWidgets('StudentMessView renders cleanly without overflows and opens sheets',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.studentMess,
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Mess & Food'), findsOneWidget);
    expect(find.text('Central Dining Hall A'), findsOneWidget);
    expect(find.text("Today's Menu Overview"), findsOneWidget);
    expect(find.text("Tomorrow's Menu"), findsOneWidget);
    expect(find.text('Mess Timings & Information'), findsOneWidget);

    // Tap View Weekly Menu -> opens WeeklyMessView
    final weeklyBtn = find.text('View Weekly Menu');
    await tester.ensureVisible(weeklyBtn);
    await tester.tap(weeklyBtn);
    await tester.pumpAndSettle();
    expect(find.text('Weekly Mess Schedule'), findsOneWidget);
  });
}
