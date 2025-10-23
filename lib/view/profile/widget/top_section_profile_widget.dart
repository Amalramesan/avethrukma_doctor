import 'package:doctor_avetarukma/gen/assets.gen.dart';
import 'package:doctor_avetarukma/res/resources/app_colors.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:flutter/material.dart';

class TopSectionProfileWidget extends StatelessWidget {
  const TopSectionProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text("Profile", style: AppStyles().chatheading),
          ),
          const SizedBox(height: 20),
          Center(
            child: Column(
              children: [
                Stack(
                  children: [
                    // Profile avatar
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: Assets.images.doctor.provider(),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.secondry,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        padding: const EdgeInsets.all(6),
                        child: const Icon(
                          Icons.edit,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 16,
                ), // Spacing between avatar and details
                // User details
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Name: Dr Preetha P R",
                      style: AppStyles().herosub.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Email: amal.neurocode@gmail.com",
                      style: AppStyles().herosub.copyWith(
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        // color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.black.withOpacity(0.40),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Specialization:",
                            style: AppStyles().herosub.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Obstetrics & Gynecology",
                            style: AppStyles().herosub.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "MBBS, MS (OBG), DNB (OBG), MICOG, FMAS\nFellowship in Clinical Embryology (CMC, Vellore)",
                            style: AppStyles().herosub.copyWith(
                              fontSize: 14,
                              height: 1.4,
                              color: Colors.grey[800],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
