import 'package:doctor_avetarukma/view/consultation_room/widgets/prescription_dialog/confirm_button.dart';
import 'package:doctor_avetarukma/view/consultation_room/widgets/prescription_dialog/frequency_drope_down.dart';
import 'package:doctor_avetarukma/view/consultation_room/widgets/prescription_dialog/medicin_field.dart';
import 'package:flutter/material.dart';
import 'time_of_day_selector.dart';
import 'date_selector.dart';
import 'instruction_field.dart';

class PrescriptionDialog extends StatefulWidget {
  const PrescriptionDialog({super.key});

  @override
  State<PrescriptionDialog> createState() => _PrescriptionDialogState();
}

class _PrescriptionDialogState extends State<PrescriptionDialog> {
  final TextEditingController medicineController = TextEditingController();
  final TextEditingController instructionsController = TextEditingController();

  String selectedFrequency = 'Once Daily';
  bool morningSelected = false;
  bool afternoonSelected = false;
  bool eveningSelected = false;
  DateTime? startDate;
  DateTime? endDate;

  @override
  void dispose() {
    medicineController.dispose();
    instructionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text(
        "Prescription",
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MedicineField(controller: medicineController),
              const SizedBox(height: 16),
              FrequencyDropdown(
                selectedFrequency: selectedFrequency,
                onChanged: (val) => setState(() => selectedFrequency = val),
              ),
              const SizedBox(height: 16),
              TimeOfDaySelector(
                morningSelected: morningSelected,
                afternoonSelected: afternoonSelected,
                eveningSelected: eveningSelected,
                onChanged: (m, a, e) {
                  setState(() {
                    morningSelected = m;
                    afternoonSelected = a;
                    eveningSelected = e;
                  });
                },
              ),
              const SizedBox(height: 16),
              DateSelector(
                label: "Start Date",
                date: startDate,
                onTap: (picked) => setState(() => startDate = picked),
              ),
              const SizedBox(height: 16),
              DateSelector(
                label: "End Date",
                date: endDate,
                onTap: (picked) => setState(() => endDate = picked),
              ),
              const SizedBox(height: 16),
              InstructionField(controller: instructionsController),
            ],
          ),
        ),
      ),
      actions: [
        DialogActions(
          onCancel: () => Navigator.pop(context),
          onConfirm: () {
            final prescription = {
              'medicineName': medicineController.text,
              'frequency': selectedFrequency,
              'morning': morningSelected,
              'afternoon': afternoonSelected,
              'evening': eveningSelected,
              'startDate': startDate,
              'endDate': endDate,
              'instructions': instructionsController.text,
            };
            Navigator.pop(context, prescription);
          },
        ),
      ],
    );
  }
}
