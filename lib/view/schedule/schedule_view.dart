import 'package:doctor_avetarukma/view/schedule/widget/available_dates_widget.dart';
import 'package:doctor_avetarukma/view/schedule/widget/available_time_slot_widget.dart';
import 'package:doctor_avetarukma/view_model/controller/calender_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:doctor_avetarukma/res/core/config.dart';
import 'package:doctor_avetarukma/view/schedule/widget/custom_calendar_widget.dart';
import 'package:doctor_avetarukma/view/schedule/widget/days_picker_widget.dart';
import 'package:doctor_avetarukma/view/schedule/widget/schedule_top_section_widget.dart';

class ScheduleView extends StatelessWidget {
  const ScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CalendarProvider(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ScheduleTopSectionWidget(),
                  20.kH,
                  CustomDateSelector(),
                  20.kH,
                  CustomCalendar(),
                  20.kH,
                  AvailableTimeSlotWidget(),
                  20.kH,
                  AvailableDatesWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
