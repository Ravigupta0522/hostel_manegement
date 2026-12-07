import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controllers/student_mess_controller.dart';
import '../widgets/mess_action_buttons_row.dart';
import '../widgets/mess_hall_header_card.dart';
import '../widgets/mess_special_banner_card.dart';
import '../widgets/mess_timings_info_card.dart';
import '../widgets/mess_today_overview_grid.dart';
import '../widgets/mess_tomorrow_menu_card.dart';
import '../widgets/mess_top_bar.dart';

class DesktopStudentMessView extends GetView<StudentMessController> {
  const DesktopStudentMessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldDesktop,
      appBar: const MessTopBar(),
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
                    // Left Column: Hall Header, Special, Today Overview, Actions
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          MessHallHeaderCard(),
                          SizedBox(height: 18),
                          MessSpecialBannerCard(),
                          SizedBox(height: 20),
                          MessTodayOverviewGrid(),
                          SizedBox(height: 18),
                          MessActionButtonsRow(),
                        ],
                      ),
                    ),
                    SizedBox(width: 24),
                    // Right Column: Tomorrow's Menu & Timings Info
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          MessTomorrowMenuCard(),
                          SizedBox(height: 20),
                          MessTimingsInfoCard(),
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
