import 'package:flutter/material.dart';

class TimeOfDaySelector extends StatelessWidget {
  final bool morningSelected;
  final bool afternoonSelected;
  final bool eveningSelected;
  final Function(bool, bool, bool) onChanged;

  const TimeOfDaySelector({
    super.key,
    required this.morningSelected,
    required this.afternoonSelected,
    required this.eveningSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Time of Day',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: const Text('Morning', style: TextStyle(fontSize: 13)),
                value: morningSelected,
                onChanged: (val) =>
                    onChanged(val ?? false, afternoonSelected, eveningSelected),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
            Expanded(
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: const Text('Afternoon', style: TextStyle(fontSize: 13)),
                value: afternoonSelected,
                onChanged: (val) =>
                    onChanged(morningSelected, val ?? false, eveningSelected),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
          ],
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: MediaQuery.of(context).size.width / 2.2,
            child: CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: const Text('Evening', style: TextStyle(fontSize: 13)),
              value: eveningSelected,
              onChanged: (val) =>
                  onChanged(morningSelected, afternoonSelected, val ?? false),
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ),
        ),
      ],
    );
  }
}
