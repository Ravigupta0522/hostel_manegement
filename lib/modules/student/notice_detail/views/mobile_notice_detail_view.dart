import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/notice_detail_controller.dart';
import '../widgets/notice_detail_attachment_card.dart';
import '../widgets/notice_detail_body_card.dart';
import '../widgets/notice_detail_header_card.dart';
import '../widgets/notice_detail_top_bar.dart';

class MobileNoticeDetailView extends GetView<NoticeDetailController> {
  const MobileNoticeDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: const NoticeDetailTopBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Info Card
              const NoticeDetailHeaderCard(),
              const SizedBox(height: 14),

              // 2. Full Notice Body Card
              const NoticeDetailBodyCard(),
              const SizedBox(height: 16),

              // 3. Attachment Card (View & Download)
              const NoticeDetailAttachmentCard(),
              const SizedBox(height: 20),

              // 4. Back to Notices Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.backgroundWhite,
                    side: const BorderSide(color: AppColors.borderLight),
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
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
