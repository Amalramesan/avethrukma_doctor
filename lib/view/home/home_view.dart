import 'package:doctor_avetarukma/view/home/widget/drawer/drawer_widget.dart';
import 'package:doctor_avetarukma/view/home/widget/today_appointments_widget.dart';
import 'package:doctor_avetarukma/view/home/widget/top_section_home_widget.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MyDrawerWidget(),
      body: SingleChildScrollView(
        child: Column(
          children: [TopSectionHomeWidget(),
           TodayAppointmentsWidget()],
        ),
      ),
    );
  }
}
