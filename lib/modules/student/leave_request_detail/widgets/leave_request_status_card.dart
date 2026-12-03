import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/leave_request_detail_controller.dart';

class LeaveRequestStatusCard extends GetView<LeaveRequestDetailController> {
  const LeaveRequestStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0F172A),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Request ID Pill (with copy) & Category Pill
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Request ID Pill with Copy Button
              InkWell(
                onTap: controller.copyRequestId,
                borderRadius: BorderRadius.circular(100),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Obx(
                        () => Text(
                          controller.requestId.value,
                          style: AppTextStyles.labelSmall.copyWith(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDarkNavy,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Icon(
                        Icons.copy_rounded,
                        size: 11,
                        color: AppColors.textSlate,
                      ),
                    ],
                  ),
                ),
              ),

              // Category Pill
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: const Color(0xFFBFDBFE)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() {
                      final typeLower =
                          controller.leaveType.value.toLowerCase();
                      final icon = typeLower.contains('medical')
                          ? Icons.medical_services_outlined
                          : typeLower.contains('home')
                              ? Icons.home_outlined
                              : Icons.event_note_outlined;
                      return Icon(
                        icon,
                        size: 13,
                        color: const Color(0xFF0284C7),
                      );
                    }),
                    const SizedBox(width: 5),
                    Obx(
                      () => Text(
                        controller.leaveType.value,
                        style: AppTextStyles.labelSmall.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0284C7),
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Header Row: Dynamic Status & Icon Box
          Obx(() {
            final isRejected = controller.isRejected || controller.isWithdrawn;
            final isCompleted = controller.isCompleted;

            final Color dotColor = isRejected
                ? const Color(0xFFE11D48)
                : isCompleted
                    ? const Color(0xFF10B981)
                    : const Color(0xFFF59E0B);
            final Color iconBg = isRejected
                ? const Color(0xFFFFE4E6)
                : isCompleted
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEF3C7);
            final Color iconBorder = isRejected
                ? const Color(0xFFFECDD3)
                : isCompleted
                    ? const Color(0xFFBBF7D0)
                    : const Color(0xFFFDE68A);
            final Color iconColor = isRejected
                ? const Color(0xFFE11D48)
                : isCompleted
                    ? const Color(0xFF16A34A)
                    : const Color(0xFFD97706);
            final IconData statusIcon = isRejected
                ? Icons.cancel_outlined
                : isCompleted
                    ? Icons.task_alt_rounded
                    : Icons.assignment_late_outlined;

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CURRENT REQUEST STATUS',
                        style: AppTextStyles.labelSmall.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textSlate,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              controller.requestStatus.value,
                              style: AppTextStyles.titleMedium.copyWith(
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textDarkNavy,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: dotColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Status icon box
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: iconBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: iconBorder),
                  ),
                  child: Center(
                    child: Icon(
                      statusIcon,
                      size: 24,
                      color: iconColor,
                    ),
                  ),
                ),
              ],
            );
          }),

          const SizedBox(height: 16),

          // Bottom Pill: Authorized Travel Window & Duration
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5FD),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E7FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.calendar_today_rounded,
                    size: 16,
                    color: Color(0xFF4338CA),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Requested Travel Window',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSlate,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Obx(
                        () => Text(
                          controller.travelWindow.value,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textDarkNavy,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0E7FF),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      controller.travelDuration.value,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF4338CA),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
