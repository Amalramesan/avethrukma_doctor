import 'package:doctor_avetarukma/view_model/controller/calender_controller.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';


class AvailableDatesWidget extends StatelessWidget {
  const AvailableDatesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CalendarProvider>(
      builder: (context, calendar, _) {
        final availableDates = calendar.availableDates;

        if (calendar.selectedWeekday == null) {
          return const SizedBox(); // nothing selected
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              // 🔹 "All Dates" chip
              _buildChip("All Dates", isPrimary: true),

              // 🔹 Each date chip
              ...availableDates.map((date) {
                final formatted = DateFormat('MMM d, yyyy').format(date);
                return _buildChip(formatted);
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChip(String label, {bool isPrimary = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(
          color: isPrimary ? Colors.black : Colors.grey.shade400,
        ),
        borderRadius: BorderRadius.circular(8),
        color: isPrimary ? Colors.black : Colors.white,
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isPrimary ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
