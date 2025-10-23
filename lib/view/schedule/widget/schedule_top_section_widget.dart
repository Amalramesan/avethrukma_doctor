import 'package:doctor_avetarukma/res/core/config.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:flutter/material.dart';

class ScheduleTopSectionWidget extends StatelessWidget {
  const ScheduleTopSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Schedules", style: AppStyles().chatheading),
          15.kH,
          Text("Days", style: AppStyles().herohead),
        ],
      ),
    );
  }
}
