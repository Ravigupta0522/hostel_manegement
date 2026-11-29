import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/room_change_request_controller.dart';

class RequestStepIndicator extends StatelessWidget {
  const RequestStepIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<RoomChangeRequestController>()
        ? Get.find<RoomChangeRequestController>()
        : Get.put(RoomChangeRequestController());

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Obx(() {
        final step = controller.currentStep.value;
        final isStep1 = step == 1;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header Row
            Row(
              children: [
                // Step Badge
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: isStep1
                        ? const Color(0xFF1D4ED8)
                        : const Color(0xFF16A34A),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$step',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  isStep1
                      ? 'Step 1 of 2: Fill Details'
                      : 'Step 2 of 2: Confirm & Submit',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDarkNavy,
                  ),
                ),
                const Spacer(),
                // Express Review Active pill
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: const Color(0xFFBFDBFE)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.bolt_rounded,
                        size: 13,
                        color: Color(0xFF2563EB),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Express Review Active',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1D4ED8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ── Step Progress Bar
            Row(
              children: [
                // Step 1 Active
                Expanded(
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1D4ED8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                // Step 2 Inactive or Active
                Expanded(
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: isStep1
                          ? const Color(0xFFE2E8F0)
                          : const Color(0xFF16A34A),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // ── Step Labels
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isStep1
                      ? 'Relocation Details & Justification'
                      : 'Verification Complete',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
                Text(
                  isStep1
                      ? 'Next: Review & Confirm'
                      : 'Ready for Warden Submission',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isStep1
                        ? const Color(0xFF94A3B8)
                        : const Color(0xFF16A34A),
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
