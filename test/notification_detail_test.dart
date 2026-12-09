import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  testWidgets(
      'NotificationDetailView renders leave approval token card cleanly without overflow',
      (WidgetTester tester) async {
    Get.reset();
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.studentNotificationDetail,
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notification Details'), findsOneWidget);
    expect(find.text('Leave'), findsOneWidget);
    expect(find.text('Marked as Read'), findsOneWidget);
    expect(find.text('Your leave request has been approved'), findsOneWidget);
    expect(find.text('22 Oct 2026 | 10:15 AM'), findsOneWidget);
    expect(find.text('#LV-2026-0891'), findsOneWidget);
    expect(find.text('DIGITAL OUTPASS TOKEN'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Token ID'), findsOneWidget);
    expect(find.text('#OP-8821'), findsOneWidget);
    expect(find.text('View Leave Request Details'), findsOneWidget);
    expect(find.text('Back to Notifications'), findsOneWidget);
  });

  testWidgets(
      'Tapping Fees urgent notification from NotificationsView opens Fees NotificationDetailView',
      (WidgetTester tester) async {
    Get.reset();
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.studentNotifications,
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Your hostel fee payment is due'));
    await tester.pumpAndSettle();

    expect(find.text('Notification Details'), findsOneWidget);
    expect(find.text('SEMESTER FEE INVOICE'), findsOneWidget);
    expect(find.text('Due Soon'), findsOneWidget);
    expect(find.text('Go to Dashboard & Pay Fee'), findsOneWidget);
  });
}
