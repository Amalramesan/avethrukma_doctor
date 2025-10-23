import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:flutter/material.dart';

class AddTimeSlotDialog extends StatefulWidget {
  final String day;
  const AddTimeSlotDialog({super.key, required this.day});

  @override
  State<AddTimeSlotDialog> createState() => _AddTimeSlotDialogState();
}

class _AddTimeSlotDialogState extends State<AddTimeSlotDialog> {
  String selectedMonth = 'October';
  String selectedShift = 'Morning (1 AM – 12 PM)';
  String selectedDuration = '30 minutes';

  int selectedStartHour = 6;
  int selectedStartMinute = 0;
  String selectedStartPeriod = 'AM';

  int selectedEndHour = 7;
  int selectedEndMinute = 0;
  String selectedEndPeriod = 'AM';

  final months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  InputDecoration _outlinedField(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Colors.black26, width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Colors.black26, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Colors.black, width: 1),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
  );

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title + close button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Add Time Slot for ${widget.day}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Month & Year
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: selectedMonth,
                      decoration: _outlinedField('Month'),
                      items: months.map((month) {
                        return DropdownMenuItem(
                          value: month,
                          child: Text(month),
                        );
                      }).toList(),
                      onChanged: (value) =>
                          setState(() => selectedMonth = value!),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      initialValue: '2025',
                      decoration: _outlinedField('Year'),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Shift
              DropdownButtonFormField<String>(
                value: selectedShift,
                decoration: _outlinedField('Shift'),
                items: const [
                  DropdownMenuItem(
                    value: 'Morning (1 AM – 12 PM)',
                    child: Text('Morning (1 AM – 12 PM)'),
                  ),
                  DropdownMenuItem(
                    value: 'Afternoon (12 PM – 5 PM)',
                    child: Text('Afternoon (12 PM – 5 PM)'),
                  ),
                  DropdownMenuItem(
                    value: 'Evening (5 PM – 10 PM)',
                    child: Text('Evening (5 PM – 10 PM)'),
                  ),
                ],
                onChanged: (value) => setState(() => selectedShift = value!),
              ),

              const SizedBox(height: 20),

              // Start Time
              const Text(
                'Start Time',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: _buildTimeDropdown(
                      selectedStartHour,
                      (v) => setState(() => selectedStartHour = v),
                      1,
                      12,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(":"),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildTimeDropdown(
                      selectedStartMinute,
                      (v) => setState(() => selectedStartMinute = v),
                      0,
                      59,
                      step: 5,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildAmPmDropdown(
                      selectedStartPeriod,
                      (v) => setState(() => selectedStartPeriod = v),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // End Time
              const Text(
                'End Time',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: _buildTimeDropdown(
                      selectedEndHour,
                      (v) => setState(() => selectedEndHour = v),
                      1,
                      12,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(":"),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildTimeDropdown(
                      selectedEndMinute,
                      (v) => setState(() => selectedEndMinute = v),
                      0,
                      59,
                      step: 5,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildAmPmDropdown(
                      selectedEndPeriod,
                      (v) => setState(() => selectedEndPeriod = v),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Duration
              DropdownButtonFormField<String>(
                value: selectedDuration,
                decoration: _outlinedField('Duration (minutes)'),
                items: const [
                  DropdownMenuItem(
                    value: '15 minutes',
                    child: Text('15 minutes'),
                  ),
                  DropdownMenuItem(
                    value: '30 minutes',
                    child: Text('30 minutes'),
                  ),
                  DropdownMenuItem(
                    value: '45 minutes',
                    child: Text('45 minutes'),
                  ),
                  DropdownMenuItem(
                    value: '60 minutes',
                    child: Text('60 minutes'),
                  ),
                ],
                onChanged: (value) => setState(() => selectedDuration = value!),
              ),

              const SizedBox(height: 30),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: const Size(80, 40),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                     
                    },
                    child: Text(
                      'Save',
                      style: AppStyles().button.copyWith(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Time Dropdown (with rectangle style)
  Widget _buildTimeDropdown(
    int current,
    ValueChanged<int> onChanged,
    int min,
    int max, {
    int step = 1,
  }) {
    return DropdownButtonFormField<int>(
      value: current,
      decoration: _outlinedField(''),
      items: [
        for (int i = min; i <= max; i += step)
          DropdownMenuItem(value: i, child: Text(i.toString().padLeft(2, '0'))),
      ],
      onChanged: (value) {
        if (value != null) onChanged(value);
      },
    );
  }

    Widget _buildAmPmDropdown(String current, ValueChanged<String> onChanged) {
    return DropdownButtonFormField<String>(
      value: current,
      decoration: _outlinedField(''),
      items: const [
        DropdownMenuItem(value: 'AM', child: Text('AM')),
        DropdownMenuItem(value: 'PM', child: Text('PM')),
      ],
      onChanged: (value) {
        if (value != null) onChanged(value);
      },
    );
  }
}
 