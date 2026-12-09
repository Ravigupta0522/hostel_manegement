import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/notice_detail_controller.dart';
import '../widgets/notice_detail_attachment_card.dart';
import '../widgets/notice_detail_body_card.dart';
import '../widgets/notice_detail_header_card.dart';
import '../widgets/notice_detail_top_bar.dart';

class DesktopNoticeDetailView extends GetView<NoticeDetailController> {
  const DesktopNoticeDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const NoticeDetailTopBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column: Header + Body
                    const Expanded(
                      flex: 6,
                      child: Column(
                        children: [
                          NoticeDetailHeaderCard(),
                          SizedBox(height: 16),
                          NoticeDetailBodyCard(),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    // Right Column: Attachment + Back CTA
                    Expanded(
                      flex: 4,
                      child: Column(
                        children: [
                          const NoticeDetailAttachmentCard(),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: OutlinedButton(
                              onPressed: () => Get.back(),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: AppColors.backgroundWhite,
                                side: const BorderSide(
                                  color: AppColors.borderLight,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.arrow_back_rounded,
                                    size: 17,
                                    color: AppColors.textDarkNavy,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Back to Notices',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textDarkNavy,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
