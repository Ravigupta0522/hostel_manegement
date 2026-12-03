import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/student_attendance_controller.dart';

class AttendanceCalendarCard extends GetView<StudentAttendanceController> {
  const AttendanceCalendarCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x060F172A),
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header Row: Month Title + Today + Arrows
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 16,
                color: Color(0xFF1E3A8A),
              ),
              const SizedBox(width: 8),
              Obx(
                () => Text(
                  controller.currentMonthLabel.value,
                  style: AppTextStyles.titleSmall.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDarkNavy,
                  ),
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: controller.jumpToToday,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFC7D2FE)),
                  ),
                  child: const Text(
                    'Today',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              _buildNavArrow(
                icon: Icons.chevron_left_rounded,
                onTap: controller.previousMonth,
              ),
              const SizedBox(width: 4),
              _buildNavArrow(
                icon: Icons.chevron_right_rounded,
                onTap: controller.nextMonth,
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ── Weekday Headers
          Row(
            children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                .map((d) {
              final isSun = d == 'Sun';
              return Expanded(
                child: Center(
                  child: Text(
                    d,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: isSun
                          ? const Color(0xFFE11D48)
                          : AppColors.textSlate,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 8),

          // ── Calendar Grid (35 cells: 5 weeks)
          Obx(() {
            final currentSelected = controller.selectedDay.value;
            final cells = controller.calendarCells;
            final int rowCount = (cells.length / 7).ceil();

            return Column(
              children: List.generate(rowCount, (rowIdx) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: List.generate(7, (colIdx) {
                      final idx = rowIdx * 7 + colIdx;
                      if (idx >= cells.length) {
                        return const Expanded(child: SizedBox());
                      }
                      final cell = cells[idx];
                      final isSelected =
                          cell.isCurrentMonth && cell.day == currentSelected;
                      return Expanded(
                        child: _buildDayCell(cell, isSelected),
                      );
                    }),
                  ),
                );
              }),
            );
          }),

          const SizedBox(height: 10),

          // ── Legend Row
          Wrap(
            spacing: 14,
            runSpacing: 6,
            children: [
              _buildLegendItem('Present', const Color(0xFF10B981)),
              _buildLegendItem('Absent', const Color(0xFFDC2626)),
              _buildLegendItem('Approved Leave', const Color(0xFF0284C7)),
              _buildLegendItem('Holiday / Off', const Color(0xFF94A3B8)),
            ],
          ),

          const SizedBox(height: 14),

          // ── Selected Verification Stamp Box
          Obx(() {
            final detail = controller.selectedDayDetail;
            final isAbsent = detail.type == DayAttendanceType.absent;
            final isLeave = detail.type == DayAttendanceType.leave;
            final isOff = detail.type == DayAttendanceType.off;

            final Color badgeBg = isAbsent
                ? const Color(0xFFDC2626)
                : isLeave
                    ? const Color(0xFF0284C7)
                    : isOff
                        ? const Color(0xFF475569)
                        : const Color(0xFF064E3B);

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F7FD),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFDBEAFE)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: const BoxDecoration(
                          color: Color(0xFF1E3A8A),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.event_available_rounded,
                          size: 17,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              detail.fullDateLabel,
                              style: AppTextStyles.titleSmall.copyWith(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textDarkNavy,
                              ),
                            ),
                            const SizedBox(height: 1),
                            const Text(
                              'Selected Verification Stamp',
                              style: TextStyle(
                                fontSize: 10.5,
                                color: AppColors.textSlate,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: badgeBg,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          detail.statusBadge,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Morning Roll-Call Check-in
                  _buildStampEntry(
                    icon: Icons.wb_sunny_outlined,
                    iconColor: const Color(0xFF1D4ED8),
                    title: 'Morning Roll-Call Check-in',
                    subtitle: detail.morningLocation,
                    time: detail.morningTime,
                  ),
                  const SizedBox(height: 8),

                  // Curfew Roll-Call Check-in
                  _buildStampEntry(
                    icon: Icons.nightlight_outlined,
                    iconColor: const Color(0xFF4338CA),
                    title: 'Curfew Roll-Call Check-in',
                    subtitle: detail.curfewLocation,
                    time: detail.curfewTime,
                  ),

                  const SizedBox(height: 10),

                  // Verified By Warden
                  Row(
                    children: [
                      const Icon(
                        Icons.verified_user_outlined,
                        size: 13,
                        color: Color(0xFF047857),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          detail.verifiedBy,
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: AppColors.textSlate,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildNavArrow({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: AppColors.fieldBgLight,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Icon(icon, size: 16, color: AppColors.textDarkNavy),
      ),
    );
  }

  Widget _buildDayCell(AttendanceCalendarDay cell, bool isSelected) {
    if (!cell.isCurrentMonth) {
      return SizedBox(
        height: 40,
        child: Center(
          child: Text(
            '${cell.day}',
            style: const TextStyle(
              fontSize: 11.5,
              color: Color(0xFFCBD5E1),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }

    Color bgColor = const Color(0xFFF8FAFC);
    Color textColor = AppColors.textDarkNavy;
    Color? dotColor = const Color(0xFF10B981);
    String? subText;

    if (cell.type == DayAttendanceType.absent) {
      bgColor = const Color(0xFFFEE2E2);
      dotColor = const Color(0xFFDC2626);
    } else if (cell.type == DayAttendanceType.leave) {
      bgColor = const Color(0xFFE0F2FE);
      dotColor = const Color(0xFF0284C7);
    } else if (cell.type == DayAttendanceType.off) {
      bgColor = const Color(0xFFF1F5F9);
      dotColor = null;
      subText = 'OFF';
    }

    if (isSelected) {
      bgColor = const Color(0xFF1E3A8A);
      textColor = Colors.white;
      dotColor = Colors.white;
      subText = null;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: InkWell(
        onTap: () => controller.selectDay(cell.day),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10),
            border: isSelected
                ? null
                : Border.all(
                    color: cell.type == DayAttendanceType.absent
                        ? const Color(0xFFFECACA)
                        : cell.type == DayAttendanceType.leave
                            ? const Color(0xFFBAE6FD)
                            : const Color(0xFFE2E8F0),
                    width: 0.8,
                  ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${cell.day}',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w700,
                  color: textColor,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 2),
              if (subText != null)
                Text(
                  subText,
                  style: const TextStyle(
                    fontSize: 7.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF64748B),
                    letterSpacing: 0.2,
                  ),
                )
              else if (dotColor != null)
                Container(
                  width: 4.5,
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.textSlate,
          ),
        ),
      ],
    );
  }

  Widget _buildStampEntry({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 17, color: iconColor),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDarkNavy,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textSlate,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            time,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: AppColors.textDarkNavy,
            ),
          ),
        ],
      ),
    );
  }
}
