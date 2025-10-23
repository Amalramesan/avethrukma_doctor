import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/view/home/widget/search_bar_widget.dart';
import 'package:flutter/material.dart';

class TodayAppointmentsWidget extends StatelessWidget {
  const TodayAppointmentsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 24),
            child: Text(
              "Todays Appointments",
              style: AppStyles().herosub.copyWith(fontSize: 17),
            ),
          ),
        ),
        SizedBox(height: 20),
        Searchbar(),
        SizedBox(height: 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 24),
              child: Text(
                "Patient Name",
                style: AppStyles().onbordrdingsub.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Text(
                "Details",
                style: AppStyles().onbordrdingsub.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 40),
        Icon(Icons.calendar_month, size: 40),
        SizedBox(height: 10),
        Text("No appointment found", style: AppStyles().herohead),
      ],
    );
  }
}
