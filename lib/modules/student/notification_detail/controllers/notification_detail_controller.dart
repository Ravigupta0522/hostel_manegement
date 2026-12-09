import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../../notifications/controllers/student_notifications_controller.dart';

class NotificationDetailData {
  final String category;
  final IconData categoryIcon;
  final String readBadge;
  final String title;
  final String dateAndTime;
  final String? refCode;
  final String messagePrefix;
  final String? boldHighlight1;
  final String? messageMiddle;
  final String? boldHighlight2;
  final String messageSuffix;
  final String cardSectionLabel;
  final String cardStatus;
  final String tokenLabel;
  final String tokenValue;
  final IconData tokenIcon;
  final String cardFootnote;
  final String primaryButtonLabel;
  final String? targetRoute;

  const NotificationDetailData({
    required this.category,
    required this.categoryIcon,
    required this.readBadge,
    required this.title,
    required this.dateAndTime,
    this.refCode,
    required this.messagePrefix,
    this.boldHighlight1,
    this.messageMiddle,
    this.boldHighlight2,
    required this.messageSuffix,
    required this.cardSectionLabel,
    required this.cardStatus,
    required this.tokenLabel,
    required this.tokenValue,
    required this.tokenIcon,
    required this.cardFootnote,
    required this.primaryButtonLabel,
    this.targetRoute,
  });

  factory NotificationDetailData.defaultApprovedLeave() {
    return const NotificationDetailData(
      category: 'Leave',
      categoryIcon: Icons.event_available_outlined,
      readBadge: 'Marked as Read',
      title: 'Your leave request has been approved',
      dateAndTime: '22 Oct 2026 | 10:15 AM',
      refCode: '#LV-2026-0891',
      messagePrefix: 'Your Medical Leave request (',
      boldHighlight1: '24 Oct – 26 Oct 2026 (3 Days)',
      messageMiddle: ') for ',
      boldHighlight2: 'Dr. Ramesh Sharma',
      messageSuffix: ', Assistant Warden.',
      cardSectionLabel: 'DIGITAL OUTPASS TOKEN',
      cardStatus: 'Active',
      tokenLabel: 'Token ID',
      tokenValue: '#OP-8821',
      tokenIcon: Icons.qr_code_2_rounded,
      cardFootnote: 'Please present your QR pass at the main gate turnstile.',
      primaryButtonLabel: 'View Leave Request Details',
      targetRoute: AppRoutes.studentLeave,
    );
  }

  factory NotificationDetailData.fromItem(AppNotificationItem item) {
    switch (item.id) {
      case 'nt1':
        return NotificationDetailData.defaultApprovedLeave();
      case 'nt2':
        return const NotificationDetailData(
          category: 'Fees',
          categoryIcon: Icons.account_balance_wallet_outlined,
          readBadge: 'Marked as Read',
          title: 'Your hostel fee payment is due',
          dateAndTime: '22 Oct 2026 | 08:30 AM',
          refCode: '#FEE-SEM5-2026',
          messagePrefix: 'Your Semester 5 Hostel & Mess invoice (',
          boldHighlight1: '₹42,500',
          messageMiddle: ') is pending payment and due by ',
          boldHighlight2: '20 Oct 2026',
          messageSuffix: '. Settle via Student Fee Portal to avoid late fine.',
          cardSectionLabel: 'SEMESTER FEE INVOICE',
          cardStatus: 'Due Soon',
          tokenLabel: 'Pending Amount',
          tokenValue: '₹42,500',
          tokenIcon: Icons.receipt_long_outlined,
          cardFootnote:
              'Instant digital receipt will be issued immediately after payment.',
          primaryButtonLabel: 'Go to Dashboard & Pay Fee',
          targetRoute: AppRoutes.studentDashboard,
        );
      case 'nt3':
        return const NotificationDetailData(
          category: 'Notices',
          categoryIcon: Icons.campaign_outlined,
          readBadge: 'Marked as Read',
          title: 'An emergency notice has been published',
          dateAndTime: '22 Oct 2026 | 09:30 AM',
          refCode: '#NTC-2026-012',
          messagePrefix: 'Urgent circular (',
          boldHighlight1: '10:00 AM – 4:00 PM',
          messageMiddle: ') issued for ',
          boldHighlight2: 'Block A & B Water Tank Maintenance',
          messageSuffix: '. Tap water supply will resume normally by 4:30 PM.',
          cardSectionLabel: 'EMERGENCY CIRCULAR',
          cardStatus: 'Published',
          tokenLabel: 'Circular Reference',
          tokenValue: '#NTC-2026-012',
          tokenIcon: Icons.picture_as_pdf_outlined,
          cardFootnote:
              'Tap below to view full official circular and PDF attachment.',
          primaryButtonLabel: 'View Notice Details',
          targetRoute: AppRoutes.studentNoticeDetail,
        );
      case 'nt4':
        return const NotificationDetailData(
          category: 'Mess',
          categoryIcon: Icons.restaurant_rounded,
          readBadge: 'Marked as Read',
          title: "Today's mess menu has been updated",
          dateAndTime: '21 Oct 2026 | 08:30 AM',
          refCode: '#MENU-FRI-41',
          messagePrefix: "Chef's Friday Special Lunch (",
          boldHighlight1: '12:30 PM – 2:30 PM',
          messageMiddle: ') featuring ',
          boldHighlight2: 'Chicken Dum Biryani / Kashmiri Dum Aloo',
          messageSuffix: ' will be served in Central Dining Hall A.',
          cardSectionLabel: 'TODAY SPECIAL SERVICE',
          cardStatus: 'Today',
          tokenLabel: 'Dining Hall Bay',
          tokenValue: 'Central Hall A',
          tokenIcon: Icons.lunch_dining_outlined,
          cardFootnote:
              'Both Veg (Bay 2) and Non-Veg (Bay 1) counters are active.',
          primaryButtonLabel: "View Today's Full Menu",
          targetRoute: AppRoutes.studentTodayMenu,
        );
      default:
        final IconData catIcon = switch (item.category) {
          'Leave' => Icons.event_available_outlined,
          'Fees' => Icons.account_balance_wallet_outlined,
          'Mess' => Icons.restaurant_rounded,
          'Notices' => Icons.campaign_outlined,
          'Attendance' => Icons.check_circle_outline_rounded,
          'Room' => Icons.meeting_room_outlined,
          _ => Icons.notifications_outlined,
        };
        final String ref = '#${item.category.toUpperCase()}-${item.id.toUpperCase()}';
        final String label = switch (item.category) {
          'Attendance' => 'BIOMETRIC LOG SUMMARY',
          'Room' => 'ROOM RELOCATION TICKET',
          'Mess' => 'MESS UPDATE DETAILS',
          'Notices' => 'NOTICE REFERENCE',
          _ => '${item.category.toUpperCase()} RECORD',
        };
        final String action = switch (item.category) {
          'Leave' => 'View Leave Request Details',
          'Mess' => 'View Mess Schedule',
          'Notices' => 'Open Notice Board',
          'Attendance' => 'View Attendance Records',
          'Room' => 'View Room Details',
          _ => 'View Full Details',
        };
        return NotificationDetailData(
          category: item.category,
          categoryIcon: catIcon,
          readBadge: 'Marked as Read',
          title: item.title,
          dateAndTime: item.timeLabel,
          refCode: ref,
          messagePrefix: 'Reference (',
          messageSuffix: '): ${item.body}',
          cardSectionLabel: label,
          cardStatus: item.isUrgent ? 'Urgent' : 'Verified',
          tokenLabel: '${item.category} Reference ID',
          tokenValue: ref,
          tokenIcon: catIcon,
          cardFootnote:
              'All records are synced automatically with the Sunrise Hostel portal.',
          primaryButtonLabel: action,
          targetRoute: item.targetRoute,
        );
    }
  }
}

class NotificationDetailController extends GetxController {
  final Rx<NotificationDetailData> detail =
      NotificationDetailData.defaultApprovedLeave().obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is NotificationDetailData) {
      detail.value = args;
    } else if (args is AppNotificationItem) {
      detail.value = NotificationDetailData.fromItem(args);
    } else {
      detail.value = NotificationDetailData.defaultApprovedLeave();
    }
  }

  void openPrimaryTarget() {
    final route = detail.value.targetRoute;
    if (route != null) {
      Get.toNamed(route);
    } else {
      Get.back();
    }
  }
}
