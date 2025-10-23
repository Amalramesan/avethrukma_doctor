import 'package:doctor_avetarukma/gen/assets.gen.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/view/home/widget/dashboard_items_widget.dart';
import 'package:flutter/material.dart';

class TopSectionHomeWidget extends StatelessWidget {
  const TopSectionHomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Row(
            children: [
              Builder(
                builder: (context) {
                  return IconButton(
                    icon: const Icon(Icons.menu, size: 25),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  );
                },
              ),

              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: Assets.images.doctor.provider(),
                ),
              ),

              const SizedBox(width: 12),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome Back,", style: AppStyles().resetmail),
                  Text("Dr Preetha P R", style: AppStyles().onbordrdingsub),
                ],
              ),

              const Spacer(),

              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications, size: 30),
              ),
            ],
          ),

          const SizedBox(height: 23),

          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 25),
              child: Text("DashBoard", style: AppStyles().chatheading),
            ),
          ),

          // Dashboard Section
          const DashboardItemsWidget(),
        ],
      ),
    );
  }
}
