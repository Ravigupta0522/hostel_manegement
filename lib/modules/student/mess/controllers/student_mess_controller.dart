import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class StudentMessController extends GetxController {
  // Dining Hall Info
  final RxString hostelBlock = 'Sunrise Hostel • Block A'.obs;
  final RxString hallName = 'Central Dining Hall A'.obs;
  final RxString dateLabel = 'Friday, 11 Oct 2026'.obs;
  final RxString hallStatus = 'Open Now'.obs;

  // Today's Special Banner
  final RxString specialTitle =
      "Chef's Friday Special Lunch: Chicken Dum Biryani / Kashmiri Dum Aloo"
          .obs;
  final RxString specialTiming = '12:30 PM – 2:30 PM'.obs;

  // Today's Menu Overview (2x2 Cards)
  final List<Map<String, dynamic>> todayMenuItems = const [
    {
      'meal': 'Breakfast',
      'time': '7:30–9:30 AM',
      'items': 'Aloo Paratha, Curd, Boiled Eggs, Tea/Coffee',
      'icon': Icons.bakery_dining_outlined,
      'calories': '~520 kcal',
      'tag': 'Served Hot',
    },
    {
      'meal': 'Lunch',
      'time': '12:30–2:30 PM',
      'items': 'Chicken Dum Biryani / Kashmiri Dum Aloo, Raita',
      'icon': Icons.lunch_dining_outlined,
      'calories': '~740 kcal',
      'tag': "Friday Special",
    },
    {
      'meal': 'Evening Snacks',
      'time': '5:00–6:15 PM',
      'items': 'Samosa, Mint Chutney, Masala Chai',
      'icon': Icons.local_cafe_outlined,
      'calories': '~310 kcal',
      'tag': 'Fresh Batch',
    },
    {
      'meal': 'Dinner',
      'time': '8:00–10:00 PM',
      'items': 'Dal Tadka, Paneer Butter Masala, Roti, Rice',
      'icon': Icons.dinner_dining_outlined,
      'calories': '~680 kcal',
      'tag': 'Balanced Meal',
    },
  ];

  // Tomorrow's Menu
  final RxString tomorrowDateLabel = 'Saturday, 12 Oct 2026'.obs;
  final List<Map<String, String>> tomorrowMenuItems = const [
    {
      'meal': 'Breakfast',
      'time': '7:30–9:30 AM',
      'items': 'Masala Dosa, Sambar, Coconut Chutney, Coffee',
    },
    {
      'meal': 'Lunch',
      'time': '12:30–2:30 PM',
      'items': 'Rajma Chawal, Jeera Aloo, Boondi Raita, Salad',
    },
    {
      'meal': 'Evening Snacks',
      'time': '5:00–6:15 PM',
      'items': 'Veg Sandwich, Ketchup, Lemon Iced Tea',
    },
    {
      'meal': 'Dinner',
      'time': '8:00–10:00 PM',
      'items': 'Mix Veg Curry, Dal Fry, Tandoori Roti, Gulab Jamun',
    },
  ];

  // Weekly Menu Data
  final RxString selectedWeekDay = 'Mon'.obs;
  final List<String> weekDays = const [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  final Map<String, List<Map<String, String>>> weeklyMenu = const {
    'Mon': [
      {
        'meal': 'Breakfast',
        'time': '7:30–9:30 AM',
        'items': 'Poha, Jalebi, Sprouts, Tea/Coffee'
      },
      {
        'meal': 'Lunch',
        'time': '12:30–2:30 PM',
        'items': 'Arhar Dal, Bhindi Fry, Jeera Rice, Roti, Curd'
      },
      {
        'meal': 'Evening Snacks',
        'time': '5:00–6:15 PM',
        'items': 'Bread Pakora, Tamarind Chutney, Tea'
      },
      {
        'meal': 'Dinner',
        'time': '8:00–10:00 PM',
        'items': 'Chana Masala, Aloo Gobhi, Roti, Rice'
      },
    ],
    'Tue': [
      {
        'meal': 'Breakfast',
        'time': '7:30–9:30 AM',
        'items': 'Idli Vada, Sambar, Chutney, Milk/Coffee'
      },
      {
        'meal': 'Lunch',
        'time': '12:30–2:30 PM',
        'items': 'Kadhi Pakora, Aloo Jeera, Steamed Rice, Roti'
      },
      {
        'meal': 'Evening Snacks',
        'time': '5:00–6:15 PM',
        'items': 'Bhel Puri, Masala Chai'
      },
      {
        'meal': 'Dinner',
        'time': '8:00–10:00 PM',
        'items': 'Shahi Paneer, Dal Makhani, Butter Naan, Pulao'
      },
    ],
    'Wed': [
      {
        'meal': 'Breakfast',
        'time': '7:30–9:30 AM',
        'items': 'Chole Bhature, Pickle, Lassi / Tea'
      },
      {
        'meal': 'Lunch',
        'time': '12:30–2:30 PM',
        'items': 'Moong Dal, Mix Veg, Rice, Roti, Salad'
      },
      {
        'meal': 'Evening Snacks',
        'time': '5:00–6:15 PM',
        'items': 'Veg Cutlet, Tomato Sauce, Coffee'
      },
      {
        'meal': 'Dinner',
        'time': '8:00–10:00 PM',
        'items': 'Egg Curry / Matar Paneer, Dal, Roti, Rice'
      },
    ],
    'Thu': [
      {
        'meal': 'Breakfast',
        'time': '7:30–9:30 AM',
        'items': 'Upma, Boiled Eggs, Banana, Tea/Coffee'
      },
      {
        'meal': 'Lunch',
        'time': '12:30–2:30 PM',
        'items': 'Dal Tadka, Aloo Matar, Pulao, Roti, Papad'
      },
      {
        'meal': 'Evening Snacks',
        'time': '5:00–6:15 PM',
        'items': 'Macaroni Pasta, Cold Coffee'
      },
      {
        'meal': 'Dinner',
        'time': '8:00–10:00 PM',
        'items': 'Palak Paneer, Yellow Dal, Roti, Rice'
      },
    ],
    'Fri': [
      {
        'meal': 'Breakfast',
        'time': '7:30–9:30 AM',
        'items': 'Aloo Paratha, Curd, Boiled Eggs, Tea/Coffee'
      },
      {
        'meal': 'Lunch',
        'time': '12:30–2:30 PM',
        'items': 'Chicken Dum Biryani / Kashmiri Dum Aloo, Raita'
      },
      {
        'meal': 'Evening Snacks',
        'time': '5:00–6:15 PM',
        'items': 'Samosa, Mint Chutney, Masala Chai'
      },
      {
        'meal': 'Dinner',
        'time': '8:00–10:00 PM',
        'items': 'Dal Tadka, Paneer Butter Masala, Roti, Rice'
      },
    ],
    'Sat': [
      {
        'meal': 'Breakfast',
        'time': '7:30–9:30 AM',
        'items': 'Masala Dosa, Sambar, Coconut Chutney, Coffee'
      },
      {
        'meal': 'Lunch',
        'time': '12:30–2:30 PM',
        'items': 'Rajma Chawal, Jeera Aloo, Boondi Raita, Salad'
      },
      {
        'meal': 'Evening Snacks',
        'time': '5:00–6:15 PM',
        'items': 'Veg Sandwich, Ketchup, Lemon Iced Tea'
      },
      {
        'meal': 'Dinner',
        'time': '8:00–10:00 PM',
        'items': 'Mix Veg Curry, Dal Fry, Tandoori Roti, Gulab Jamun'
      },
    ],
    'Sun': [
      {
        'meal': 'Breakfast',
        'time': '8:00–10:00 AM',
        'items': 'Puri Bhaji, Halwa, Boiled Eggs, Masala Chai'
      },
      {
        'meal': 'Lunch',
        'time': '12:30–2:30 PM',
        'items': 'Special Thali: Matar Paneer, Dal, Pulao, Sweet'
      },
      {
        'meal': 'Evening Snacks',
        'time': '5:00–6:15 PM',
        'items': 'Aloo Tikki Chaat, Ginger Tea'
      },
      {
        'meal': 'Dinner',
        'time': '8:00–10:00 PM',
        'items': 'Veg Pulao, Kadai Paneer, Roti, Ice Cream'
      },
    ],
  };

  // Feedback State
  final RxString feedbackMeal = 'Lunch'.obs;
  final RxInt feedbackRating = 4.obs;
  final TextEditingController feedbackCommentController =
      TextEditingController();

  @override
  void onClose() {
    feedbackCommentController.dispose();
    super.onClose();
  }

  void showSpecialDetailsSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          color: Colors.white,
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
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Text(
                  "✨ TODAY'S CHEF SPECIAL",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1D4ED8),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                specialTitle.value,
                style: AppTextStyles.titleMedium.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDarkNavy,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    size: 15,
                    color: AppColors.textSlate,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Serving Hours: ${specialTiming.value} • ${hallName.value}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSlate,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.fieldBgLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Accompaniments & Counter Info',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDarkNavy,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      '• Non-Veg Counter (Bay 1): Hyderabadi Chicken Dum Biryani + Mirchi Ka Salan + Mint Raita\n'
                      '• Veg Counter (Bay 2): Kashmiri Dum Aloo + Jeera Pulao + Boondi Raita + Green Salad\n'
                      '• Dessert: Sweet Saffron Phirni',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textSlate,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1D4ED8),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Got It',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void showFullMenuSheet({required bool isTomorrow}) {
    final title = isTomorrow ? "Tomorrow's Full Menu" : "Today's Full Menu";
    final dateSub = isTomorrow ? tomorrowDateLabel.value : dateLabel.value;
    final list = isTomorrow
        ? tomorrowMenuItems
        : todayMenuItems
            .map((e) => {
                  'meal': e['meal'] as String,
                  'time': e['time'] as String,
                  'items': e['items'] as String,
                })
            .toList();

    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(
          maxHeight: Get.height * 0.78,
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.titleMedium.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$dateSub • ${hallName.value}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textSlate,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close_rounded, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: list.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, idx) {
                  final m = list[idx];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.fieldBgLight,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              m['meal'] ?? '',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textDarkNavy,
                              ),
                            ),
                            Text(
                              m['time'] ?? '',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1D4ED8),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          m['items'] ?? '',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSlate,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void showWeeklyMenuSheet() {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(
          maxHeight: Get.height * 0.84,
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Weekly Mess Menu',
                        style: AppTextStyles.titleMedium.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${hallName.value} • Monday – Sunday',
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textSlate,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close_rounded, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Day Tabs
            Obx(
              () => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: weekDays.map((day) {
                    final isSelected = selectedWeekDay.value == day;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        onTap: () => selectedWeekDay.value = day,
                        borderRadius: BorderRadius.circular(100),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF1D4ED8)
                                : AppColors.fieldBgLight,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF1D4ED8)
                                  : AppColors.borderLight,
                            ),
                          ),
                          child: Text(
                            day,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.textDarkNavy,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 14),

            Flexible(
              child: Obx(() {
                final dayMeals = weeklyMenu[selectedWeekDay.value] ?? [];
                return ListView.separated(
                  shrinkWrap: true,
                  itemCount: dayMeals.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, idx) {
                    final m = dayMeals[idx];
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.fieldBgLight,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                m['meal'] ?? '',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textDarkNavy,
                                ),
                              ),
                              Text(
                                m['time'] ?? '',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1D4ED8),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            m['items'] ?? '',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSlate,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void showFeedbackSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        decoration: const BoxDecoration(
          color: Colors.white,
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
                    Expanded(
                      child: Text(
                        'Submit Food Feedback',
                        style: AppTextStyles.titleMedium.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.close_rounded, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'SELECT MEAL',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textSlate,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Obx(
                  () => Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: ['Breakfast', 'Lunch', 'Evening Snacks', 'Dinner']
                        .map((meal) {
                      final isSelected = feedbackMeal.value == meal;
                      return InkWell(
                        onTap: () => feedbackMeal.value = meal,
                        borderRadius: BorderRadius.circular(100),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF1D4ED8)
                                : AppColors.fieldBgLight,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF1D4ED8)
                                  : AppColors.borderLight,
                            ),
                          ),
                          child: Text(
                            meal,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.textDarkNavy,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'RATING',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textSlate,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Obx(
                  () => Row(
                    children: List.generate(5, (i) {
                      final star = i + 1;
                      final filled = star <= feedbackRating.value;
                      return IconButton(
                        onPressed: () => feedbackRating.value = star,
                        icon: Icon(
                          filled
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: filled
                              ? const Color(0xFFF59E0B)
                              : AppColors.textMuted,
                          size: 30,
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: feedbackCommentController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText:
                        'Share comments on taste, hygiene, or portions...',
                    hintStyle: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                    filled: true,
                    fillColor: AppColors.fieldBgLight,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: AppColors.borderLight),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: AppColors.borderLight),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () {
                      final meal = feedbackMeal.value;
                      final rating = feedbackRating.value;
                      feedbackCommentController.clear();
                      Get.back();
                      Get.snackbar(
                        'Feedback Submitted',
                        'Thank you for rating $meal ($rating/5 stars). Mess committee notified.',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: AppColors.textGreenDark,
                        colorText: Colors.white,
                        margin: const EdgeInsets.all(16),
                        borderRadius: 12,
                        icon: const Icon(
                          Icons.check_circle_rounded,
                          color: Colors.white,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1D4ED8),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Submit Feedback',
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
