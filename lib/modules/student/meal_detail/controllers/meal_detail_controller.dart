import 'package:get/get.dart';

class MealDetailData {
  final String badgeLabel;
  final String title;
  final String dateAndTime;
  final String imageAsset;
  final String aboutText;
  final List<String> includedItems;
  final String calories;
  final String servingHall;
  final String allergens;

  const MealDetailData({
    required this.badgeLabel,
    required this.title,
    required this.dateAndTime,
    required this.imageAsset,
    required this.aboutText,
    required this.includedItems,
    required this.calories,
    required this.servingHall,
    required this.allergens,
  });

  static String imageForMealType(String mealType) {
    final lower = mealType.toLowerCase();
    if (lower.contains('breakfast')) {
      return 'assets/images/mess_breakfast.jpg';
    }
    if (lower.contains('snack') || lower.contains('dinner')) {
      return 'assets/images/mess_amenity.png';
    }
    return 'assets/images/mess_lunch_special.jpg';
  }

  factory MealDetailData.featuredLunchDefault() {
    return const MealDetailData(
      badgeLabel: "Lunch • Today's Special",
      title: 'Chicken Dum Biryani / Kashmiri Dum Aloo',
      dateAndTime: 'Friday, 11 Oct 2026 • 12:30 PM – 2:30 PM',
      imageAsset: 'assets/images/mess_lunch_special.jpg',
      aboutText:
          'Aromatic basmati rice slow-cooked with traditional spices, served alongside Mirchi Ka Salan, Mint Cucumber Raita, and Double Ka Meetha dessert. Vegetarian option features Kashmiri Dum Aloo.',
      includedItems: [
        'Chicken Dum Biryani (or Kashmiri Dum Aloo for Vegetarian)',
        'Mirchi Ka Salan',
        'Mint Cucumber Raita',
        'Double Ka Meetha Dessert',
      ],
      calories: '~760 kcal',
      servingHall: 'Central Dining Hall A • Bay 1 (Non-Veg) & Bay 2 (Veg)',
      allergens: 'Dairy (Raita/Ghee), Gluten, Tree Nuts (Almonds/Cashews)',
    );
  }

  factory MealDetailData.fromMap(Map<String, dynamic> map) {
    final mealType = (map['mealType'] as String?) ?? 'Lunch';
    final rawItems = map['includedItems'];
    final parsedItems = rawItems is List
        ? rawItems.map((e) => e.toString()).toList()
        : const <String>[];

    return MealDetailData(
      badgeLabel: (map['badgeLabel'] as String?) ?? mealType,
      title: (map['title'] as String?) ?? mealType,
      dateAndTime: (map['dateAndTime'] as String?) ?? 'Friday, 11 Oct 2026',
      imageAsset:
          (map['imageAsset'] as String?) ?? imageForMealType(mealType),
      aboutText: (map['aboutText'] as String?) ??
          'Freshly prepared hostel dining hall meal cooked with balanced spices and hygienic ingredients.',
      includedItems: parsedItems,
      calories: (map['calories'] as String?) ?? '~550 kcal',
      servingHall: (map['servingHall'] as String?) ?? 'Central Dining Hall A',
      allergens:
          (map['allergens'] as String?) ?? 'Please check counter labels',
    );
  }
}

class MealDetailController extends GetxController {
  final Rx<MealDetailData> meal = MealDetailData.featuredLunchDefault().obs;

  @override
  void onInit() {
    super.onInit();
    _loadFromArguments(Get.arguments);
  }

  void _loadFromArguments(dynamic args) {
    if (args is MealDetailData) {
      meal.value = args;
    } else if (args is Map<String, dynamic>) {
      meal.value = MealDetailData.fromMap(args);
    } else {
      meal.value = MealDetailData.featuredLunchDefault();
    }
  }
}
