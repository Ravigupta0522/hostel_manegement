import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../routes/app_routes.dart';

class NoticeItem {
  final String id;
  final String title;
  final String summary;
  final String fullBody;
  final String category;
  final String priority; // Urgent, Important, Normal
  final String timestamp;
  final String issuedBy;
  final String venueOrScope;
  final String? attachmentName;
  final String? attachmentSize;
  final bool isPinned;
  final bool isUnread;

  const NoticeItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.fullBody,
    required this.category,
    required this.priority,
    required this.timestamp,
    required this.issuedBy,
    required this.venueOrScope,
    this.attachmentName,
    this.attachmentSize,
    this.isPinned = false,
    this.isUnread = false,
  });

  NoticeItem copyWith({bool? isUnread}) {
    return NoticeItem(
      id: id,
      title: title,
      summary: summary,
      fullBody: fullBody,
      category: category,
      priority: priority,
      timestamp: timestamp,
      issuedBy: issuedBy,
      venueOrScope: venueOrScope,
      attachmentName: attachmentName,
      attachmentSize: attachmentSize,
      isPinned: isPinned,
      isUnread: isUnread ?? this.isUnread,
    );
  }
}

class StudentNoticesController extends GetxController {
  static const List<String> categories = [
    'All Notices',
    'General',
    'Hostel Updates',
    'Mess & Food',
    'Fees & Payments',
    'Events & Activities',
    'Emergency',
  ];

  static const List<String> priorities = [
    'All Priorities',
    'Urgent',
    'Important',
    'Normal',
  ];

  static const List<String> readFilters = [
    'All',
    'Unread',
    'Read',
    'Pinned',
  ];

  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = 'All Notices'.obs;
  final RxString selectedPriority = 'All Priorities'.obs;
  final RxString selectedReadFilter = 'All'.obs;

  final RxList<NoticeItem> notices = <NoticeItem>[
    const NoticeItem(
      id: 'n1',
      title: 'Mandatory Water Tank Maintenance & Supply Disruption',
      summary:
          'Water supply in Block A & B will be suspended tomorrow from 10:00 AM to 4:00 PM for annual tank cleaning & chlorination.',
      fullBody:
          'Dear Residents, please be informed that the annual overhead and underground water tank cleaning and chlorination for Block A and Block B is scheduled for tomorrow, 13 October 2026.\n\n'
          'During this maintenance window from 10:00 AM to 4:00 PM, regular tap water supply will be temporarily suspended across all floors. Drinking water dispensers on the ground floor will remain operational.\n\n'
          'Students are advised to store sufficient water in advance for morning use. Normal supply will resume by 4:30 PM.',
      category: 'Emergency',
      priority: 'Urgent',
      timestamp: '12 Oct 2026 • 09:30 AM',
      issuedBy: 'Chief Warden Office, Sunrise Hostel',
      venueOrScope: 'Sunrise Hostel • Block A & B',
      attachmentName: 'Water_Maintenance_Schedule_Oct2026.pdf',
      attachmentSize: '420 KB • PDF Document',
      isPinned: true,
      isUnread: true,
    ),
    const NoticeItem(
      id: 'n2',
      title: 'Semester 5 Hostel & Mess Fee Due Date Extended',
      summary:
          'The deadline for Fall 2026 hostel fee payment without late fine has been extended to 20 Oct 2026.',
      fullBody:
          'In response to student requests regarding scholarship disbursements, the competent authority has extended the Semester 5 hostel accommodation and mess fee payment deadline without late fine until 20 Oct 2026 (5:00 PM).\n\n'
          '• Payments can be made directly via the Fee Summary section on your portal.\n'
          '• Late fee waivers will not apply after 20 Oct 2026.',
      category: 'Fees & Payments',
      priority: 'Important',
      timestamp: '11 Oct 2026 • 04:15 PM',
      issuedBy: 'Campus Accounts & Finance Office',
      venueOrScope: 'All Resident Students',
      attachmentName: 'Semester5_Fee_Extension_Circular.pdf',
      attachmentSize: '310 KB • PDF Document',
      isUnread: true,
    ),
    const NoticeItem(
      id: 'n3',
      title: 'Special Diwali Dinner Menu & Guest Pass Registration',
      summary:
          'Students wishing to invite guests for the festive dinner on 28 Oct must register at the mess counter.',
      fullBody:
          'Central Dining Hall A will host the Special Diwali Festive Dinner on 28 Oct 2026 from 7:30 PM to 10:30 PM.\n\n'
          '• Resident students are covered under their regular mess plan.\n'
          '• Guest meal coupons (₹180 per guest) must be registered at the Mess Supervisor desk by 25 Oct 2026.',
      category: 'Mess & Food',
      priority: 'Normal',
      timestamp: '10 Oct 2026 • 11:00 AM',
      issuedBy: 'Central Mess Committee',
      venueOrScope: 'Central Dining Hall A',
      attachmentName: 'Diwali_Special_Dinner_Circular.pdf',
      attachmentSize: '265 KB • PDF Document',
      isUnread: true,
    ),
    const NoticeItem(
      id: 'n4',
      title: 'Inter-Hostel Badminton & Table Tennis Tournament',
      summary:
          'Registrations are now open for the annual indoor sports meet at the Central Recreation Hall.',
      fullBody:
          'The Hostel Sports Club invites singles and doubles entries for Badminton and Table Tennis.\n\n'
          '• Event Dates: 18 Oct – 20 Oct 2026 (Evening slots)\n'
          '• Venue: Central Recreation & Indoor Arena\n'
          '• Register with your Student ID at the Sports Desk before 15 Oct 2026.',
      category: 'Events & Activities',
      priority: 'Normal',
      timestamp: '08 Oct 2026 • 05:45 PM',
      issuedBy: 'Hostel Cultural & Sports Secretary',
      venueOrScope: 'Central Recreation Hall',
      attachmentName: 'Indoor_Sports_Tournament_Fixtures.pdf',
      attachmentSize: '510 KB • PDF Document',
    ),
    const NoticeItem(
      id: 'n5',
      title: 'Biometric Curfew Scanner Firmware Calibration',
      summary:
          'Routine firmware calibration on Block A Turnstile #2 will take place between 1:00 PM and 2:00 PM.',
      fullBody:
          'All residents are informed that Turnstile #2 will undergo routine biometric sensor calibration. Use Turnstile #1 or ID-card manual log during this 1-hour window.',
      category: 'Hostel Updates',
      priority: 'Important',
      timestamp: '06 Oct 2026 • 02:10 PM',
      issuedBy: 'Chief Warden Office',
      venueOrScope: 'Block A Gate Turnstiles',
      attachmentName: 'Turnstile_Maintenance_Advisory.pdf',
      attachmentSize: '185 KB • PDF Document',
    ),
    const NoticeItem(
      id: 'n6',
      title: 'Weekend Corridor Sanitization & Pest Control Drive',
      summary:
          'Anti-mosquito fogging and corridor sanitization will be carried out this Sunday morning across all floors.',
      fullBody:
          'Residents are requested to keep balcony doors closed between 9:00 AM and 11:30 AM during the scheduled sanitization drive on Sunday.',
      category: 'Hostel Updates',
      priority: 'Normal',
      timestamp: '04 Oct 2026 • 10:00 AM',
      issuedBy: 'Campus Hygiene & Housekeeping',
      venueOrScope: 'Floors 1–4 • Block A & B',
      attachmentName: 'Sanitization_Drive_Schedule.pdf',
      attachmentSize: '240 KB • PDF Document',
    ),
    const NoticeItem(
      id: 'n7',
      title: 'Extended Study Hall Hours During Mid-Semester Exams',
      summary:
          'The 2nd Floor Quiet Study Wing will remain open 24x7 starting 14 Oct through the end of exams.',
      fullBody:
          'High-speed campus Wi-Fi, backup power sockets, and quiet study cubicles in the 2nd Floor Study Wing will remain accessible around the clock for residents with valid hostel ID cards.',
      category: 'General',
      priority: 'Normal',
      timestamp: '02 Oct 2026 • 06:30 PM',
      issuedBy: 'Academic & Hostel Council',
      venueOrScope: 'Study Hall • Floor 2',
      attachmentName: 'Exam_Study_Hall_Guidelines.pdf',
      attachmentSize: '195 KB • PDF Document',
    ),
    const NoticeItem(
      id: 'n8',
      title: 'Weather & Rooftop Safety Advisory for Block A',
      summary:
          'Terrace access doors will lock automatically after 7:00 PM during gusty evening weather conditions.',
      fullBody:
          'For resident safety during windy evening spells, terrace access remains restricted after 7:00 PM until further notice.',
      category: 'General',
      priority: 'Urgent',
      timestamp: '29 Sep 2026 • 09:00 AM',
      issuedBy: 'Hostel Security & Warden',
      venueOrScope: 'Block A Terrace',
      attachmentName: 'Safety_Advisory_Notice.pdf',
      attachmentSize: '160 KB • PDF Document',
    ),
  ].obs;

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  int get totalCount => notices.length;
  int get unreadCount => notices.where((n) => n.isUnread).length;

  List<NoticeItem> get _filteredAll {
    final query = searchQuery.value.trim().toLowerCase();
    final cat = selectedCategory.value;
    final prio = selectedPriority.value;
    final readState = selectedReadFilter.value;

    return notices.where((item) {
      if (cat != 'All Notices' && item.category != cat) {
        return false;
      }
      if (prio != 'All Priorities' && item.priority != prio) {
        return false;
      }
      if (readState == 'Unread' && !item.isUnread) {
        return false;
      }
      if (readState == 'Read' && item.isUnread) {
        return false;
      }
      if (readState == 'Pinned' && !item.isPinned) {
        return false;
      }
      if (query.isNotEmpty) {
        final haystack =
            '${item.title} ${item.summary} ${item.category} ${item.issuedBy}'
                .toLowerCase();
        if (!haystack.contains(query)) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  List<NoticeItem> get pinnedNotices =>
      _filteredAll.where((n) => n.isPinned).toList();

  List<NoticeItem> get announcementNotices =>
      _filteredAll.where((n) => !n.isPinned).toList();

  void updateSearch(String value) {
    searchQuery.value = value;
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  void setCategory(String category) {
    selectedCategory.value = category;
  }

  void setPriority(String priority) {
    selectedPriority.value = priority;
  }

  void setReadFilter(String filter) {
    selectedReadFilter.value = filter;
  }

  void markAllAsRead() {
    for (int i = 0; i < notices.length; i++) {
      if (notices[i].isUnread) {
        notices[i] = notices[i].copyWith(isUnread: false);
      }
    }
  }

  void markNoticeRead(String id) {
    final idx = notices.indexWhere((n) => n.id == id);
    if (idx != -1 && notices[idx].isUnread) {
      notices[idx] = notices[idx].copyWith(isUnread: false);
    }
  }

  void showUnreadAlertSheet() {
    final unread = notices.where((n) => n.isUnread).toList();
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
        decoration: const BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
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
              Text(
                unread.isEmpty
                    ? 'All Caught Up!'
                    : '${unread.length} Unread Notices',
                style: AppTextStyles.titleMedium.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDarkNavy,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                unread.isEmpty
                    ? 'You have read all recent hostel announcements.'
                    : 'Tap any unread notice below to read full details.',
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textSlate,
                ),
              ),
              if (unread.isNotEmpty) ...[
                const SizedBox(height: 12),
                ...unread.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () {
                        Get.back();
                        showNoticeDetails(item);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.fieldBgLight,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.borderLight),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textDarkNavy,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.chevron_right_rounded,
                              size: 18,
                              color: AppColors.textSlate,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Close',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void showNoticeDetails(NoticeItem notice) {
    markNoticeRead(notice.id);
    Get.toNamed(AppRoutes.studentNoticeDetail, arguments: notice);
  }
}
