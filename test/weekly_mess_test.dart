import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  testWidgets(
      'WeeklyMessView renders schedule, switches days/weeks, and opens nutrition sheet',
      (WidgetTester tester) async {
    Get.reset();
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.studentWeeklyMenu,
        getPages: AppPages.pages,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Weekly Mess Schedule'), findsOneWidget);
    expect(find.text('Week 41 • Oct 07 – Oct 13, 2026'), findsOneWidget);
    expect(find.text('Friday, 11 Oct 2026'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Masala Idli'), findsOneWidget);
    expect(find.text("Chef's Special"), findsOneWidget);

    // Switch day to Monday (07)
    await tester.tap(find.text('Mon'));
    await tester.pumpAndSettle();
    expect(find.text('Monday, 07 Oct 2026'), findsOneWidget);
    expect(find.text('Kanda Poha'), findsOneWidget);

    // Tap Breakfast card to open Meal Details screen
    await tester.tap(find.text('Breakfast'));
    await tester.pumpAndSettle();
    expect(find.text('Meal Details'), findsOneWidget);
    expect(find.text('About This Meal'), findsOneWidget);
    expect(find.text('Kanda Poha & Crispy Jalebi'), findsOneWidget);

    // Go back and switch week backward
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Week 40 • Sep 30 – Oct 06, 2026'), findsOneWidget);
  });
}
