import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/view/schedule/widget/add_time_slot_button_widget.dart';
import 'package:flutter/material.dart';

class AvailableTimeSlotWidget extends StatelessWidget {
  const AvailableTimeSlotWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Available Time Slots", style: AppStyles().herohead),
            AddTimeSlotButtonWidget(),
          ],
        ),
      ],
    );
  }
}
