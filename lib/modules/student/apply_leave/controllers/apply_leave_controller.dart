import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../routes/app_routes.dart';
import '../../all_leave_requests/controllers/all_leave_requests_controller.dart';
import '../../dashboard/controllers/student_dashboard_controller.dart';
import '../../leave/controllers/student_leave_controller.dart';
import '../widgets/leave_review_confirmation_sheet.dart';

class ApplyLeaveController extends GetxController {
  // Step 1: Leave Information
  final RxString selectedLeaveType = 'Medical Leave'.obs;
  final List<String> leaveTypes = [
    'Medical Leave',
    'Home Visit',
    'Personal Leave',
    'Academic Trip',
    'Weekend Outing',
  ];

  final Rx<DateTime> startDate = DateTime(2026, 10, 24).obs;
  final Rx<DateTime> endDate = DateTime(2026, 10, 26).obs;

  bool get isMedicalLeave => selectedLeaveType.value == 'Medical Leave';
  bool get isDocsMandatory => isMedicalLeave;
  int get totalSteps => isMedicalLeave ? 4 : 3;

  int get durationInDays {
    final diff = endDate.value.difference(startDate.value).inDays;
    return diff >= 0 ? diff + 1 : 1;
  }

  static String _formatDate(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final day = dt.day.toString().padLeft(2, '0');
    final month = months[dt.month - 1];
    return '$day $month ${dt.year}';
  }

  String get formattedStartDate => _formatDate(startDate.value);
  String get formattedEndDate => _formatDate(endDate.value);

  // Step 2: Leave Details
  final TextEditingController reasonController = TextEditingController(
    text:
        'Scheduled wisdom tooth extraction and postoperative recovery under specialist care in hometown hospital.',
  );
  final RxInt charCount = 108.obs;

  final TextEditingController destinationController = TextEditingController(
    text: 'Flat 402, Greenfield Heights, Park Street, New Delhi - 110001',
  );
  final RxBool usePermanentAddress = true.obs;

  final TextEditingController contactNumberController =
      TextEditingController(text: '9876543210');

  // Step 3: Parent / Guardian Verification
  final TextEditingController parentNameController =
      TextEditingController(text: 'Rajesh Sharma');
  final RxString parentRelation = 'Father'.obs;
  final TextEditingController guardianContactController =
      TextEditingController(text: '9811223344');
  final RxBool smsTokenAgreement = true.obs;

  // Step 4: Supporting Document
  final RxBool isDocUploaded = true.obs;
  final RxString uploadedFileName = 'medical_prescription_max_clinic.pdf'.obs;
  final RxString uploadedFileSize = '1.4 MB'.obs;

  @override
  void onInit() {
    super.onInit();
    charCount.value = reasonController.text.length;
    reasonController.addListener(() {
      charCount.value = reasonController.text.length;
    });
  }

  @override
  void onClose() {
    reasonController.dispose();
    destinationController.dispose();
    contactNumberController.dispose();
    parentNameController.dispose();
    guardianContactController.dispose();
    super.onClose();
  }

  Future<void> pickStartDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: startDate.value,
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2027, 12, 31),
    );
    if (picked != null) {
      startDate.value = picked;
      if (endDate.value.isBefore(picked)) {
        endDate.value = picked.add(const Duration(days: 2));
      }
    }
  }

  Future<void> pickEndDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: endDate.value.isAfter(startDate.value)
          ? endDate.value
          : startDate.value,
      firstDate: startDate.value,
      lastDate: DateTime(2027, 12, 31),
    );
    if (picked != null) {
      endDate.value = picked;
    }
  }

  void removeUploadedDoc() {
    isDocUploaded.value = false;
    uploadedFileName.value = '';
    uploadedFileSize.value = '';
    Get.snackbar(
      'Document Removed',
      'Please attach supporting document for medical leave approval.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.softAmber,
      colorText: AppColors.amberText,
    );
  }

  void uploadDummyDoc() {
    isDocUploaded.value = true;
    uploadedFileName.value = 'medical_prescription_max_clinic.pdf';
    uploadedFileSize.value = '5 MB';
    Get.snackbar(
      'File Uploaded',
      'medical_prescription_max_clinic.pdf (Verified PDF)',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.leavePassBg,
      colorText: AppColors.leavePassText,
    );
  }

  void submitLeaveRequest() {
    if (reasonController.text.trim().isEmpty) {
      Get.snackbar(
        'Reason Required',
        'Please enter a detailed reason for your leave before submitting.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.softAmber,
        colorText: AppColors.amberText,
      );
      return;
    }

    if (isDocsMandatory && !isDocUploaded.value) {
      Get.snackbar(
        'Document Required',
        'Supporting doctor prescription is mandatory for Medical Leave.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.leaveClosedBg,
        colorText: AppColors.leaveClosedText,
      );
      return;
    }

    // Open review and confirmation sheet
    if (Get.context != null) {
      LeaveReviewConfirmationSheet.show(Get.context!);
    }
  }

  void confirmAndFinalSubmit() {
    final newRef =
        '#LV-2026-${DateTime.now().millisecondsSinceEpoch.toString().substring(9)}';
    final newReq = <String, dynamic>{
      'id': newRef,
      'type': selectedLeaveType.value,
      'ref': newRef,
      'status': 'Pending Review',
      'dates': '$formattedStartDate - $formattedEndDate ($durationInDays Days)',
      'duration': '$formattedStartDate – $formattedEndDate',
      'totalDays': '$durationInDays Days',
      'submittedDate': 'Submitted Today',
      'reason': reasonController.text.trim(),
      'hasDocument': isDocUploaded.value,
      'docName': isDocUploaded.value ? uploadedFileName.value : null,
      'docSize': isDocUploaded.value
          ? '${uploadedFileSize.value} • Uploaded Now'
          : null,
      'documentText': isDocUploaded.value ? '1 Document Attached' : null,
      'destination': destinationController.text.trim().isNotEmpty
          ? destinationController.text.trim()
          : 'Registered Permanent Address',
      'guardianContact':
          '${parentNameController.text.trim()} (${parentRelation.value}) • ${guardianContactController.text.trim()}',
      'icon': selectedLeaveType.value == 'Medical Leave'
          ? Icons.medical_services_outlined
          : selectedLeaveType.value == 'Home Visit'
              ? Icons.home_outlined
              : Icons.flight_takeoff_rounded,
      'iconColor': AppColors.amberIcon,
      'iconBg': AppColors.softAmber,
      'statusColor': AppColors.leaveReviewText,
      'statusBg': AppColors.leaveReviewBg,
      'wardenRemark': null,
    };

    // Add new petition to StudentLeaveController if registered
    if (Get.isRegistered<StudentLeaveController>()) {
      final leaveCtrl = Get.find<StudentLeaveController>();
      leaveCtrl.recentRequests.insert(0, newReq);
      leaveCtrl.totalPetitions.value++;
      leaveCtrl.pendingPetitions.value++;
    }

    // Also sync into AllLeaveRequestsController if already registered
    if (Get.isRegistered<AllLeaveRequestsController>()) {
      final allCtrl = Get.find<AllLeaveRequestsController>();
      allCtrl.allRequests.insert(0, Map<String, dynamic>.from(newReq));
    }

    // Update StudentDashboardController pending count if registered
    if (Get.isRegistered<StudentDashboardController>()) {
      final dashCtrl = Get.find<StudentDashboardController>();
      final currentPending = Get.isRegistered<StudentLeaveController>()
          ? Get.find<StudentLeaveController>().pendingPetitions.value
          : 1;
      dashCtrl.leaveRequestsCount.value = '$currentPending Pending';
    }

    // Replace Apply Leave screen with the Pending Leave Request Detail screen
    Get.offNamed(AppRoutes.studentLeaveRequestDetail, arguments: newReq);

    Get.snackbar(
      'Leave Petition Submitted ($newRef)',
      'Your request for $formattedStartDate – $formattedEndDate is now Pending Review.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.textGreenDark,
      colorText: AppColors.textWhite,
      duration: const Duration(seconds: 4),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: const Icon(Icons.check_circle_rounded, color: AppColors.textWhite),
    );
  }

  void discardDraft() {
    Get.back();
  }
}
