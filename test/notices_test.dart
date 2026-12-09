import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/modules/student/dashboard/controllers/student_dashboard_controller.dart';
import 'package:food_delivery_app/modules/student/dashboard/widgets/student_recent_notices_card.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  testWidgets(
      'StudentNoticesView renders cleanly, filters notices, and marks read',
      (WidgetTester tester) async {
    Get.reset();
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.studentNotices,
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notice Board'), findsOneWidget);
    expect(find.text('Important Notices & Announcements'), findsOneWidget);
    expect(find.text('8 Total'), findsOneWidget);
    expect(find.text('3 Unread'), findsOneWidget);
    expect(find.text('Pinned Notices'), findsOneWidget);
    expect(find.text('All Announcements'), findsOneWidget);
    expect(find.text('Mandatory Water Tank Maintenance & Supply Disruption'),
        findsOneWidget);

    // Tap View Details on pinned notice -> opens Notice Details screen & decrements Unread count
    await tester.tap(find.text('View Details').first);
    await tester.pumpAndSettle();
    expect(find.text('Notice Details'), findsOneWidget);
    final backBtn = find.text('Back to Notices');
    await tester.ensureVisible(backBtn);
    await tester.tap(backBtn);
    await tester.pumpAndSettle();
    expect(find.text('2 Unread'), findsOneWidget);

    // Search for Diwali -> filters list cleanly
    await tester.enterText(find.byType(TextField), 'Diwali');
    await tester.pumpAndSettle();
    expect(find.text('Special Diwali Dinner Menu & Guest Pass Registration'),
        findsOneWidget);
    expect(find.text('Mandatory Water Tank Maintenance & Supply Disruption'),
        findsNothing);

    // Clear search and tap Mark All as Read -> 0 Unread
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark All as Read'));
    await tester.pumpAndSettle();
    expect(find.text('0 Unread'), findsOneWidget);
  });

  testWidgets('Dashboard Recent Notices View All opens StudentNoticesView',
      (WidgetTester tester) async {
    Get.reset();
    Get.put(StudentDashboardController());
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        getPages: AppPages.pages,
        home: const Scaffold(
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: StudentRecentNoticesCard(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('View All'));
    await tester.pumpAndSettle();

    expect(find.text('Notice Board'), findsOneWidget);
    expect(find.text('Important Notices & Announcements'), findsOneWidget);
  });
}
