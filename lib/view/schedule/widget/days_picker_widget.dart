import 'package:doctor_avetarukma/view_model/controller/calender_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import your provider file

class CustomDateSelector extends StatefulWidget {
  const CustomDateSelector({super.key});

  @override
  State<CustomDateSelector> createState() => _CustomDateSelectorState();
}

class _CustomDateSelectorState extends State<CustomDateSelector> {
  int selectedIndex = 0;
  final days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

  @override
  Widget build(BuildContext context) {
    final calendarProvider = Provider.of<CalendarProvider>(
      context,
      listen: false,
    );

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 2.5,
        ),
        itemCount: days.length,
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () {
              setState(() => selectedIndex = index);

              // 🔹 Map index (0 = Sun) to DateTime weekday (Sunday = 7)
              final weekday = index == 0 ? DateTime.sunday : index;
              calendarProvider.setSelectedWeekday(weekday);
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? Colors.black : const Color(0xFFD9DDE3),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                days[index],
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
