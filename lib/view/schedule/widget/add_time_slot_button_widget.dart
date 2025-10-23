import 'package:doctor_avetarukma/res/resources/app_colors.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/view/schedule/widget/add_time_slot_dialog_widget.dart';
import 'package:flutter/material.dart';

class AddTimeSlotButtonWidget extends StatelessWidget {
  const AddTimeSlotButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showDialog(
        context: context,
        builder: (context) => const AddTimeSlotDialog(day: "Thursday"),
      ),
      child: Container(
        height: 40,
        width: 100,
        decoration: BoxDecoration(
          color: Colors.black,
          border: Border.all(),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            "Add slots",
            style: AppStyles().button.copyWith(fontSize: 13),
          ),
        ),
      ),
    );
  }
}
