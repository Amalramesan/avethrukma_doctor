import 'package:flutter/material.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';

class CommonSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? iconColor;
  final double width;
  final double height;

  const CommonSearchField({
    super.key,
    required this.hintText, // ✅ Made required
    this.controller,
    this.onChanged,
    this.onTap,
    this.backgroundColor,
    this.iconColor,
    this.width = 380,
    this.height = 55,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.grey.withOpacity(0.20),
        borderRadius: BorderRadius.circular(25),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        style: AppStyles().herosubheading.copyWith(
              fontSize: 15,
              color: Colors.black,
            ),
        decoration: InputDecoration(
          prefixIcon: Icon(
            Icons.search,
            color: iconColor ?? Colors.black.withOpacity(0.60),
          ),
          hintText: hintText,
          hintStyle: AppStyles().herosubheading.copyWith(
                fontSize: 15,
                color: Colors.black.withOpacity(0.60),
              ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}
