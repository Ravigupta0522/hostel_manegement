import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/today_menu_controller.dart';

class TodayMealCard extends GetView<TodayMenuController> {
  final TodayMealItem meal;

  const TodayMealCard({
    super.key,
    required this.meal,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(meal.imageAsset != null ? 14 : 16),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (meal.imageAsset != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: double.infinity,
                height: 168,
                child: Image.asset(
                  meal.imageAsset!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _MealImageFallback(
                    icon: meal.badgeIcon,
                    bg: meal.badgeBg,
                    fg: meal.badgeFg,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],

          // Pill Badge + Timing Row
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
                      meal.mealType,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: meal.badgeFg,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      size: 13.5,
                      color: AppColors.textSlate,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        meal.timing,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSlate,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 11),

          // Menu Summary Description
          Text(
            meal.summary,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1E293B),
              height: 1.45,
            ),
          ),

          const SizedBox(height: 12),

          // View Meal Details link
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              onTap: () => controller.openMealDetails(meal),
              borderRadius: BorderRadius.circular(6),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'View Meal Details',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDarkNavy,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 14,
                      color: AppColors.textDarkNavy,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MealImageFallback extends StatelessWidget {
  final IconData icon;
  final Color bg;
  final Color fg;

  const _MealImageFallback({
    required this.icon,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bg,
      child: Center(
        child: Icon(icon, size: 42, color: fg.withValues(alpha: 0.7)),
      ),
    );
  }
}
