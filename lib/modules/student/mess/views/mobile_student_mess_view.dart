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

class MobileStudentMessView extends GetView<StudentMessController> {
  const MobileStudentMessView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      appBar: MessTopBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Dining Hall Header Card (Central Dining Hall A, Open Now)
              MessHallHeaderCard(),
              SizedBox(height: 14),

              // 2. Chef's Today's Special Glowing Blue Banner
              MessSpecialBannerCard(),
              SizedBox(height: 18),

              // 3. Today's Menu Overview (2x2 Grid)
              MessTodayOverviewGrid(),
              SizedBox(height: 16),

              // 4. Action Buttons: View Weekly Menu & Submit Food Feedback
              MessActionButtonsRow(),
              SizedBox(height: 18),

              // 5. Tomorrow's Menu Card
              MessTomorrowMenuCard(),
              SizedBox(height: 16),

              // 6. Mess Timings & Information Footer Card
              MessTimingsInfoCard(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
