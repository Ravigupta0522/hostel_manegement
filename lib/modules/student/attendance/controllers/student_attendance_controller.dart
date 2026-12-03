import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum DayAttendanceType { present, absent, leave, off }

class AttendanceCalendarDay {
  final int day;
  final bool isCurrentMonth;
  final DayAttendanceType type;
  final String fullDateLabel;
  final String statusBadge;
  final String morningTime;
  final String morningLocation;
  final String curfewTime;
  final String curfewLocation;
  final String verifiedBy;
  final String? note;

  const AttendanceCalendarDay({
    required this.day,
    required this.isCurrentMonth,
    required this.type,
    required this.fullDateLabel,
    required this.statusBadge,
    required this.morningTime,
    required this.morningLocation,
    required this.curfewTime,
    required this.curfewLocation,
    required this.verifiedBy,
    this.note,
  });
}

class StudentAttendanceController extends GetxController {
  // Term & Sync Header
  final RxString termLabel = 'Fall Term 2026 • Semester 5'.obs;
  final RxString syncStatus = 'Biometric Synced'.obs;

  // Cumulative Standing
  final RxInt overallPercent = 87.obs;
  final RxString complianceLabel = 'Compliant (≥ 75% req.)'.obs;
  final RxInt totalSessions = 68.obs;
  final RxInt attendedCount = 59.obs;
  final RxString attendedPercent = '86.7%'.obs;
  final RxInt absentCount = 6.obs;
  final RxString absentPercent = '8.8%'.obs;
  final RxInt outpassCount = 3.obs;

  // Calendar Month Selection
  final RxString currentMonthLabel = 'October 2026'.obs;
  final RxInt selectedDay = 22.obs;

  // October Breakdown
  final RxInt workingDays = 26.obs;
  final RxInt monthPresent = 22.obs;
  final RxString monthPresentPercent = '(84.6%)'.obs;
  final RxInt monthAbsent = 2.obs;
  final RxInt monthLeave = 2.obs;

  // Checkpoint Accuracy Metrics
  final List<Map<String, dynamic>> checkpointZones = const [
    {
      'title': 'Daily Hostel Curfew Roll-Call',
      'percent': 0.94,
      'percentLabel': '94%',
      'fractionLabel': '(58/62 check-ins)',
      'color': Color(0xFF1E3A8A),
    },
    {
      'title': 'Morning Mess Attendance',
      'percent': 0.89,
      'percentLabel': '89%',
      'fractionLabel': '(55/62 breakfast scans)',
      'color': Color(0xFF0284C7),
    },
    {
      'title': 'Core Lab & Department Access',
      'percent': 0.82,
      'percentLabel': '82%',
      'fractionLabel': '(48/58 entries)',
      'color': Color(0xFF2563EB),
    },
  ];

  // Daily Attendance Records Filter: 'All', 'Present', 'Absent', 'Leave'
  final RxString selectedRecordFilter = 'All'.obs;

  final List<String> recordFilterTabs = const [
    'All',
    'Present',
    'Absent',
    'Leave',
  ];

  // Calendar Data for October 2026 (starts on Thursday Oct 1; Mon-Wed are Sept 28-30)
  late final List<AttendanceCalendarDay> calendarCells;

  StudentAttendanceController() {
    _initOctoberCalendar();
  }

  // Detailed Daily Records List
  final RxList<Map<String, dynamic>> dailyRecords = <Map<String, dynamic>>[
    {
      'date': '22 Oct 2026 • Tuesday',
      'category': 'Present',
      'badge': 'Present',
      'dotColor': const Color(0xFF10B981),
      'badgeBg': const Color(0xFFDCFCE7),
      'badgeColor': const Color(0xFF047857),
      'type': 'standard',
      'morningTime': '07:45 AM',
      'morningGate': 'Turnstile Gate #2',
      'curfewTime': '08:50 PM',
      'curfewGate': 'Block A Biometric #1',
      'footerIcon': Icons.check_rounded,
      'footerColor': const Color(0xFF047857),
      'footerText': 'Standard biometric verification logged',
    },
    {
      'date': '21 Oct 2026 • Monday',
      'category': 'Present',
      'badge': 'Present (Grace)',
      'dotColor': const Color(0xFF0284C7),
      'badgeBg': const Color(0xFFE0F2FE),
      'badgeColor': const Color(0xFF0369A1),
      'type': 'standard',
      'morningTime': '07:58 AM',
      'morningGate': 'Hostel Turnstile #1',
      'curfewTime': '09:10 PM',
      'curfewGate': 'Block A Biometric #1',
      'footerIcon': Icons.info_outline_rounded,
      'footerColor': const Color(0xFF64748B),
      'footerText':
          'Late check-in by 10 mins recorded under curfew grace policy',
    },
    {
      'date': '19 Oct 2026 • Sunday',
      'category': 'Absent',
      'badge': 'Absent',
      'dotColor': const Color(0xFFDC2626),
      'badgeBg': const Color(0xFFFFE4E6),
      'badgeColor': const Color(0xFFDC2626),
      'type': 'absent',
      'alertTitle': 'Curfew Roll-Call Missed',
      'alertSubtitle': 'No punch registered before 09:00 PM',
      'footerIcon': Icons.error_outline_rounded,
      'footerColor': const Color(0xFFDC2626),
      'footerText': 'Notice dispatched to registered parent contact',
    },
    {
      'date': '18 Oct 2026 • Saturday',
      'category': 'Leave',
      'badge': 'Approved Leave',
      'dotColor': const Color(0xFF2563EB),
      'badgeBg': const Color(0xFFEFF6FF),
      'badgeColor': const Color(0xFF1D4ED8),
      'type': 'leave',
      'leaveTitle': 'Weekend Home Outpass',
      'passId': 'Pass #LV-0891',
      'leaveSubtitle':
          'Medical Outpass Token applied & approved by Assistant Warden',
    },
    {
      'date': '17 Oct 2026 • Friday',
      'category': 'Present',
      'badge': 'Present',
      'dotColor': const Color(0xFF10B981),
      'badgeBg': const Color(0xFFDCFCE7),
      'badgeColor': const Color(0xFF047857),
      'type': 'standard',
      'morningTime': '07:40 AM',
      'morningGate': 'Turnstile Gate #2',
      'curfewTime': '08:42 PM',
      'curfewGate': 'Block A Biometric #1',
      'footerIcon': Icons.check_rounded,
      'footerColor': const Color(0xFF047857),
      'footerText': 'Standard biometric verification logged',
    },
    {
      'date': '08 Oct 2026 • Thursday',
      'category': 'Absent',
      'badge': 'Absent',
      'dotColor': const Color(0xFFDC2626),
      'badgeBg': const Color(0xFFFFE4E6),
      'badgeColor': const Color(0xFFDC2626),
      'type': 'absent',
      'alertTitle': 'Morning & Curfew Roll-Call Missed',
      'alertSubtitle': 'No biometric punch registered on campus',
      'footerIcon': Icons.error_outline_rounded,
      'footerColor': const Color(0xFFDC2626),
      'footerText': 'Unexcused absence logged in semester ledger',
    },
    {
      'date': '24 Oct 2026 • Saturday',
      'category': 'Leave',
      'badge': 'Approved Leave',
      'dotColor': const Color(0xFF2563EB),
      'badgeBg': const Color(0xFFEFF6FF),
      'badgeColor': const Color(0xFF1D4ED8),
      'type': 'leave',
      'leaveTitle': 'Medical Leave Outpass',
      'passId': 'Pass #LV-0942',
      'leaveSubtitle':
          'Outpass verified for medical follow-up at City Dental Clinic',
    },
  ].obs;


  void _initOctoberCalendar() {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final List<AttendanceCalendarDay> cells = [];

    // Leading days from September (28, 29, 30)
    for (final d in [28, 29, 30]) {
      cells.add(
        AttendanceCalendarDay(
          day: d,
          isCurrentMonth: false,
          type: DayAttendanceType.off,
          fullDateLabel: 'September $d, 2026',
          statusBadge: 'Previous Month',
          morningTime: '--:--',
          morningLocation: 'No record',
          curfewTime: '--:--',
          curfewLocation: 'No record',
          verifiedBy: 'System Archive',
        ),
      );
    }

    // Days 1..31 of October 2026 (Oct 1, 2026 = Thursday => index 3)
    const absentDays = {8, 19};
    const leaveDays = {18, 24, 26};
    const sundayOffDays = {4, 11, 25};

    for (int d = 1; d <= 31; d++) {
      final weekdayIndex = (3 + d - 1) % 7; // 0=Mon..6=Sun
      final weekdayName = weekdays[weekdayIndex];
      final fullLabel = '$weekdayName, ${d.toString().padLeft(2, '0')} Oct 2026';

      DayAttendanceType type;
      String statusBadge;
      String morningTime;
      String morningLoc;
      String curfewTime;
      String curfewLoc;

      if (absentDays.contains(d)) {
        type = DayAttendanceType.absent;
        statusBadge = 'Absent • Missed';
        morningTime = 'Missed';
        morningLoc = 'No turnstile scan logged';
        curfewTime = 'Missed';
        curfewLoc = 'No curfew punch registered';
      } else if (leaveDays.contains(d)) {
        type = DayAttendanceType.leave;
        statusBadge = 'Approved Leave';
        morningTime = 'Outpass';
        morningLoc = 'Approved Gate Pass Active';
        curfewTime = 'Exempted';
        curfewLoc = 'Sanctioned by Chief Warden';
      } else if (sundayOffDays.contains(d)) {
        type = DayAttendanceType.off;
        statusBadge = 'Holiday / Off';
        morningTime = 'Off Day';
        morningLoc = 'Weekend Hostel Schedule';
        curfewTime = '09:30 PM';
        curfewLoc = 'Extended Weekend Curfew';
      } else {
        type = DayAttendanceType.present;
        statusBadge = d == 21 ? 'Present • Grace' : 'Present • On Time';
        morningTime = d == 21 ? '07:58 AM' : '07:45 AM';
        morningLoc = 'Hostel Gate Turnstile #2 (RFID & FaceID)';
        curfewTime = d == 21 ? '09:10 PM' : '08:50 PM';
        curfewLoc = 'Block A Biometric Scanner #1';
      }

      cells.add(
        AttendanceCalendarDay(
          day: d,
          isCurrentMonth: true,
          type: type,
          fullDateLabel: fullLabel,
          statusBadge: statusBadge,
          morningTime: morningTime,
          morningLocation: morningLoc,
          curfewTime: curfewTime,
          curfewLocation: curfewLoc,
          verifiedBy: 'Verified by Warden Dr. Ramesh Sharma',
        ),
      );
    }

    // Trailing day from November (1)
    cells.add(
      const AttendanceCalendarDay(
        day: 1,
        isCurrentMonth: false,
        type: DayAttendanceType.off,
        fullDateLabel: 'November 01, 2026',
        statusBadge: 'Next Month',
        morningTime: '--:--',
        morningLocation: 'Upcoming',
        curfewTime: '--:--',
        curfewLocation: 'Upcoming',
        verifiedBy: 'Scheduled',
      ),
    );

    calendarCells = cells;
  }

  AttendanceCalendarDay get selectedDayDetail {
    return calendarCells.firstWhere(
      (c) => c.isCurrentMonth && c.day == selectedDay.value,
      orElse: () => calendarCells.firstWhere((c) => c.isCurrentMonth),
    );
  }

  void selectDay(int day) {
    selectedDay.value = day;
  }

  void jumpToToday() {
    selectedDay.value = 22;
    currentMonthLabel.value = 'October 2026';
  }

  void previousMonth() {
    Get.snackbar(
      'Attendance Archive',
      'Displaying October 2026 active semester logs.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF0F172A),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }

  void nextMonth() {
    Get.snackbar(
      'Active Term',
      'November 2026 records have not started yet.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF0F172A),
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }

  void setRecordFilter(String filter) {
    selectedRecordFilter.value = filter;
  }

  int getTabCount(String tab) {
    switch (tab) {
      case 'Present':
        return monthPresent.value;
      case 'Absent':
        return monthAbsent.value;
      case 'Leave':
        return monthLeave.value;
      case 'All':
      default:
        return workingDays.value;
    }
  }

  List<Map<String, dynamic>> get filteredDailyRecords {
    if (selectedRecordFilter.value == 'All') {
      return dailyRecords;
    }
    return dailyRecords
        .where((r) => r['category'] == selectedRecordFilter.value)
        .toList();
  }
}
