import 'package:doctor_avetarukma/view/consultation_room/consultation_view.dart';
import 'package:doctor_avetarukma/view/home/home_view.dart';
import 'package:doctor_avetarukma/view/profile/profile_view.dart';
import 'package:doctor_avetarukma/view/schedule/schedule_view.dart';
import 'package:flutter/material.dart';

class BottomNavExample extends StatefulWidget {
  const BottomNavExample({super.key});

  @override
  State<BottomNavExample> createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BottomNavExample> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    Center(child: HomeView()),
    Center(child: ConsultationView()),
    Center(child: ScheduleView()),
    Center(child: ProfileView()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_call),
            label: "Consultation ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined, size: 28),
            label: "Schedule",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 28),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
