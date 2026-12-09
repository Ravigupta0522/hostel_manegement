import 'package:flutter/material.dart' show TextEditingController;
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';

enum NotificationTimeGroup {
  today('TODAY'),
  yesterday('YESTERDAY'),
  earlierThisWeek('EARLIER THIS WEEK'),
  older('OLDER');

  final String headerLabel;
  const NotificationTimeGroup(this.headerLabel);
}

class AppNotificationItem {
  final String id;
  final String title;
  final String body;
  final String category; // Leave, Fees, Notices, Mess, Attendance, Room
  final String timeLabel;
  final NotificationTimeGroup group;
  final bool isUrgent;
  final bool isUnread;
  final String? targetRoute;

  const AppNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.timeLabel,
    required this.group,
    this.isUrgent = false,
    this.isUnread = false,
    this.targetRoute,
  });

  AppNotificationItem copyWith({bool? isUnread}) {
    return AppNotificationItem(
      id: id,
      title: title,
      body: body,
      category: category,
      timeLabel: timeLabel,
      group: group,
      isUrgent: isUrgent,
      isUnread: isUnread ?? this.isUnread,
      targetRoute: targetRoute,
    );
  }
}

class StudentNotificationsController extends GetxController {
  static const List<String> filters = [
    'All',
    'Unread',
    'Leave',
    'Fees',
    'Mess',
    'Notices',
    'Attendance',
    'Room',
  ];

  final RxBool isSearchVisible = false.obs;
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxString selectedFilter = 'All'.obs;

  final RxList<AppNotificationItem> notifications = <AppNotificationItem>[
    // TODAY
    const AppNotificationItem(
      id: 'nt1',
      title: 'Your leave request has been approved',
      body: 'Medical Leave (24 Oct – 26 Oct) approved by Assistant Warden.',
      category: 'Leave',
      timeLabel: '10 mins ago',
      group: NotificationTimeGroup.today,
      isUnread: true,
      targetRoute: AppRoutes.studentLeave,
    ),
    const AppNotificationItem(
      id: 'nt2',
      title: 'Your hostel fee payment is due',
      body: 'Semester 5 Hostel & Mess Fee (₹42,500) due on 20 Oct 2026.',
      category: 'Fees',
      timeLabel: '2 hours ago',
      group: NotificationTimeGroup.today,
      isUrgent: true,
      isUnread: true,
    ),
    const AppNotificationItem(
      id: 'nt3',
      title: 'An emergency notice has been published',
      body:
          'Mandatory Water Tank Maintenance & Supply Disruption in Block A & B.',
      category: 'Notices',
      timeLabel: '5 hours ago',
      group: NotificationTimeGroup.today,
      isUrgent: true,
      isUnread: true,
      targetRoute: AppRoutes.studentNoticeDetail,
    ),

    // YESTERDAY
    const AppNotificationItem(
      id: 'nt4',
      title: "Today's mess menu has been updated",
      body:
          "Chef's Friday Special Lunch: Chicken Dum Biryani / Kashmiri Dum Aloo.",
      category: 'Mess',
      timeLabel: 'Yesterday, 08:30 AM',
      group: NotificationTimeGroup.yesterday,
      isUnread: true,
      targetRoute: AppRoutes.studentTodayMenu,
    ),
    const AppNotificationItem(
      id: 'nt5',
      title: 'Feedback acknowledged by Mess Admin',
      body:
          'Thanks for your dinner review on 09 Oct; hot-case covers added at the phulka counter.',
      category: 'Mess',
      timeLabel: 'Yesterday, 06:40 PM',
      group: NotificationTimeGroup.yesterday,
      targetRoute: AppRoutes.studentFeedbackHistory,
    ),

    // EARLIER THIS WEEK
    const AppNotificationItem(
      id: 'nt6',
      title: 'Your attendance has been updated',
      body:
          'Morning & Night Curfew biometric check-ins synced for 21 Oct.',
      category: 'Attendance',
      timeLabel: '21 Oct, 09:15 PM',
      group: NotificationTimeGroup.earlierThisWeek,
      targetRoute: AppRoutes.studentAttendance,
    ),
    const AppNotificationItem(
      id: 'nt7',
      title: 'Your room change request is under review',
      body:
          'Petition #RC-204 for Block B Room 304 is pending warden review.',
      category: 'Room',
      timeLabel: '20 Oct, 04:00 PM',
      group: NotificationTimeGroup.earlierThisWeek,
      targetRoute: AppRoutes.studentRoom,
    ),
    const AppNotificationItem(
      id: 'nt8',
      title: 'Weekly mess schedule published (Week 41)',
      body: 'Updated meal schedule for Oct 07 – Oct 13 is live.',
      category: 'Mess',
      timeLabel: '19 Oct, 06:00 PM',
      group: NotificationTimeGroup.earlierThisWeek,
      targetRoute: AppRoutes.studentWeeklyMenu,
    ),
    const AppNotificationItem(
      id: 'nt9',
      title: 'Hostel gate biometric punch logged',
      body: 'Morning Turnstile Gate #2 verification completed on time.',
      category: 'Attendance',
      timeLabel: '19 Oct, 08:00 AM',
      group: NotificationTimeGroup.earlierThisWeek,
      targetRoute: AppRoutes.studentAttendance,
    ),

    // OLDER
    const AppNotificationItem(
      id: 'nt10',
      title: 'Important hostel updates and announcements',
      body:
          'Diwali Break Vacation outpass portal is now open for registrations.',
      category: 'Notices',
      timeLabel: '19 Oct, 11:00 AM',
      group: NotificationTimeGroup.older,
      targetRoute: AppRoutes.studentNotices,
    ),
    const AppNotificationItem(
      id: 'nt11',
      title: 'Semester 5 payment receipt generated',
      body: 'Official digital receipt #RCP-8821 available for download.',
      category: 'Fees',
      timeLabel: '15 Oct, 02:30 PM',
      group: NotificationTimeGroup.older,
    ),
    const AppNotificationItem(
      id: 'nt12',
      title: 'Extended quiet study hours activated',
      body: 'Floor 2 study hall remains open 24x7 through exam week.',
      category: 'Notices',
      timeLabel: '12 Oct, 10:15 AM',
      group: NotificationTimeGroup.older,
      targetRoute: AppRoutes.studentNotices,
    ),
  ].obs;

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  int get totalCount => notifications.length;
  int get unreadCount => notifications.where((n) => n.isUnread).length;

  List<AppNotificationItem> get filteredNotifications {
    final filter = selectedFilter.value;
    final query = searchQuery.value.trim().toLowerCase();

    return notifications.where((item) {
      if (filter == 'Unread' && !item.isUnread) {
        return false;
      }
      if (filter != 'All' &&
          filter != 'Unread' &&
          item.category.toLowerCase() != filter.toLowerCase()) {
        return false;
      }
      if (query.isNotEmpty) {
        final haystack =
            '${item.title} ${item.body} ${item.category}'.toLowerCase();
        if (!haystack.contains(query)) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  List<AppNotificationItem> itemsForGroup(NotificationTimeGroup group) {
    return filteredNotifications.where((n) => n.group == group).toList();
  }

  void toggleSearch() {
    isSearchVisible.toggle();
    if (!isSearchVisible.value) {
      clearSearch();
    }
  }

  void updateSearch(String value) {
    searchQuery.value = value;
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  void markAllAsRead() {
    for (int i = 0; i < notifications.length; i++) {
      if (notifications[i].isUnread) {
        notifications[i] = notifications[i].copyWith(isUnread: false);
      }
    }
  }

  void clearReadNotifications() {
    notifications.removeWhere((n) => !n.isUnread);
  }

  void markRead(String id) {
    final idx = notifications.indexWhere((n) => n.id == id);
    if (idx != -1 && notifications[idx].isUnread) {
      notifications[idx] = notifications[idx].copyWith(isUnread: false);
    }
  }

  void openNotification(AppNotificationItem item) {
    markRead(item.id);
    Get.toNamed(AppRoutes.studentNotificationDetail, arguments: item);
  }
}
