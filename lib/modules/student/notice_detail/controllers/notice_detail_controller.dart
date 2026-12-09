import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../notices/controllers/student_notices_controller.dart';

class NoticeDetailController extends GetxController {
  final Rx<NoticeItem> notice = _defaultNotice().obs;
  final RxBool isDownloading = false.obs;

  static NoticeItem _defaultNotice() {
    return const NoticeItem(
      id: 'n1',
      title: 'Mandatory Water Tank Maintenance & Supply Disruption',
      summary:
          'Water supply in Block A & B will be suspended tomorrow from 10:00 AM to 4:00 PM for annual tank cleaning & chlorination.',
      fullBody:
          'Dear Residents, please be informed that the annual overhead and underground water tank cleaning and chlorination for Block A and Block B is scheduled for tomorrow, 13 October 2026.\n\n'
          'During this maintenance window from 10:00 AM to 4:00 PM, regular tap water supply will be temporarily suspended across all floors. Drinking water dispensers on the ground floor will remain operational.\n\n'
          'Students are advised to store sufficient water in advance for morning use. Normal supply will resume by 4:30 PM.',
      category: 'Hostel Updates',
      priority: 'Urgent',
      timestamp: '12 Oct 2026 • 09:30 AM',
      issuedBy: 'Chief Warden Office, Sunrise Hostel',
      venueOrScope: 'Sunrise Hostel • Block A & B',
      attachmentName: 'Water_Maintenance_Schedule_Oct2026.pdf',
      attachmentSize: '420 KB • PDF Document',
      isPinned: true,
      isUnread: true,
    );
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is NoticeItem) {
      notice.value = args;
    }
  }

  List<String> get paragraphs => notice.value.fullBody
      .split('\n\n')
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty)
      .toList();

  void viewAttachment() {
    final current = notice.value;
    final fileName =
        current.attachmentName ?? 'Notice_Circular_Oct2026.pdf';

    Get.bottomSheet(
      Builder(
        builder: (sheetCtx) => Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetCtx).height * 0.78,
          ),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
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
                const SizedBox(height: 14),
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEE2E2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.picture_as_pdf_outlined,
                        color: Color(0xFFDC2626),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            fileName,
                            style: AppTextStyles.titleSmall.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDarkNavy,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            current.attachmentSize ?? '420 KB • PDF Document',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColors.textSlate,
                            ),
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
                Flexible(
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.fieldBgLight,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'SUNRISE HOSTEL • OFFICIAL CIRCULAR',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1E3A8A),
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            current.title,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDarkNavy,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${current.timestamp} • ${current.issuedBy}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColors.textSlate,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Divider(height: 1, color: AppColors.divider),
                          const SizedBox(height: 12),
                          Text(
                            current.fullBody,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF334155),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: const BorderSide(color: AppColors.borderLight),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Close',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDarkNavy,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.back();
                          downloadAttachment();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E3A8A),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.download_rounded, size: 17),
                        label: const Text(
                          'Download',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void downloadAttachment() {
    final current = notice.value;
    final fileName =
        current.attachmentName ?? 'Notice_Circular_Oct2026.pdf';

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
        decoration: const BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFCBD5E1),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                width: 54,
                height: 54,
                decoration: const BoxDecoration(
                  color: AppColors.badgeMintBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.download_done_rounded,
                  size: 28,
                  color: AppColors.badgeGreenText,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Document Downloaded!',
                style: AppTextStyles.titleMedium.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDarkNavy,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$fileName (${current.attachmentSize ?? 'PDF Document'}) saved cleanly.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textSlate,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.back();
                        _exportAndOpenPdf(current, fileName);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: AppColors.borderLight),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Open PDF',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E3A8A),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Done',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Future<void> _exportAndOpenPdf(NoticeItem current, String fileName) async {
    if (isDownloading.value) return;
    isDownloading.value = true;
    try {
      if (!kIsWeb) {
        final pdf = pw.Document();
        final metaLine =
            '${current.timestamp.replaceAll('•', '-')} | ${current.issuedBy}';
        final cleanBody = current.fullBody.replaceAll('•', '-');
        pdf.addPage(
          pw.Page(
            pageFormat: PdfPageFormat.a4,
            margin: const pw.EdgeInsets.all(32),
            build: (context) => pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'SUNRISE HOSTEL - OFFICIAL NOTICE CIRCULAR',
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.blue900,
                  ),
                ),
                pw.SizedBox(height: 10),
                pw.Text(
                  current.title,
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 6),
                pw.Text(metaLine),
                pw.SizedBox(height: 12),
                pw.Divider(),
                pw.SizedBox(height: 12),
                pw.Text(cleanBody, style: const pw.TextStyle(fontSize: 12)),
              ],
            ),
          ),
        );

        final bytes = await pdf.save();
        final dir = await getApplicationDocumentsDirectory();
        final file = File('${dir.path}/$fileName');
        await file.writeAsBytes(bytes);
        await OpenFilex.open(file.path);
      }
    } catch (_) {
      // Safe no-op when running on platforms/tests without file channel
    } finally {
      isDownloading.value = false;
    }
  }
}
