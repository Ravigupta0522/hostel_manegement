import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../routes/app_routes.dart';
import '../../meal_detail/controllers/meal_detail_controller.dart';

class TodayMealItem {
  final String id;
  final String mealType;
  final String timing;
  final String summary;
  final String? imageAsset;
  final bool isFeatured;
  final String? featuredHeaderTitle;
  final String? featuredHeaderTag;
  final String? featuredBadgeText;
  final String? counterInfo;
  final Color badgeBg;
  final Color badgeFg;
  final IconData badgeIcon;
  final String calories;
  final String servingHall;
  final List<String> dishBreakdown;
  final List<String> dietaryTags;

  const TodayMealItem({
    required this.id,
    required this.mealType,
    required this.timing,
    required this.summary,
    this.imageAsset,
    this.isFeatured = false,
    this.featuredHeaderTitle,
    this.featuredHeaderTag,
    this.featuredBadgeText,
    this.counterInfo,
    required this.badgeBg,
    required this.badgeFg,
    required this.badgeIcon,
    required this.calories,
    required this.servingHall,
    required this.dishBreakdown,
    required this.dietaryTags,
  });
}

class TodayMenuController extends GetxController {
  final RxString dateLabel = 'Friday, 11 Oct 2026'.obs;
  final RxString hallName = 'Central Dining Hall A'.obs;

  final List<TodayMealItem> meals = const [
    TodayMealItem(
      id: 'breakfast',
      mealType: 'Breakfast',
      timing: '7:30 AM – 9:30 AM',
      summary:
          'Masala Idli, Medu Vada, Coconut Chutney, Sambar, Fresh Papaya Bowl',
      imageAsset: 'assets/images/mess_breakfast.jpg',
      badgeBg: Color(0xFFE0F2FE),
      badgeFg: Color(0xFF0369A1),
      badgeIcon: Icons.wb_sunny_outlined,
      calories: '~540 kcal',
      servingHall: 'Main Line • Counters 1 & 2',
      dishBreakdown: [
        'Steamed Masala Idli tossed with curry leaves & mustard tempering',
        'Crispy Medu Vada (2 pcs) served hot from the live station',
        'Fresh Coconut Chutney & Traditional Drumstick Sambar',
        'Seasonal Fresh Papaya Bowl + Tea / Filter Coffee',
      ],
      dietaryTags: ['Pure Veg', 'Served Hot', 'South Indian'],
    ),
    TodayMealItem(
      id: 'lunch',
      mealType: 'Lunch',
      timing: '12:30 PM – 2:30 PM',
      summary:
          'Chicken Dum Biryani / Kashmiri Dum Aloo, Mirchi Ka Salan, Mint Cucumber Raita, Double Ka Meetha',
      imageAsset: 'assets/images/mess_lunch_special.jpg',
      isFeatured: true,
      featuredHeaderTitle: "Chef's Featured Selection",
      featuredHeaderTag: 'Popular Choice',
      featuredBadgeText: "Lunch • Today's Special",
      counterInfo: 'Veg & Non-Veg Counters',
      badgeBg: Color(0xFF1D4ED8),
      badgeFg: Colors.white,
      badgeIcon: Icons.restaurant_rounded,
      calories: '~760 kcal',
      servingHall: 'Bay 1 (Non-Veg) & Bay 2 (Pure Veg)',
      dishBreakdown: [
        'Hyderabadi Chicken Dum Biryani with saffron-infused basmati rice (Bay 1)',
        'Kashmiri Dum Aloo with fragrant Jeera Pulao (Bay 2 Pure Veg)',
        'Tangy Mirchi Ka Salan & chilled Mint Cucumber Raita',
        'Chef Dessert: Double Ka Meetha garnished with roasted almonds',
      ],
      dietaryTags: ['Veg & Non-Veg', 'Chef Special', 'High Protein'],
    ),
    TodayMealItem(
      id: 'snacks',
      mealType: 'Evening Snacks',
      timing: '5:00 PM – 6:15 PM',
      summary:
          'Samosa with Mint & Tamarind Chutney, Adrak Masala Chai, Green Tea',
      badgeBg: Color(0xFFD1FAE5),
      badgeFg: Color(0xFF047857),
      badgeIcon: Icons.local_cafe_outlined,
      calories: '~320 kcal',
      servingHall: 'Tea & Refreshments Bay',
      dishBreakdown: [
        'Crispy Punjabi Potato & Green Pea Samosa (2 pcs)',
        'House-made Fresh Mint Coriander & Sweet Tamarind Chutney',
        'Hot Adrak Masala Chai & Unsweetened Green Tea',
      ],
      dietaryTags: ['Pure Veg', 'Fresh Batch'],
    ),
    TodayMealItem(
      id: 'dinner',
      mealType: 'Dinner',
      timing: '8:00 PM – 10:00 PM',
      summary:
          'Multigrain Phulka, Dal Tadka, Paneer Butter Masala / Egg Curry, Steamed Rice, Cucumber Salad',
      badgeBg: Color(0xFFEDE9FE),
      badgeFg: Color(0xFF4338CA),
      badgeIcon: Icons.dinner_dining_outlined,
      calories: '~690 kcal',
      servingHall: 'Counters 1–3 • Live Tawa Station',
      dishBreakdown: [
        'Freshly puffed Multigrain Phulka from live chapati counter',
        'Dhaba-style Yellow Dal Tadka with cumin & garlic',
        'Paneer Butter Masala (Veg Bay) / Homestyle Egg Curry (Non-Veg Bay)',
        'Steamed Sonamasuri Rice & Crisp Cucumber Lemon Salad',
      ],
      dietaryTags: ['Veg & Egg Option', 'Balanced Meal'],
    ),
  ];

  TodayMealItem get breakfastMeal => meals[0];
  TodayMealItem get lunchFeaturedMeal => meals[1];
  TodayMealItem get snacksMeal => meals[2];
  TodayMealItem get dinnerMeal => meals[3];

  void openMealDetails(TodayMealItem meal) {
    final details = switch (meal.id) {
      'breakfast' => MealDetailData(
          badgeLabel: 'Breakfast • Served Hot',
          title: 'Masala Idli & Medu Vada',
          dateAndTime: '${dateLabel.value} • ${meal.timing}',
          imageAsset: 'assets/images/mess_breakfast.jpg',
          aboutText:
              'Soft steamed South Indian Masala Idlis tempered with mustard seeds and curry leaves, served with crisp golden Medu Vada, fresh Coconut Chutney, traditional Drumstick Sambar, and a seasonal Fresh Papaya Bowl.',
          includedItems: meal.dishBreakdown,
          calories: meal.calories,
          servingHall: '${hallName.value} • ${meal.servingHall}',
          allergens: 'Lentils, Coconut, Mustard Seeds',
        ),
      'lunch' => MealDetailData.featuredLunchDefault(),
      'snacks' => MealDetailData(
          badgeLabel: 'Evening Snacks • Fresh Batch',
          title: 'Samosa & Adrak Masala Chai',
          dateAndTime: '${dateLabel.value} • ${meal.timing}',
          imageAsset: MealDetailData.imageForMealType(meal.mealType),
          aboutText:
              'Freshly fried crisp potato and green pea Punjabi Samosas served hot from the batch counter alongside house-made mint coriander chutney, sweet tamarind chutney, and freshly brewed Adrak Masala Chai or Green Tea.',
          includedItems: meal.dishBreakdown,
          calories: meal.calories,
          servingHall: '${hallName.value} • ${meal.servingHall}',
          allergens: 'Gluten (Wheat pastry), Dairy (Milk tea)',
        ),
      _ => MealDetailData(
          badgeLabel: 'Dinner • Balanced Meal',
          title: 'Multigrain Phulka & Paneer Butter Masala',
          dateAndTime: '${dateLabel.value} • ${meal.timing}',
          imageAsset: MealDetailData.imageForMealType(meal.mealType),
          aboutText:
              'Wholesome evening dinner featuring live-tawa Multigrain Phulkas, aromatic Dal Tadka, rich Paneer Butter Masala (Pure Veg Bay) or homestyle Egg Curry (Non-Veg Bay), steamed rice, and crisp cucumber lemon salad.',
          includedItems: meal.dishBreakdown,
          calories: meal.calories,
          servingHall: '${hallName.value} • ${meal.servingHall}',
          allergens: 'Dairy (Paneer/Butter), Gluten (Whole Wheat)',
        ),
    };

    Get.toNamed(AppRoutes.studentMealDetail, arguments: details);
  }

  void showMealDetailsSheet(TodayMealItem meal) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
        decoration: const BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCBD5E1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: meal.badgeBg,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(meal.badgeIcon, size: 13, color: meal.badgeFg),
                          const SizedBox(width: 5),
                          Text(
                            meal.featuredBadgeText ?? meal.mealType,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: meal.badgeFg,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      meal.calories,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  '${meal.mealType} Details',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDarkNavy,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      size: 14,
                      color: AppColors.textSlate,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${meal.timing} • ${meal.servingHall}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSlate,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: meal.dietaryTags
                      .map(
                        (tag) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.fieldBgLight,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.borderLight),
                          ),
                          child: Text(
                            tag,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textDarkNavy,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.fieldBgLight,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Included Items & Counters',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...meal.dishBreakdown.map(
                        (line) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5),
                                child: Icon(
                                  Icons.circle,
                                  size: 5,
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  line,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSlate,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Get.back(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Done',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }
}
