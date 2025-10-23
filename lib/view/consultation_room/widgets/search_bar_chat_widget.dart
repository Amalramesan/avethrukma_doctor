import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SearchBarChatWidget extends StatelessWidget {
  const SearchBarChatWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      width: 380,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.20),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 20, top: 17),
              child: Icon(Icons.search, color: Colors.black.withOpacity(0.60)),
            ),
          ),
          SizedBox(width: 8),
          Text(
            "search patients by name or email id",
            style: AppStyles().herosubheading.copyWith(
              fontSize: 15,
              color: Colors.black.withOpacity(0.60),
            ),
          ),
        ],
      ),
    );
  }
}
