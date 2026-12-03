import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/student_attendance_controller.dart';
import '../widgets/attendance_calendar_card.dart';
import '../widgets/attendance_checkpoint_accuracy_card.dart';
import '../widgets/attendance_daily_records_section.dart';
import '../widgets/attendance_month_breakdown_card.dart';
import '../widgets/attendance_regulation_banner.dart';
import '../widgets/attendance_summary_section.dart';
import '../widgets/attendance_top_bar.dart';

class DesktopStudentAttendanceView
    extends GetView<StudentAttendanceController> {
  const DesktopStudentAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const AttendanceTopBar(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: const SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column: Summary, Calendar, Breakdown
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          AttendanceSummarySection(),
                          SizedBox(height: 20),
                          AttendanceCalendarCard(),
                          SizedBox(height: 20),
                          AttendanceMonthBreakdownCard(),
                        ],
                      ),
                    ),
                    SizedBox(width: 24),
                    // Right Column: Checkpoint Accuracy, Daily Records, Regulation
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          AttendanceCheckpointAccuracyCard(),
                          SizedBox(height: 20),
                          AttendanceDailyRecordsSection(),
                          SizedBox(height: 20),
                          AttendanceRegulationBanner(),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
