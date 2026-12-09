import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  testWidgets(
      'NoticeDetailView renders header, body paragraphs, and opens attachment preview',
      (WidgetTester tester) async {
    Get.reset();
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.studentNoticeDetail,
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notice Details'), findsOneWidget);
    expect(find.text('Hostel Updates'), findsOneWidget);
    expect(find.text('Urgent'), findsOneWidget);
    expect(find.text('Pinned'), findsOneWidget);
    expect(find.text('Mandatory Water Tank Maintenance & Supply Disruption'),
        findsOneWidget);
    expect(find.text('Issued by: Chief Warden Office, Sunrise Hostel'),
        findsOneWidget);
    expect(find.text('Attachment'), findsOneWidget);
    expect(find.text('Water_Maintenance_Schedule_Oct2026.pdf'), findsOneWidget);
    expect(find.text('Back to Notices'), findsOneWidget);

    // Tap View attachment preview button
    final viewBtn = find.text('View');
    await tester.ensureVisible(viewBtn);
    await tester.tap(viewBtn);
    await tester.pumpAndSettle();
    expect(find.text('SUNRISE HOSTEL • OFFICIAL CIRCULAR'), findsOneWidget);

    // Close preview sheet and test Download button
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    final downloadBtn = find.text('Download');
    await tester.ensureVisible(downloadBtn);
    await tester.tap(downloadBtn);
    await tester.pumpAndSettle();
    expect(find.text('Document Downloaded!'), findsOneWidget);
  });

  testWidgets('Tapping any notice from StudentNoticesView opens NoticeDetailView',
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

    final feeNotice =
        find.text('Semester 5 Hostel & Mess Fee Due Date Extended');
    await tester.ensureVisible(feeNotice);
    await tester.tap(feeNotice);
    await tester.pumpAndSettle();

    expect(find.text('Notice Details'), findsOneWidget);
    expect(find.text('Fees & Payments'), findsOneWidget);
    expect(find.text('Important'), findsOneWidget);
  });
}
