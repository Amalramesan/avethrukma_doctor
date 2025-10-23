import 'package:doctor_avetarukma/res/resources/app_colors.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/utils/commom_widgets/common_text_field_widget.dart';
import 'package:flutter/material.dart';

class ProfileFieldWidgets extends StatelessWidget {
  const ProfileFieldWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController firstNameController = TextEditingController();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                "About Me",
                style: AppStyles().herosubheading.copyWith(fontSize: 20),
              ),
            ),
            Row(
              children: [
                //edit email
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    backgroundColor: Colors.blue.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "Edit Email",
                    style: AppStyles().herosub.copyWith(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
                SizedBox(width: 4),
                //edit profile
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.edit, color: Colors.blue.shade700),
                ),
                SizedBox(width: 10),
              ],
            ),
          ],
        ),

        SizedBox(height: 10),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text("First Name"),
          ),
        ),
        SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: CommonTextFieldWidget(
            hinttext: 'First name',
            obscureText: false,
            controller: firstNameController,
            keyboardType: TextInputType.text,
          ),
        ),
        SizedBox(height: 20),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text("Last Name"),
          ),
        ),
        SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: CommonTextFieldWidget(
            hinttext: 'last name',
            obscureText: false,
            controller: firstNameController,
            keyboardType: TextInputType.text,
          ),
        ),
        SizedBox(height: 20),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text("Specialization"),
          ),
        ),
        SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: CommonTextFieldWidget(
            hinttext: 'specialization',
            obscureText: false,
            controller: firstNameController,
            keyboardType: TextInputType.text,
          ),
        ),
        SizedBox(height: 20),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text("Consultation Fee"),
          ),
        ),
        SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: CommonTextFieldWidget(
            hinttext: 'fee',
            obscureText: false,
            controller: firstNameController,
            keyboardType: TextInputType.text,
          ),
        ),
        SizedBox(height: 20),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text("Description"),
          ),
        ),
        SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: CommonTextFieldWidget(
            hinttext: 'description',
            obscureText: false,
            controller: firstNameController,
            keyboardType: TextInputType.text,
          ),
        ),
      ],
    );
  }
}
