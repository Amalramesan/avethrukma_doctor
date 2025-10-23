import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/utils/commom_widgets/common_fillture_button.dart';
import 'package:doctor_avetarukma/utils/commom_widgets/common_search_field.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentTopSectionWidget extends StatelessWidget {
  const PaymentTopSectionWidget({super.key});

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
                  context.pop();
                },
                icon: Icon(Icons.arrow_back),
              ),

              Text("Payments", style: AppStyles().chatheading),
            ],
          ),
          SizedBox(height: 10),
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
