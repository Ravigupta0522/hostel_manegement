import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/notification_detail_controller.dart';

class NotificationDetailBodySection
    extends GetView<NotificationDetailController> {
  const NotificationDetailBodySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.detail.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Pills Row: Leave + Marked as Read
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E7FF),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        data.categoryIcon,
                        size: 13,
                        color: const Color(0xFF1E3A8A),
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          data.category,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E3A8A),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.badgeMintBg,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 13.5,
                      color: AppColors.badgeGreenText,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      data.readBadge,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.badgeGreenText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Prominent Title
          Text(
            data.title,
            style: AppTextStyles.titleLarge.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textDarkNavy,
              height: 1.24,
              letterSpacing: -0.3,
            ),
          ),

          const SizedBox(height: 10),

          // Timestamp Row
          Row(
            children: [
              const Icon(
                Icons.access_time_rounded,
                size: 15,
                color: AppColors.textSlate,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  data.dateAndTime,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSlate,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // Rich Message Text with Highlighted Inline Code Pill
          _buildRichMessage(data),
        ],
      );
    });
  }

  Widget _buildRichMessage(NotificationDetailData data) {
    // Specific format matching Leave approval screenshot verbatim while supporting general notifications cleanly
    if (data.category == 'Leave' && data.boldHighlight1 != null) {
      return Text.rich(
        TextSpan(
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF475569),
            height: 1.55,
          ),
          children: [
            TextSpan(text: data.messagePrefix),
            if (data.refCode != null)
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E7FF),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    data.refCode!,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                ),
              ),
            const TextSpan(text: ') for '),
            TextSpan(
              text: data.boldHighlight1,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.textDarkNavy,
              ),
            ),
            const TextSpan(text: ' has been reviewed and approved by '),
            if (data.boldHighlight2 != null)
              TextSpan(
                text: data.boldHighlight2,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDarkNavy,
                ),
              ),
            TextSpan(text: data.messageSuffix),
          ],
        ),
      );
    }

    return Text.rich(
      TextSpan(
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF475569),
          height: 1.55,
        ),
        children: [
          TextSpan(text: data.messagePrefix),
          if (data.refCode != null && data.boldHighlight1 == null)
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0E7FF),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  data.refCode!,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E3A8A),
                  ),
                ),
              ),
            ),
          if (data.boldHighlight1 != null)
            TextSpan(
              text: data.boldHighlight1,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.textDarkNavy,
              ),
            ),
          if (data.messageMiddle != null) TextSpan(text: data.messageMiddle),
          if (data.boldHighlight2 != null)
            TextSpan(
              text: data.boldHighlight2,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.textDarkNavy,
              ),
            ),
          TextSpan(text: data.messageSuffix),
        ],
      ),
    );
  }
}
