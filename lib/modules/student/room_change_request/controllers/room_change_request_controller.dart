import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../request_confirmation/bindings/request_confirmation_binding.dart';
import '../../request_confirmation/views/request_confirmation_view.dart';
import '../widgets/room_change_review_confirmation_sheet.dart';

class RoomChangeRequestController extends GetxController {
  // Current Allocation
  final RxString currentRoom = 'Room #204, Bed B2'.obs;
  final RxString currentDetails = 'Block A • Standard Triple'.obs;
  final RxString currentStatus = 'Occupied'.obs;

  // Target Relocation
  final RxString targetRoom = 'Room #305, Bed B'.obs;
  final RxString targetDetails = 'Block B • Double AC (Quiet Wing)'.obs;
  final RxString targetStatus = 'Available'.obs;

  // Step information: Step 1 (Fill Details) -> Step 2 (Review & Confirm)
  final RxInt currentStep = 1.obs;
  final RxInt totalSteps = 2.obs;

  // Primary Reason Options
  final List<Map<String, dynamic>> reasons = [
    {
      'title': 'Roommate-related issue',
      'icon': Icons.groups_outlined,
    },
    {
      'title': 'Room facilities issue',
      'icon': Icons.build_outlined,
    },
    {
      'title': 'Medical or personal reason',
      'icon': Icons.medical_services_outlined,
    },
    {
      'title': 'Room environment / study quietness',
      'icon': Icons.volume_off_outlined,
    },
    {
      'title': 'Other reason',
      'icon': Icons.more_horiz_rounded,
    },
  ];

  final RxString selectedReason = 'Medical or personal reason'.obs;

  // Explanation field
  late final TextEditingController explanationController;
  final RxInt charCount = 0.obs;
  final int maxChars = 300;

  // Attached files
  final RxList<Map<String, String>> uploadedFiles = <Map<String, String>>[
    {
      'name': 'medical_note_dr_patel.pdf',
      'size': '1.2 MB • Verified Scan',
    },
  ].obs;

  // Agreement checkbox
  final RxBool isAgreementAccepted = true.obs;
  final RxBool isSubmitting = false.obs;

  // Available rooms for switching target
  final List<Map<String, String>> availableRoomsList = [
    {
      'number': 'Room #305, Bed B',
      'details': 'Block B • Double AC (Quiet Wing)',
      'floor': '3rd Floor',
    },
    {
      'number': 'Room #208, Bed A',
      'details': 'Block A • Deluxe Single AC',
      'floor': '2nd Floor',
    },
    {
      'number': 'Room #412, Bed C',
      'details': 'Block C • Standard Triple (Garden View)',
      'floor': '4th Floor',
    },
    {
      'number': 'Room #104, Bed B1',
      'details': 'Block A • Double Attached Bath',
      'floor': '1st Floor',
    },
  ];

  @override
  void onInit() {
    super.onInit();
    // Default explanation
    const initialText =
        'Preparing for competitive entrance exams and requiring a quiet study environment with early sleep schedule in Block B silent wing. Prescribed recovery schedule.';
    explanationController = TextEditingController(text: initialText);
    charCount.value = initialText.length;

    explanationController.addListener(() {
      charCount.value = explanationController.text.length;
    });

    // Check if arguments were passed from Available Rooms selection
    if (Get.arguments != null && Get.arguments is Map) {
      final args = Get.arguments as Map;
      if (args['number'] != null) {
        final bed = args['bedOpen'] != null
            ? (args['bedOpen'].toString().split(' ').take(2).join(' '))
            : 'Bed B';
        targetRoom.value = '${args['number']}, $bed';
      }
      if (args['location'] != null) {
        targetDetails.value = args['location'].toString();
      }
    }
  }

  @override
  void onClose() {
    explanationController.dispose();
    super.onClose();
  }

  void selectReason(String reason) {
    selectedReason.value = reason;
  }

  void addDocument() {
    final newIndex = uploadedFiles.length + 1;
    uploadedFiles.add({
      'name': 'warden_recommendation_$newIndex.pdf',
      'size': '850 KB • Verified Scan',
    });
    Get.snackbar(
      'Document Attached',
      'Supporting verification document added successfully.',
      backgroundColor: const Color(0xFFDCFCE7),
      colorText: const Color(0xFF166534),
      icon: const Icon(Icons.check_circle_rounded, color: Color(0xFF16A34A)),
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 2),
    );
  }

  void removeDocument(int index) {
    if (index >= 0 && index < uploadedFiles.length) {
      uploadedFiles.removeAt(index);
    }
  }

  void changeTargetRoomDialog(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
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
            const SizedBox(height: 16),
            const Text(
              'Select Target Room',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Choose from currently available vacant beds',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 14),
            ...availableRoomsList.map((room) {
              final isSelected = targetRoom.value == room['number'];
              return Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    targetRoom.value = room['number']!;
                    targetDetails.value = room['details']!;
                    Get.back();
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFEFF6FF) : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? const Color(0xFF3B82F6) : const Color(0xFFE2E8F0),
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.meeting_room_rounded,
                          color: isSelected ? const Color(0xFF1D4ED8) : const Color(0xFF64748B),
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                room['number']!,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: isSelected ? const Color(0xFF1D4ED8) : const Color(0xFF0F172A),
                                ),
                              ),
                              Text(
                                room['details']!,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isSelected)
                          const Icon(
                            Icons.check_circle_rounded,
                            color: Color(0xFF1D4ED8),
                            size: 18,
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  /// Validates the form fields
  bool validateForm() {
    if (explanationController.text.trim().isEmpty) {
      Get.snackbar(
        'Explanation Required',
        'Please enter a detailed explanation for your room relocation request.',
        backgroundColor: const Color(0xFFFEF3C7),
        colorText: const Color(0xFFB45309),
        icon: const Icon(Icons.warning_amber_rounded, color: Color(0xFFD97706)),
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }

    if (!isAgreementAccepted.value) {
      Get.snackbar(
        'Agreement Required',
        'Please accept the room inspection & handover agreement before proceeding.',
        backgroundColor: const Color(0xFFFEF3C7),
        colorText: const Color(0xFFB45309),
        icon: const Icon(Icons.warning_amber_rounded, color: Color(0xFFD97706)),
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }

    return true;
  }

  /// Opens the details review & confirmation sheet
  void openReviewConfirmationSheet(BuildContext context) {
    if (!validateForm()) return;
    currentStep.value = 2;
    RoomChangeReviewConfirmationSheet.show(context, this);
  }

  /// Final confirmation and submit action
  Future<void> confirmAndFinalSubmit() async {
    if (isSubmitting.value) return;
    isSubmitting.value = true;

    // Simulate short network processing
    await Future.delayed(const Duration(milliseconds: 600));

    isSubmitting.value = false;

    // Close bottom sheet if open
    if (Get.isBottomSheetOpen == true) {
      Get.back();
    }

    final randomId = (1000 + DateTime.now().millisecond % 9000).toString();
    final generatedTicketId = '#RCR-2026-$randomId';

    // Navigate to Request Confirmation (Success screen)
    Get.off(
      () => const RequestConfirmationView(),
      binding: RequestConfirmationBinding(),
      arguments: {
        'ticketId': generatedTicketId,
        'currentRoom': currentRoom.value,
        'currentLocation': currentDetails.value,
        'requestedRoom': targetRoom.value,
        'requestedLocation': targetDetails.value,
        'statedReason': selectedReason.value,
        'explanation': explanationController.text.trim(),
        'filesCount': uploadedFiles.length,
      },
      transition: Transition.fadeIn,
      duration: const Duration(milliseconds: 350),
    );

    // Show celebration snackbar
    Get.snackbar(
      'Room Change Request Submitted!',
      'Ticket $generatedTicketId has been logged for warden inspection.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF166534),
      colorText: Colors.white,
      duration: const Duration(seconds: 4),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: const Icon(Icons.check_circle_rounded, color: Colors.white),
    );
  }
}
