import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:flutter/material.dart';

class AppointmentListWidget extends StatelessWidget {
  const AppointmentListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 23),
                child: Text(
                  "patient names",
                  style: AppStyles().herosub.copyWith(fontSize: 17),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 23),
              child: Text(
                "Actions",
                style: AppStyles().herosub.copyWith(fontSize: 17),
              ),
            ),
          ],
        ),

        SizedBox(height: 200),
        Icon(Icons.calendar_month, size: 40),
        SizedBox(height: 10),
        Text("No appointments found", style: AppStyles().herohead),
      ],
    );
  }
}
