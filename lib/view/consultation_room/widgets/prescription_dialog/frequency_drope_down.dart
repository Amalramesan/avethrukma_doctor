import 'package:flutter/material.dart';

class FrequencyDropdown extends StatelessWidget {
  final String selectedFrequency;
  final ValueChanged<String> onChanged;

  const FrequencyDropdown({
    super.key,
    required this.selectedFrequency,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final frequencies = [
      'Once Daily',
      'Twice Daily',
      'Three Times Daily',
      'Four Times Daily',
      'Every 6 Hours',
      'Every 8 Hours',
      'Every 12 Hours',
      'As Needed',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Frequency',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedFrequency,
              isExpanded: true,
              icon: const Icon(Icons.arrow_drop_down),
              items: frequencies.map((value) {
                return DropdownMenuItem(value: value, child: Text(value));
              }).toList(),
              onChanged: (val) => onChanged(val!),
            ),
          ),
        ),
      ],
    );
  }
}
