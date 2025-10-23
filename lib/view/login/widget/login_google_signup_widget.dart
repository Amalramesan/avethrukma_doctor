import 'package:doctor_avetarukma/gen/assets.gen.dart';
import 'package:doctor_avetarukma/res/core/config.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:flutter/material.dart';

class LoginGoogleSignupWidget extends StatelessWidget {
  const LoginGoogleSignupWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize SizeConfig
    SizeConfig().init(context);

    return Container(
      height: SizeConfig.heightPercentage(5), // same: 5% of screen height
      width: SizeConfig.widthPercentage(80), // same: 80% of screen width
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.images.googel.image(
            height: SizeConfig.heightPercentage(2.5), // same as before
            width: SizeConfig.heightPercentage(2.5),
          ),
          SizedBox(width: SizeConfig.widthPercentage(2)), // spacing
          Text(
            "Sign up with Google",
            style: AppStyles().onbordrdingsub.copyWith(
              fontSize: SizeConfig.widthPercentage(4), // responsive font size
            ),
          ),
        ],
      ),
    );
  }
}
