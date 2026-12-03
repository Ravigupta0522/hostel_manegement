import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../all_leave_requests/controllers/all_leave_requests_controller.dart';
import '../../dashboard/controllers/student_dashboard_controller.dart';
import '../../leave/controllers/student_leave_controller.dart';

class LeaveRequestDetailController extends GetxController {
  // Request metadata
  final RxString requestId = 'LV-2026-0891'.obs;
  final RxString leaveType = 'MEDICAL LEAVE'.obs;
  final RxString requestStatus = 'Pending Review'.obs;
  final RxString travelWindow = '24 Oct – 26 Oct 2026'.obs;
  final RxString travelDuration = '3 Days'.obs;
  final RxString submittedDate = 'Submitted 22 Oct 2026'.obs;

  // Petition Specific Details
  final RxString reason =
      'Scheduled wisdom tooth extraction and recovery under specialist care at City Dental Hospital.'
          .obs;
  final RxString destination =
      'Flat 402, Greenfield Heights, Pune, Maharashtra'.obs;
  final RxString guardianContact =
      'Rajesh Sharma (Father) • +91 98765 48912'.obs;
  final RxString rejectionNote = ''.obs;
  final RxString checkedInInfo = ''.obs;

  // Student info
  final RxString studentName = 'Marcus Vance'.obs;
  final RxString roomNumber = 'Room D-204'.obs;

  // Timeline Stage
  final RxString currentStage = 'Stage 3 of 4'.obs;

  // Assistant Warden Info
  final RxString wardenName = 'Dr. Ramesh Sharma'.obs;
  final RxString wardenRole = 'Assistant Warden • Block A'.obs;
  final RxString wardenInitials = 'RS'.obs;
  final RxString wardenNoteTimestamp = 'Pending Review'.obs;
  final RxString wardenNoteText =
      'Application received and parent SMS verification completed. Queued for Chief Warden final review and gate ledger approval.'
          .obs;

  // Attached Document
  final RxBool hasDocument = true.obs;
  final RxString attachedFileName = 'CityClinic_Rx_Oct2026.pdf'.obs;
  final RxString attachedFileSize = '1.8 MB • Verified Scan'.obs;

  bool get isPending =>
      requestStatus.value.toLowerCase().contains('pending') ||
      requestStatus.value.toLowerCase().contains('review');

  bool get isRejected => requestStatus.value.toLowerCase().contains('rejected');

  bool get isWithdrawn =>
      requestStatus.value.toLowerCase().contains('withdrawn') ||
      requestStatus.value.toLowerCase().contains('cancelled');

  bool get isCompleted =>
      requestStatus.value.toLowerCase().contains('completed');

  @override
  void onInit() {
    super.onInit();
    _loadArguments();
  }

  void _loadArguments() {
    if (Get.arguments != null && Get.arguments is Map) {
      final args = Get.arguments as Map<String, dynamic>;

      if (args['id'] != null && args['id'].toString().isNotEmpty) {
        requestId.value = args['id'].toString().replaceAll('#', '');
      } else if (args['ref'] != null) {
        requestId.value =
            args['ref'].toString().replaceAll('Ref: ', '').replaceAll('#', '');
      }

      if (args['type'] != null) {
        leaveType.value = args['type'].toString().toUpperCase();
      }

      if (args['duration'] != null && args['duration'].toString().isNotEmpty) {
        travelWindow.value = args['duration'].toString();
      } else if (args['dates'] != null) {
        travelWindow.value = args['dates'].toString();
      }

      if (args['totalDays'] != null &&
          args['totalDays'].toString().isNotEmpty) {
        travelDuration.value = args['totalDays'].toString();
      } else if (args['dates'] != null) {
        final match =
            RegExp(r'\(([^)]+)\)').firstMatch(args['dates'].toString());
        if (match != null && match.group(1) != null) {
          travelDuration.value = match.group(1)!;
        }
      }

      if (args['status'] != null) {
        requestStatus.value = args['status'].toString();
      }

      if (args['submittedDate'] != null &&
          args['submittedDate'].toString().isNotEmpty) {
        submittedDate.value = args['submittedDate'].toString();
      }

      if (args['reason'] != null && args['reason'].toString().isNotEmpty) {
        reason.value = args['reason'].toString();
      }

      if (args['destination'] != null &&
          args['destination'].toString().isNotEmpty) {
        destination.value = args['destination'].toString();
      }

      if (args['guardianContact'] != null &&
          args['guardianContact'].toString().isNotEmpty) {
        guardianContact.value = args['guardianContact'].toString();
      }

      if (args['hasDocument'] != null) {
        hasDocument.value = args['hasDocument'] == true;
      }

      if (args['docName'] != null && args['docName'].toString().isNotEmpty) {
        attachedFileName.value = args['docName'].toString();
        hasDocument.value = true;
      } else if (!hasDocument.value) {
        attachedFileName.value = 'No document attached';
        attachedFileSize.value = 'Optional for this leave category';
      }

      if (args['docSize'] != null && args['docSize'].toString().isNotEmpty) {
        attachedFileSize.value = args['docSize'].toString();
      }

      if (args['rejectionNote'] != null &&
          args['rejectionNote'].toString().isNotEmpty) {
        rejectionNote.value = args['rejectionNote'].toString();
      }

      if (args['checkedIn'] != null &&
          args['checkedIn'].toString().isNotEmpty) {
        checkedInInfo.value = args['checkedIn'].toString();
      }

      if (args['wardenRemark'] != null &&
          args['wardenRemark'].toString().isNotEmpty) {
        wardenNoteText.value = args['wardenRemark'].toString();
        wardenNoteTimestamp.value = 'Recorded';
      } else if (isRejected) {
        wardenNoteText.value = rejectionNote.value.isNotEmpty
            ? rejectionNote.value
            : 'Leave request declined by Warden Office. Please meet Assistant Warden for clarification.';
        wardenNoteTimestamp.value = 'Decision Logged';
      } else if (isCompleted) {
        wardenNoteText.value = checkedInInfo.value.isNotEmpty
            ? 'Outpass cycle closed cleanly. ${checkedInInfo.value}.'
            : 'Leave cycle completed and biometric check-in recorded.';
        wardenNoteTimestamp.value = 'Completed';
      } else {
        wardenNoteText.value =
            'Application submitted & guardian verification logged. Awaiting final entry into Chief Warden approval ledger.';
        wardenNoteTimestamp.value = submittedDate.value;
      }

      // Update timeline stage label
      if (isCompleted) {
        currentStage.value = 'Stage 4 of 4';
      } else if (isRejected) {
        currentStage.value = 'Closed at Stage 3';
      } else if (isWithdrawn) {
        currentStage.value = 'Withdrawn';
      } else {
        currentStage.value = 'Stage 3 of 4';
      }
    }
  }

  void copyRequestId() {
    Clipboard.setData(ClipboardData(text: requestId.value));
    Get.snackbar(
      'Copied to Clipboard',
      'Request ID: ${requestId.value}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.portalNavy,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
      icon: const Icon(Icons.copy_rounded, color: Colors.white, size: 18),
    );
  }

  void viewMedicalRecord() {
    if (!hasDocument.value) {
      Get.snackbar(
        'No Attachment',
        'No supporting document was uploaded for this request.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.textDarkNavy,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.softRose,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.picture_as_pdf_rounded,
                    color: AppColors.rosePrimary,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        attachedFileName.value,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDarkNavy,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        attachedFileSize.value,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textSlate,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.fieldBgLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: const Row(
                children: [
                  Icon(Icons.verified_outlined,
                      color: AppColors.badgeGreenText, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Supporting document uploaded and queued for Warden inspection.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textDarkNavy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton.icon(
                onPressed: () {
                  Get.back();
                  Get.snackbar(
                    'Opening Document',
                    'Displaying ${attachedFileName.value}...',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: AppColors.portalNavy,
                    colorText: Colors.white,
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                  );
                },
                icon: const Icon(Icons.open_in_new_rounded,
                    color: Colors.white, size: 18),
                label: const Text(
                  'Open Full Document PDF',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.portalNavy,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void viewFullApplication() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Full Leave Application Record',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDarkNavy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Petition ID: #${requestId.value} • ${leaveType.value}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSlate,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailRow(
                  'Applicant', '${studentName.value} (${roomNumber.value})'),
              _buildDetailRow('Current Status', requestStatus.value),
              _buildDetailRow('Leave Category', leaveType.value),
              _buildDetailRow('Requested Window', travelWindow.value),
              _buildDetailRow('Total Duration', travelDuration.value),
              _buildDetailRow('Submitted', submittedDate.value),
              _buildDetailRow('Emergency Contact', guardianContact.value),
              _buildDetailRow('Destination', destination.value),
              _buildDetailRow('Reason', reason.value),
              _buildDetailRow(
                'Attachment',
                hasDocument.value ? attachedFileName.value : 'None attached',
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSlate,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textDarkNavy,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void callWardenOffice() {
    Get.snackbar(
      'Warden Office Desk',
      'Connecting to Block A Assistant Warden ${wardenName.value} (+91 800-441-0021)...',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.portalNavy,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: const Icon(Icons.phone_in_talk_rounded, color: Colors.white),
    );
  }

  void cancelRequest() {
    Get.defaultDialog(
      title: 'Cancel Leave Request',
      titleStyle: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w800,
        color: AppColors.textDarkNavy,
      ),
      contentPadding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      content: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: AppColors.softRose,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: AppColors.rosePrimary,
              size: 32,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Are you sure you want to withdraw this leave request? This action cannot be reversed.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSlate,
              height: 1.4,
            ),
          ),
        ],
      ),
      textCancel: 'Dismiss',
      textConfirm: 'Confirm Withdrawal',
      confirmTextColor: Colors.white,
      cancelTextColor: AppColors.textSlate,
      buttonColor: AppColors.rosePrimary,
      onConfirm: () {
        Get.back();
        final wasPending = isPending;
        requestStatus.value = 'Withdrawn';
        currentStage.value = 'Withdrawn';

        // Sync withdrawn state to StudentLeaveController & AllLeaveRequestsController
        final cleanId = requestId.value.replaceAll('#', '');
        if (Get.isRegistered<StudentLeaveController>()) {
          final leaveCtrl = Get.find<StudentLeaveController>();
          for (var i = 0; i < leaveCtrl.recentRequests.length; i++) {
            final item = leaveCtrl.recentRequests[i];
            final itemId = (item['id'] ?? item['ref'] ?? '')
                .toString()
                .replaceAll('Ref: ', '')
                .replaceAll('#', '');
            if (itemId == cleanId) {
              final updated = Map<String, dynamic>.from(item);
              updated['status'] = 'Withdrawn';
              updated['statusColor'] = AppColors.error;
              updated['statusBg'] = AppColors.leaveClosedBg;
              leaveCtrl.recentRequests[i] = updated;
              break;
            }
          }
          if (wasPending && leaveCtrl.pendingPetitions.value > 0) {
            leaveCtrl.pendingPetitions.value--;
          }
        }

        if (Get.isRegistered<AllLeaveRequestsController>()) {
          final allCtrl = Get.find<AllLeaveRequestsController>();
          for (var i = 0; i < allCtrl.allRequests.length; i++) {
            final item = allCtrl.allRequests[i];
            final itemId = item['id'].toString().replaceAll('#', '');
            if (itemId == cleanId) {
              final updated = Map<String, dynamic>.from(item);
              updated['status'] = 'Withdrawn';
              allCtrl.allRequests[i] = updated;
              break;
            }
          }
        }

        if (Get.isRegistered<StudentDashboardController>() &&
            Get.isRegistered<StudentLeaveController>()) {
          final dashCtrl = Get.find<StudentDashboardController>();
          final pendingCount =
              Get.find<StudentLeaveController>().pendingPetitions.value;
          dashCtrl.leaveRequestsCount.value = '$pendingCount Pending';
        }

        Get.snackbar(
          'Request Cancelled',
          'Your leave petition #${requestId.value} has been withdrawn.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.rosePrimary,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
          borderRadius: 12,
        );
      },
    );
  }

  void contactSecurityPost() {
    Get.snackbar(
      'Main Security Post',
      'Contacting Campus Main Security Gate Turnstile Supervisor: Ext #9910',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.portalOcean,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: const Icon(Icons.shield_outlined, color: Colors.white),
    );
  }
}
