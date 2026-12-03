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

class MobileStudentAttendanceView extends GetView<StudentAttendanceController> {
  const MobileStudentAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: AttendanceTopBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Term Header, Cumulative Standing (87%) & 2x2 Metrics Grid
              AttendanceSummarySection(),
              SizedBox(height: 16),

              // 2. Interactive Monthly Calendar & Verification Stamp Detail
              AttendanceCalendarCard(),
              SizedBox(height: 16),

              // 3. October Breakdown Card
              AttendanceMonthBreakdownCard(),
              SizedBox(height: 16),

              // 4. Checkpoint Accuracy Progress Bars
              AttendanceCheckpointAccuracyCard(),
              SizedBox(height: 20),

              // 5. Daily Attendance Records & Filters
              AttendanceDailyRecordsSection(),
              SizedBox(height: 16),

              // 6. Hostel Attendance Regulation Banner
              AttendanceRegulationBanner(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
