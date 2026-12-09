import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../controllers/student_notices_controller.dart';

class NoticeCard extends GetView<StudentNoticesController> {
  final NoticeItem notice;
  final bool highlightPinned;

  const NoticeCard({
    super.key,
    required this.notice,
    this.highlightPinned = false,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = highlightPinned
        ? const Color(0xFFFCA5A5)
        : AppColors.borderLight;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => controller.showNoticeDetails(notice),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: borderColor,
              width: highlightPinned ? 1.2 : 1.0,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x05000000),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Badges Row + Unread Blue Dot
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        if (notice.isPinned)
                          const _BadgePill(
                            label: 'Pinned',
                            icon: Icons.push_pin_rounded,
                            bg: Color(0xFFF1F5F9),
                            fg: AppColors.textDarkNavy,
                          ),
                        if (highlightPinned || notice.priority != 'Normal')
                          _PriorityBadge(priority: notice.priority),
                        _BadgePill(
                          label: notice.category,
                          bg: const Color(0xFFF1F5F9),
                          fg: const Color(0xFF334155),
                        ),
                        if (!highlightPinned && notice.priority == 'Normal')
                          _PriorityBadge(priority: notice.priority),
                      ],
                    ),
                  ),
                  if (notice.isUnread) ...[
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF1E3A8A),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 11),

              // Title
              Text(
                notice.title,
                style: AppTextStyles.titleSmall.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDarkNavy,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 6),

              // Summary
              Text(
                notice.summary,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF475569),
                  height: 1.45,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 12),
              const Divider(height: 1, color: AppColors.divider),
              const SizedBox(height: 10),

              // Footer Timestamp + View Details
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      notice.timestamp,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSlate,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View Details',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 14,
                        color: Color(0xFF1E3A8A),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PriorityBadge extends StatelessWidget {
  final String priority;

  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (priority) {
      'Urgent' => (const Color(0xFFFEE2E2), const Color(0xFFDC2626)),
      'Important' => (const Color(0xFFE0F2FE), const Color(0xFF0369A1)),
      _ => (const Color(0xFFEFF6FF), const Color(0xFF475569)),
    };

    return _BadgePill(label: priority, bg: bg, fg: fg);
  }
}

class _BadgePill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color bg;
  final Color fg;

  const _BadgePill({
    required this.label,
    this.icon,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3.5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 11, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
