import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/notice_detail_controller.dart';

class NoticeDetailBodyCard extends GetView<NoticeDetailController> {
  const NoticeDetailBodyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final paragraphs = controller.paragraphs;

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
          children: List.generate(paragraphs.length, (idx) {
            final isLast = idx == paragraphs.length - 1;
            return Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
              child: Text(
                paragraphs[idx],
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF334155),
                  height: 1.52,
                ),
              ),
            );
          }),
        ),
      );
    });
  }
}
