import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/res/routes/app_routes.dart';
import 'package:doctor_avetarukma/utils/commom_widgets/common_fillture_button.dart';
import 'package:doctor_avetarukma/utils/commom_widgets/common_search_field.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TopPatientSectionWidget extends StatelessWidget {
  const TopPatientSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  context.go(AppRoutes.homebar);
                },
                icon: Icon(Icons.arrow_back),
              ),

              Text("Patients", style: AppStyles().chatheading),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 45),
            child: Text(
              "Manage and view patient information",
              style: AppStyles().herosub.copyWith(color: Colors.grey),
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CommonFilterButton(
                label: "By Month/Year",
                icon: Icons.filter_alt,

                onPressed: () {},
              ),
              const SizedBox(width: 8),
              CommonFilterButton(
                label: "Date Range",
                icon: Icons.calendar_today,

                onPressed: () {},
              ),
            ],
          ),
          SizedBox(height: 20),
          Center(child: CommonSearchField(hintText: 'Search by patient name')),
        ],
      ),
    );
  }
}
