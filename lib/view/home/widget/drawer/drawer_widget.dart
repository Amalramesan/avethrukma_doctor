import 'package:doctor_avetarukma/gen/assets.gen.dart';
import 'package:doctor_avetarukma/res/resources/app_colors.dart';
import 'package:doctor_avetarukma/res/routes/app_routes.dart';
import 'package:doctor_avetarukma/view/home/widget/drawer/list_tile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyDrawerWidget extends StatelessWidget {
  const MyDrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DrawerHeader(
            child: Center(
              child: Assets.images.avethrukma.image(height: 200, width: 200),
            ),
          ),
          const SizedBox(height: 10),
          DrawerItemWidget(
            icon: Icons.person,
            title: "Patients",
            onTap: () {
              context.go(AppRoutes.patient);
            },
          ),
          DrawerItemWidget(
            icon: Icons.payments,
            title: "Payments",
            onTap: () {
              context.go(AppRoutes.payments);
            },
          ),
          DrawerItemWidget(
            icon: Icons.calendar_today_outlined,
            title: "Appointments",
            onTap: () {
              context.go(AppRoutes.appointments);
            },
          ),
          DrawerItemWidget(
            icon: Icons.logout,
            title: "Logout",
            onTap: () {
              context.go(AppRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}
