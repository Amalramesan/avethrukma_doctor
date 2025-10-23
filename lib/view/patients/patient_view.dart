import 'package:doctor_avetarukma/view/patients/widget/patient_list_widget.dart';
import 'package:doctor_avetarukma/view/patients/widget/top_patient_section_widget.dart';
import 'package:flutter/material.dart';

class PatientView extends StatelessWidget {
  const PatientView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [TopPatientSectionWidget(),
      
       PatientListWidget()]),
    );
  }
}
