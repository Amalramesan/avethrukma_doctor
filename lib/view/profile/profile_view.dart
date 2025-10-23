
import 'package:doctor_avetarukma/view/profile/widget/profile_field_widgets.dart';
import 'package:doctor_avetarukma/view/profile/widget/top_section_profile_widget.dart';
import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            TopSectionProfileWidget(),
            SizedBox(height: 30),
            ProfileFieldWidgets(),
          ],
        ),
      ),
    );
  }
}
