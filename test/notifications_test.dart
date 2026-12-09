import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  testWidgets(
      'NotificationsView renders grouped notifications, filters, searches, and marks read',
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

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Stay updated with your hostel activities.'),
        findsOneWidget);
    expect(find.text('Total: 12'), findsOneWidget);
    expect(find.text('Unread: 4'), findsOneWidget);
    expect(find.text('TODAY'), findsOneWidget);
    expect(find.text('YESTERDAY'), findsOneWidget);
    expect(find.text('Your leave request has been approved'), findsOneWidget);
    expect(find.text('URGENT'), findsNWidgets(2));

    // Tap first unread notification -> opens Notification Details screen & marks read
    await tester.tap(find.text('Your leave request has been approved'));
    await tester.pumpAndSettle();
    expect(find.text('Notification Details'), findsOneWidget);
    expect(find.text('View Leave Request Details'), findsOneWidget);
    await tester.tap(find.text('Back to Notifications'));
    await tester.pumpAndSettle();
    expect(find.text('Unread: 3'), findsOneWidget);

    // Toggle search and search "Biryani"
    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Biryani');
    await tester.pumpAndSettle();
    expect(find.text("Today's mess menu has been updated"), findsOneWidget);
    expect(find.text('Your leave request has been approved'), findsNothing);

    // Clear search & Mark all as read -> Unread: 0
    await tester.tap(find.byIcon(Icons.search_off_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark all as read'));
    await tester.pumpAndSettle();
    expect(find.text('Unread: 0'), findsOneWidget);
  });

  testWidgets('Tapping bell icon on Mess screen opens NotificationsView',
      (WidgetTester tester) async {
    Get.reset();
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

    await tester.tap(find.byIcon(Icons.notifications_none_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Total: 12'), findsOneWidget);
  });
}
