import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/student_notices_controller.dart';
import '../widgets/notice_card.dart';
import '../widgets/notices_filter_section.dart';
import '../widgets/notices_header_section.dart';
import '../widgets/notices_top_bar.dart';

class MobileStudentNoticesView extends GetView<StudentNoticesController> {
  const MobileStudentNoticesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: const NoticesTopBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Hero Header + Counts + Mark All as Read
              const NoticesHeaderSection(),
              const SizedBox(height: 16),

              // 2. Search + Category Strip + Priority/Status Dropdowns
              const NoticesFilterSection(),
              const SizedBox(height: 18),

              // 3. Pinned Notices + All Announcements
              Obx(() {
                final pinned = controller.pinnedNotices;
                final regular = controller.announcementNotices;

                if (pinned.isEmpty && regular.isEmpty) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundWhite,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.campaign_outlined,
                          size: 36,
                          color: AppColors.textMuted,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No matching notices found',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDarkNavy,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Try clearing your search or switching filters.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSlate,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (pinned.isNotEmpty) ...[
                      Row(
                        children: [
                          const Icon(
                            Icons.push_pin_rounded,
                            size: 16,
                            color: Color(0xFF1D4ED8),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Pinned Notices',
                              style: AppTextStyles.titleSmall.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textDarkNavy,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ...pinned.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: NoticeCard(notice: item, highlightPinned: true),
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],

                    if (regular.isNotEmpty) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'All Announcements',
                              style: AppTextStyles.titleSmall.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textDarkNavy,
                              ),
                            ),
                          ),
                          Text(
                            '${regular.length} notices',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSlate,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ...regular.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: NoticeCard(notice: item),
                        ),
                      ),
                    ],
                  ],
                );
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
