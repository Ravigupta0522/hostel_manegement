import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../routes/app_routes.dart';
import '../../meal_detail/controllers/meal_detail_controller.dart';

class WeeklyDishChip {
  final String label;
  final bool isHighlightGreen;
  final bool isPureVeg;

  const WeeklyDishChip({
    required this.label,
    this.isHighlightGreen = false,
    this.isPureVeg = true,
  });
}

class WeeklyMealSlot {
  final String mealType;
  final String timing;
  final IconData icon;
  final String? specialBadge;
  final List<WeeklyDishChip> dishes;
  final String calories;
  final String protein;
  final String carbs;
  final String fat;
  final String allergens;
  final String counterInfo;

  const WeeklyMealSlot({
    required this.mealType,
    required this.timing,
    required this.icon,
    this.specialBadge,
    required this.dishes,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.allergens,
    required this.counterInfo,
  });
}

class WeeklyDaySchedule {
  final String dayAbbr;
  final String dayNum;
  final String fullDateLabel;
  final bool isToday;
  final List<WeeklyMealSlot> meals;

  const WeeklyDaySchedule({
    required this.dayAbbr,
    required this.dayNum,
    required this.fullDateLabel,
    this.isToday = false,
    required this.meals,
  });
}

class WeeklyScheduleWeek {
  final String label;
  final List<WeeklyDaySchedule> days;

  const WeeklyScheduleWeek({
    required this.label,
    required this.days,
  });
}

class WeeklyMessController extends GetxController {
  // Week 41 (index 1) is the active default week
  final RxInt selectedWeekIndex = 1.obs;
  final RxInt selectedDayIndex = 4.obs; // Fri 11 default
  final RxString activeFilter = 'All'.obs;

  static const List<WeeklyMealSlot> _fridayMeals = [
    WeeklyMealSlot(
      mealType: 'Breakfast',
      timing: '7:30 AM – 9:30 AM',
      icon: Icons.bakery_dining_outlined,
      dishes: [
        WeeklyDishChip(label: 'Masala Idli'),
        WeeklyDishChip(label: 'Medu Vada'),
        WeeklyDishChip(label: 'Coconut Chutney'),
        WeeklyDishChip(label: 'Sambar'),
        WeeklyDishChip(label: 'Fresh Papaya Bowl', isHighlightGreen: true),
      ],
      calories: '540 kcal',
      protein: '16 g',
      carbs: '86 g',
      fat: '14 g',
      allergens: 'Lentils, Coconut, Mustard seeds',
      counterInfo: 'Main Line • Counters 1 & 2 (Live Vada Counter)',
    ),
    WeeklyMealSlot(
      mealType: 'Lunch',
      timing: '12:30 PM – 2:30 PM',
      icon: Icons.lunch_dining_outlined,
      specialBadge: "Chef's Special",
      dishes: [
        WeeklyDishChip(
          label: 'Chicken Dum Biryani / Kashmiri Dum Aloo',
        ),
        WeeklyDishChip(label: 'Mirchi Ka Salan'),
        WeeklyDishChip(label: 'Raita'),
        WeeklyDishChip(label: 'Double Ka Meetha'),
      ],
      calories: '760 kcal',
      protein: '28 g',
      carbs: '94 g',
      fat: '26 g',
      allergens: 'Dairy (Raita/Ghee), Gluten, Cashews/Almonds',
      counterInfo: 'Bay 1 (Non-Veg Biryani) • Bay 2 (Pure Veg Dum Aloo)',
    ),
    WeeklyMealSlot(
      mealType: 'Evening Snacks',
      timing: '5:00 PM – 6:15 PM',
      icon: Icons.local_cafe_outlined,
      dishes: [
        WeeklyDishChip(label: 'Samosa with Mint Chutney'),
        WeeklyDishChip(label: 'Adrak Masala Chai'),
      ],
      calories: '320 kcal',
      protein: '6 g',
      carbs: '42 g',
      fat: '14 g',
      allergens: 'Gluten (Wheat pastry), Dairy (Milk tea)',
      counterInfo: 'Tea & Refreshments Bay • Fresh Batch at 5:00 PM',
    ),
    WeeklyMealSlot(
      mealType: 'Dinner',
      timing: '8:00 PM – 10:00 PM',
      icon: Icons.dinner_dining_outlined,
      dishes: [
        WeeklyDishChip(label: 'Multigrain Phulka'),
        WeeklyDishChip(label: 'Dal Tadka'),
        WeeklyDishChip(label: 'Paneer Butter Masala'),
        WeeklyDishChip(label: 'Steamed Rice'),
        WeeklyDishChip(label: 'Salad', isHighlightGreen: true),
      ],
      calories: '690 kcal',
      protein: '22 g',
      carbs: '88 g',
      fat: '24 g',
      allergens: 'Dairy (Paneer/Butter), Gluten (Whole Wheat)',
      counterInfo: 'Counters 1–3 • Live Tawa Phulka Station',
    ),
  ];

  static List<WeeklyMealSlot> _buildStandardDay({
    required List<WeeklyDishChip> breakfast,
    required List<WeeklyDishChip> lunch,
    String? lunchBadge,
    required List<WeeklyDishChip> snacks,
    required List<WeeklyDishChip> dinner,
    String breakfastTiming = '7:30 AM – 9:30 AM',
  }) {
    return [
      WeeklyMealSlot(
        mealType: 'Breakfast',
        timing: breakfastTiming,
        icon: Icons.bakery_dining_outlined,
        dishes: breakfast,
        calories: '510 kcal',
        protein: '15 g',
        carbs: '82 g',
        fat: '13 g',
        allergens: 'Gluten, Dairy (optional tea/curd)',
        counterInfo: 'Main Line • Counters 1 & 2',
      ),
      WeeklyMealSlot(
        mealType: 'Lunch',
        timing: '12:30 PM – 2:30 PM',
        icon: Icons.lunch_dining_outlined,
        specialBadge: lunchBadge,
        dishes: lunch,
        calories: '710 kcal',
        protein: '22 g',
        carbs: '96 g',
        fat: '21 g',
        allergens: 'Dairy (Curd/Raita), Gluten',
        counterInfo: 'Central Dining Hall A • Counters 1–3',
      ),
      WeeklyMealSlot(
        mealType: 'Evening Snacks',
        timing: '5:00 PM – 6:15 PM',
        icon: Icons.local_cafe_outlined,
        dishes: snacks,
        calories: '295 kcal',
        protein: '6 g',
        carbs: '39 g',
        fat: '12 g',
        allergens: 'Gluten, Dairy',
        counterInfo: 'Tea & Refreshments Bay',
      ),
      WeeklyMealSlot(
        mealType: 'Dinner',
        timing: '8:00 PM – 10:00 PM',
        icon: Icons.dinner_dining_outlined,
        dishes: dinner,
        calories: '660 kcal',
        protein: '21 g',
        carbs: '85 g',
        fat: '20 g',
        allergens: 'Dairy, Gluten',
        counterInfo: 'Counters 1–3 • Live Tawa Station',
      ),
    ];
  }

  late final List<WeeklyScheduleWeek> weeks = [
    WeeklyScheduleWeek(
      label: 'Week 40 • Sep 30 – Oct 06, 2026',
      days: _buildWeekDays(
        startDates: ['30', '01', '02', '03', '04', '05', '06'],
        fullDates: [
          'Monday, 30 Sep 2026',
          'Tuesday, 01 Oct 2026',
          'Wednesday, 02 Oct 2026',
          'Thursday, 03 Oct 2026',
          'Friday, 04 Oct 2026',
          'Saturday, 05 Oct 2026',
          'Sunday, 06 Oct 2026',
        ],
        todayIndex: -1,
      ),
    ),
    WeeklyScheduleWeek(
      label: 'Week 41 • Oct 07 – Oct 13, 2026',
      days: _buildWeekDays(
        startDates: ['07', '08', '09', '10', '11', '12', '13'],
        fullDates: [
          'Monday, 07 Oct 2026',
          'Tuesday, 08 Oct 2026',
          'Wednesday, 09 Oct 2026',
          'Thursday, 10 Oct 2026',
          'Friday, 11 Oct 2026',
          'Saturday, 12 Oct 2026',
          'Sunday, 13 Oct 2026',
        ],
        todayIndex: 4,
      ),
    ),
    WeeklyScheduleWeek(
      label: 'Week 42 • Oct 14 – Oct 20, 2026',
      days: _buildWeekDays(
        startDates: ['14', '15', '16', '17', '18', '19', '20'],
        fullDates: [
          'Monday, 14 Oct 2026',
          'Tuesday, 15 Oct 2026',
          'Wednesday, 16 Oct 2026',
          'Thursday, 17 Oct 2026',
          'Friday, 18 Oct 2026',
          'Saturday, 19 Oct 2026',
          'Sunday, 20 Oct 2026',
        ],
        todayIndex: -1,
      ),
    ),
  ];

  static List<WeeklyDaySchedule> _buildWeekDays({
    required List<String> startDates,
    required List<String> fullDates,
    required int todayIndex,
  }) {
    final dayMenus = <List<WeeklyMealSlot>>[
      // Mon
      _buildStandardDay(
        breakfast: const [
          WeeklyDishChip(label: 'Kanda Poha'),
          WeeklyDishChip(label: 'Crispy Jalebi'),
          WeeklyDishChip(label: 'Boiled Sprouts', isHighlightGreen: true),
          WeeklyDishChip(label: 'Tea / Coffee'),
        ],
        lunch: const [
          WeeklyDishChip(label: 'Arhar Dal Tadka'),
          WeeklyDishChip(label: 'Bhindi Masala'),
          WeeklyDishChip(label: 'Jeera Rice'),
          WeeklyDishChip(label: 'Tawa Roti'),
          WeeklyDishChip(label: 'Fresh Curd'),
        ],
        snacks: const [
          WeeklyDishChip(label: 'Bread Pakora'),
          WeeklyDishChip(label: 'Tamarind Chutney'),
          WeeklyDishChip(label: 'Masala Tea'),
        ],
        dinner: const [
          WeeklyDishChip(label: 'Chana Masala'),
          WeeklyDishChip(label: 'Aloo Gobhi'),
          WeeklyDishChip(label: 'Phulka'),
          WeeklyDishChip(label: 'Steamed Rice'),
          WeeklyDishChip(label: 'Green Salad', isHighlightGreen: true),
        ],
      ),
      // Tue
      _buildStandardDay(
        breakfast: const [
          WeeklyDishChip(label: 'Plain Idli'),
          WeeklyDishChip(label: 'Medu Vada'),
          WeeklyDishChip(label: 'Sambar'),
          WeeklyDishChip(label: 'Fresh Banana', isHighlightGreen: true),
        ],
        lunch: const [
          WeeklyDishChip(label: 'Punjabi Kadhi Pakora'),
          WeeklyDishChip(label: 'Jeera Aloo'),
          WeeklyDishChip(label: 'Steamed Rice'),
          WeeklyDishChip(label: 'Phulka'),
        ],
        snacks: const [
          WeeklyDishChip(label: 'Mumbai Bhel Puri'),
          WeeklyDishChip(label: 'Ginger Masala Chai'),
        ],
        dinner: const [
          WeeklyDishChip(label: 'Shahi Paneer'),
          WeeklyDishChip(label: 'Dal Makhani'),
          WeeklyDishChip(label: 'Butter Naan'),
          WeeklyDishChip(label: 'Veg Pulao'),
        ],
      ),
      // Wed
      _buildStandardDay(
        breakfast: const [
          WeeklyDishChip(label: 'Chole Bhature'),
          WeeklyDishChip(label: 'Mint Pickle'),
          WeeklyDishChip(label: 'Sweet Lassi'),
        ],
        lunch: const [
          WeeklyDishChip(label: 'Moong Dal Fry'),
          WeeklyDishChip(label: 'Mix Veg'),
          WeeklyDishChip(label: 'Steamed Rice'),
          WeeklyDishChip(label: 'Green Salad', isHighlightGreen: true),
        ],
        snacks: const [
          WeeklyDishChip(label: 'Veg Cutlet'),
          WeeklyDishChip(label: 'Tomato Ketchup'),
          WeeklyDishChip(label: 'Hot Coffee'),
        ],
        dinner: const [
          WeeklyDishChip(
            label: 'Egg Curry / Matar Paneer',
            isPureVeg: false,
          ),
          WeeklyDishChip(label: 'Yellow Dal'),
          WeeklyDishChip(label: 'Tawa Roti'),
          WeeklyDishChip(label: 'Steamed Rice'),
        ],
      ),
      // Thu
      _buildStandardDay(
        breakfast: const [
          WeeklyDishChip(label: 'Rava Upma'),
          WeeklyDishChip(label: 'Boiled Eggs', isPureVeg: false),
          WeeklyDishChip(label: 'Fresh Apple', isHighlightGreen: true),
          WeeklyDishChip(label: 'Tea / Coffee'),
        ],
        lunch: const [
          WeeklyDishChip(label: 'Dal Tadka'),
          WeeklyDishChip(label: 'Aloo Matar'),
          WeeklyDishChip(label: 'Peas Pulao'),
          WeeklyDishChip(label: 'Roasted Papad'),
        ],
        snacks: const [
          WeeklyDishChip(label: 'Masala Macaroni'),
          WeeklyDishChip(label: 'Iced Cold Coffee'),
        ],
        dinner: const [
          WeeklyDishChip(label: 'Palak Paneer'),
          WeeklyDishChip(label: 'Arhar Dal'),
          WeeklyDishChip(label: 'Multigrain Roti'),
          WeeklyDishChip(label: 'Steamed Rice'),
        ],
      ),
      // Fri
      _fridayMeals,
      // Sat
      _buildStandardDay(
        breakfast: const [
          WeeklyDishChip(label: 'Masala Dosa'),
          WeeklyDishChip(label: 'Drumstick Sambar'),
          WeeklyDishChip(label: 'Coconut Chutney'),
          WeeklyDishChip(label: 'Filter Coffee'),
        ],
        lunch: const [
          WeeklyDishChip(label: 'Rajma Chawal'),
          WeeklyDishChip(label: 'Jeera Aloo'),
          WeeklyDishChip(label: 'Boondi Raita'),
          WeeklyDishChip(label: 'Fresh Salad', isHighlightGreen: true),
        ],
        snacks: const [
          WeeklyDishChip(label: 'Grilled Veg Sandwich'),
          WeeklyDishChip(label: 'Lemon Iced Tea'),
        ],
        dinner: const [
          WeeklyDishChip(label: 'Mix Veg Curry'),
          WeeklyDishChip(label: 'Dal Fry'),
          WeeklyDishChip(label: 'Tandoori Roti'),
          WeeklyDishChip(label: 'Gulab Jamun'),
        ],
      ),
      // Sun
      _buildStandardDay(
        breakfastTiming: '8:00 AM – 10:00 AM',
        breakfast: const [
          WeeklyDishChip(label: 'Aloo Puri Bhaji'),
          WeeklyDishChip(label: 'Suji Halwa'),
          WeeklyDishChip(label: 'Boiled Eggs', isPureVeg: false),
          WeeklyDishChip(label: 'Masala Chai'),
        ],
        lunchBadge: 'Sunday Feast',
        lunch: const [
          WeeklyDishChip(label: 'Special Paneer Thali'),
          WeeklyDishChip(label: 'Dal Makhani'),
          WeeklyDishChip(label: 'Kashmiri Pulao'),
          WeeklyDishChip(label: 'Kesar Rasmalai'),
        ],
        snacks: const [
          WeeklyDishChip(label: 'Aloo Tikki Chaat'),
          WeeklyDishChip(label: 'Ginger Chai'),
        ],
        dinner: const [
          WeeklyDishChip(label: 'Kadai Paneer'),
          WeeklyDishChip(label: 'Veg Pulao'),
          WeeklyDishChip(label: 'Butter Roti'),
          WeeklyDishChip(label: 'Vanilla Ice Cream'),
        ],
      ),
    ];

    const abbrs = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return List.generate(7, (idx) {
      return WeeklyDaySchedule(
        dayAbbr: abbrs[idx],
        dayNum: startDates[idx],
        fullDateLabel: fullDates[idx],
        isToday: idx == todayIndex,
        meals: dayMenus[idx],
      );
    });
  }

  WeeklyScheduleWeek get currentWeek => weeks[selectedWeekIndex.value];

  WeeklyDaySchedule get currentDay =>
      currentWeek.days[selectedDayIndex.value];

  List<WeeklyMealSlot> get filteredMeals {
    final filter = activeFilter.value;
    final list = currentDay.meals;
    if (filter == 'Specials') {
      final specials = list.where((m) => m.specialBadge != null).toList();
      return specials.isNotEmpty ? specials : list;
    }
    return list;
  }

  void selectDay(int index) {
    selectedDayIndex.value = index;
  }

  void previousWeek() {
    if (selectedWeekIndex.value > 0) {
      selectedWeekIndex.value--;
    }
  }

  void nextWeek() {
    if (selectedWeekIndex.value < weeks.length - 1) {
      selectedWeekIndex.value++;
    }
  }

  void setFilter(String filter) {
    activeFilter.value = filter;
  }

  void showFilterSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        decoration: const BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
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
              Text(
                'Schedule View Preferences',
                style: AppTextStyles.titleMedium.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDarkNavy,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Filter items shown in the weekly schedule',
                style: TextStyle(fontSize: 12, color: AppColors.textSlate),
              ),
              const SizedBox(height: 14),
              Obx(
                () => Column(
                  children: [
                    _FilterOptionTile(
                      title: 'All Meals & Counters',
                      subtitle: 'Show full Veg & Non-Veg schedule',
                      selected: activeFilter.value == 'All',
                      onTap: () {
                        setFilter('All');
                        Get.back();
                      },
                    ),
                    const SizedBox(height: 8),
                    _FilterOptionTile(
                      title: 'Pure Veg Highlights',
                      subtitle: 'Emphasize vegetarian options & fruit/salad items',
                      selected: activeFilter.value == 'Pure Veg',
                      onTap: () {
                        setFilter('Pure Veg');
                        Get.back();
                      },
                    ),
                    const SizedBox(height: 8),
                    _FilterOptionTile(
                      title: "Chef's Specials Only",
                      subtitle: 'Show days with featured special meals',
                      selected: activeFilter.value == 'Specials',
                      onTap: () {
                        setFilter('Specials');
                        Get.back();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void openMealDetails(WeeklyMealSlot meal) {
    final dishNames = meal.dishes.map((d) => d.label).toList();
    final headline = dishNames.length >= 2
        ? '${dishNames[0]} & ${dishNames[1]}'
        : (dishNames.isNotEmpty ? dishNames.first : meal.mealType);

    final badge = meal.specialBadge != null
        ? '${meal.mealType} • ${meal.specialBadge}'
        : meal.mealType;

    final details = MealDetailData(
      badgeLabel: badge,
      title: headline,
      dateAndTime: '${currentDay.fullDateLabel} • ${meal.timing}',
      imageAsset: MealDetailData.imageForMealType(meal.mealType),
      aboutText:
          'Prepared fresh for ${currentDay.fullDateLabel} ${meal.mealType}: ${dishNames.join(', ')}. Nutritional estimate: ${meal.calories} (${meal.protein} protein, ${meal.carbs} carbs, ${meal.fat} fat).',
      includedItems: dishNames,
      calories: '${meal.calories} (P: ${meal.protein} • C: ${meal.carbs} • F: ${meal.fat})',
      servingHall: meal.counterInfo,
      allergens: meal.allergens,
    );

    Get.toNamed(AppRoutes.studentMealDetail, arguments: details);
  }

  void showNutritionSheet(WeeklyMealSlot meal) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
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
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.softBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        meal.icon,
                        size: 20,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${meal.mealType} Nutrition & Allergens',
                            style: AppTextStyles.titleMedium.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDarkNavy,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${currentDay.fullDateLabel} • ${meal.timing}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColors.textSlate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _MacroBox(label: 'Energy', value: meal.calories),
                    const SizedBox(width: 8),
                    _MacroBox(label: 'Protein', value: meal.protein),
                    const SizedBox(width: 8),
                    _MacroBox(label: 'Carbs', value: meal.carbs),
                    const SizedBox(width: 8),
                    _MacroBox(label: 'Fat', value: meal.fat),
                  ],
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
                        'Allergen & Serving Information',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Allergens: ${meal.allergens}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSlate,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Counters: ${meal.counterInfo}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSlate,
                          height: 1.4,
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
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Close',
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

class _MacroBox extends StatelessWidget {
  final String label;
  final String value;

  const _MacroBox({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: AppColors.softBlue,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.softBlueBorder),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryBlue,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textSlate,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterOptionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _FilterOptionTile({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? AppColors.softBlue : AppColors.fieldBgLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? AppColors.primaryBlue : AppColors.borderLight,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDarkNavy,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.textSlate,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: selected ? AppColors.primaryBlue : AppColors.textMuted,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
