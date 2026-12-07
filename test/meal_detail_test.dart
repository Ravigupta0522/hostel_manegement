import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/routes/app_pages.dart';
import 'package:food_delivery_app/routes/app_routes.dart';

void main() {
  testWidgets(
      'MealDetailView renders Lunch special cleanly and opens from Mess View Details',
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

    // Tap View Details on Today's Special Banner
    await tester.tap(find.text('View Details'));
    await tester.pumpAndSettle();

    expect(find.text('Meal Details'), findsOneWidget);
    expect(find.text("Lunch • Today's Special"), findsOneWidget);
    expect(find.text('Chicken Dum Biryani / Kashmiri Dum Aloo'), findsOneWidget);
    expect(find.text('Friday, 11 Oct 2026 • 12:30 PM – 2:30 PM'),
        findsOneWidget);
    expect(find.text('About This Meal'), findsOneWidget);
    expect(find.text('Included in This Meal'), findsOneWidget);
    expect(find.text('Mirchi Ka Salan'), findsOneWidget);
    expect(find.text('Mint Cucumber Raita'), findsOneWidget);
    expect(find.text('Double Ka Meetha Dessert'), findsOneWidget);
  });

  testWidgets('Opening Tomorrow meal row passes Tomorrow date to MealDetailView',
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

    final masalaDosa = find.text('Masala Dosa, Sambar, Coconut Chutney, Coffee');
    await tester.ensureVisible(masalaDosa);
    await tester.tap(masalaDosa);
    await tester.pumpAndSettle();

    expect(find.text('Meal Details'), findsOneWidget);
    expect(find.text('Breakfast • Tomorrow'), findsOneWidget);
    expect(find.text('Saturday, 12 Oct 2026 • 7:30–9:30 AM'), findsOneWidget);
  });
}
