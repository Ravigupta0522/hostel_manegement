import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/modules/student/dashboard/widgets/student_quick_actions.dart';
import 'package:food_delivery_app/modules/student/dashboard/controllers/student_dashboard_controller.dart';

void main() {
  testWidgets('Tap Attendance in StudentQuickActions opens Attendance screen',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    Get.put(StudentDashboardController());

    await tester.pumpWidget(
      GetMaterialApp(
        home: const Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: StudentQuickActions(),
            ),
          ),
        ),
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    // Tap Attendance in Quick Actions
    await tester.tap(find.text('Attendance'));
    await tester.pumpAndSettle();

    expect(find.text('CUMULATIVE STANDING'), findsOneWidget);
    expect(find.text('87%'), findsOneWidget);
    expect(find.text('October 2026'), findsOneWidget);

    // Scroll to day 19 and tap it
    final day19 = find.text('19').first;
    await tester.ensureVisible(day19);
    await tester.tap(day19);
    await tester.pumpAndSettle();
    expect(find.text('Absent • Missed'), findsOneWidget);

    // Scroll to Absent filter tab and tap it
    final absentTab = find.text('Absent (2)');
    await tester.ensureVisible(absentTab);
    await tester.tap(absentTab);
    await tester.pumpAndSettle();
    expect(find.text('Curfew Roll-Call Missed'), findsOneWidget);
  });
}
