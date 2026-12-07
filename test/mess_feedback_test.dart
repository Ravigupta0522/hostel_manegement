import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  testWidgets(
      'Navigating from StudentMessView opens MessFeedbackView and submits feedback cleanly',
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

    // Tap Submit Food Feedback button on StudentMessView
    final openFeedbackBtn = find.text('Submit Food Feedback');
    await tester.ensureVisible(openFeedbackBtn);
    await tester.tap(openFeedbackBtn);
    await tester.pumpAndSettle();

    expect(find.text('Mess Feedback'), findsOneWidget);
    expect(find.text('Overall Food Rating'), findsOneWidget);
    expect(find.text('4.0 / 5.0 • Good'), findsOneWidget);
    expect(find.text('Feedback Categories'), findsOneWidget);
    expect(find.text('Food Quality'), findsOneWidget);
    expect(find.text('Serving Experience'), findsOneWidget);

    // Change meal to Dinner and enter comment
    await tester.tap(find.text('Dinner'));
    await tester.pumpAndSettle();

    final textField = find.byType(TextField);
    await tester.ensureVisible(textField);
    await tester.enterText(textField, 'Biryani was delicious and hot!');
    await tester.pumpAndSettle();

    // Tap Submit Feedback
    final submitBtn = find.text('Submit Feedback');
    await tester.ensureVisible(submitBtn);
    await tester.tap(submitBtn);
    await tester.pumpAndSettle();

    expect(find.text('Feedback Submitted!'), findsOneWidget);

    // Tap View History to verify My Feedback History screen & new entry appear
    await tester.tap(find.text('View History'));
    await tester.pumpAndSettle();
    expect(find.text('My Feedback History'), findsOneWidget);
    expect(find.text('Biryani was delicious and hot!'), findsOneWidget);
  });
}
