import 'package:doctor_avetarukma/view/appointments/widget/appointment_list_widget.dart';
import 'package:doctor_avetarukma/view/appointments/widget/appointment_top_section_widget.dart';
import 'package:flutter/material.dart';

class AppointmentsView extends StatelessWidget {
  const AppointmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [AppointmentTopSectionWidget(), AppointmentListWidget()],
      ),
    );
  }
}
