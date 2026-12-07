import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  testWidgets(
      'TodayMenuView renders all meals cleanly and opens meal detail sheet',
      (WidgetTester tester) async {
    Get.reset();
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.studentTodayMenu,
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text("Today's Menu"), findsOneWidget);
    expect(find.text('Friday, 11 Oct 2026 • Central Dining Hall A'),
        findsOneWidget);
    expect(find.text('Breakfast'), findsOneWidget);
    expect(find.text("Chef's Featured Selection"), findsOneWidget);
    expect(find.text("Lunch • Today's Special"), findsOneWidget);
    expect(find.text('Veg & Non-Veg Counters'), findsOneWidget);

    final dinnerFinder = find.text('Dinner');
    await tester.ensureVisible(dinnerFinder);
    expect(dinnerFinder, findsOneWidget);
    expect(find.text('Evening Snacks'), findsOneWidget);

    // Open Meal Details screen from the first View Meal Details button
    final firstDetailsBtn = find.text('View Meal Details').first;
    await tester.ensureVisible(firstDetailsBtn);
    await tester.tap(firstDetailsBtn);
    await tester.pumpAndSettle();
    expect(find.text('Meal Details'), findsOneWidget);
    expect(find.text('About This Meal'), findsOneWidget);
    expect(find.text('Included in This Meal'), findsOneWidget);
    expect(find.text('Masala Idli & Medu Vada'), findsOneWidget);
  });

  testWidgets('Navigating from StudentMessView opens TodayMenuView',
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

    final link = find.text("View Today's Full Menu");
    await tester.ensureVisible(link);
    await tester.tap(link);
    await tester.pumpAndSettle();

    expect(find.text("Today's Menu"), findsOneWidget);
    expect(find.text("Chef's Featured Selection"), findsOneWidget);
  });
}
