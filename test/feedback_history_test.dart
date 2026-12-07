import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/modules/student/feedback_history/controllers/feedback_history_controller.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  setUp(() {
    FeedbackHistoryController.resetDefaults();
  });

  testWidgets(
      'FeedbackHistoryView renders cards, filters by meal, and opens new feedback screen',
      (WidgetTester tester) async {
    Get.reset();
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.studentFeedbackHistory,
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('My Feedback History'), findsOneWidget);
    expect(find.text('All (4)'), findsOneWidget);
    expect(find.text('11 Oct 2026 • Lunch'), findsOneWidget);
    expect(find.text('4.5 / 5.0'), findsOneWidget);
    expect(find.text('Reviewed by Mess Admin'), findsAtLeastNWidgets(1));

    // Filter by Breakfast
    await tester.tap(find.text('Breakfast'));
    await tester.pumpAndSettle();
    expect(find.text('06 Oct 2026 • Breakfast'), findsOneWidget);
    expect(find.text('11 Oct 2026 • Lunch'), findsNothing);

    // Reset filter to All (4)
    await tester.tap(find.text('All (4)'));
    await tester.pumpAndSettle();
    expect(find.text('11 Oct 2026 • Lunch'), findsOneWidget);

    // Tap Submit New Feedback button -> navigates to Mess Feedback screen
    await tester.tap(find.text('Submit New Feedback'));
    await tester.pumpAndSettle();
    expect(find.text('Mess Feedback'), findsOneWidget);
  });
}
