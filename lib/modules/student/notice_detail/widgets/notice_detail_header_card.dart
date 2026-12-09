import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/notice_detail_controller.dart';

class NoticeDetailHeaderCard extends GetView<NoticeDetailController> {
  const NoticeDetailHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.notice.value;
      final (Color prioBg, Color prioFg) = switch (data.priority) {
        'Urgent' => (const Color(0xFFFEE2E2), const Color(0xFFDC2626)),
        'Important' => (const Color(0xFFE0F2FE), const Color(0xFF0369A1)),
        _ => (const Color(0xFFF1F5F9), AppColors.textSlate),
      };

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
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
            // Category + Priority + Pinned Strip
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE0E7FF),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.apartment_rounded,
                              size: 12,
                              color: Color(0xFF1E3A8A),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              data.category,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1E3A8A),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: prioBg,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          data.priority,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: prioFg,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (data.isPinned) ...[
                  const SizedBox(width: 8),
                  const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.push_pin_rounded,
                        size: 13,
                        color: Color(0xFF1E3A8A),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Pinned',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),

            const SizedBox(height: 14),

            // Bold Multi-line Title
            Text(
              data.title,
              style: AppTextStyles.titleMedium.copyWith(
                fontSize: 18.5,
                fontWeight: FontWeight.w800,
                color: AppColors.textDarkNavy,
                height: 1.28,
                letterSpacing: -0.2,
              ),
            ),

            const SizedBox(height: 12),

            // Timestamp Row
            Row(
              children: [
                const Icon(
                  Icons.access_time_rounded,
                  size: 15,
                  color: AppColors.textSlate,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    data.timestamp,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSlate,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),

            // Issued By Row
            Row(
              children: [
                const Icon(
                  Icons.verified_user_outlined,
                  size: 15,
                  color: AppColors.textSlate,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    'Issued by: ${data.issuedBy}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSlate,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
