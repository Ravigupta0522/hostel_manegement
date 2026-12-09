import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/student_notices_controller.dart';
import '../widgets/notice_card.dart';
import '../widgets/notices_filter_section.dart';
import '../widgets/notices_header_section.dart';
import '../widgets/notices_top_bar.dart';

class DesktopStudentNoticesView extends GetView<StudentNoticesController> {
  const DesktopStudentNoticesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const NoticesTopBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NoticesHeaderSection(),
                const SizedBox(height: 18),
                const NoticesFilterSection(),
                const SizedBox(height: 22),
                Obx(() {
                  final pinned = controller.pinnedNotices;
                  final regular = controller.announcementNotices;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (pinned.isNotEmpty) ...[
                        Row(
                          children: [
                            const Icon(
                              Icons.push_pin_rounded,
                              size: 17,
                              color: Color(0xFF1D4ED8),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Pinned Notices',
                              style: AppTextStyles.titleSmall.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textDarkNavy,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ...pinned.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child:
                                NoticeCard(notice: item, highlightPinned: true),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                      if (regular.isNotEmpty) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'All Announcements',
                              style: AppTextStyles.titleSmall.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textDarkNavy,
                              ),
                            ),
                            Text(
                              '${regular.length} notices',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSlate,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: regular
                              .map(
                                (item) => SizedBox(
                                  width: 488,
                                  child: NoticeCard(notice: item),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ],
                  );
                }),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
