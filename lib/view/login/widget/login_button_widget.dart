import 'package:doctor_avetarukma/res/core/config.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/view_model/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginButtonWidget extends StatelessWidget {
  const LoginButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    final loginController = Provider.of<LoginController>(context);

    return InkWell(
      onTap: () {
        print("Login button tapped!");
        loginController.login(context: context);
      },

      child: Container(
        width: SizeConfig.widthPercentage(90),
        height: SizeConfig.heightPercentage(6),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: loginController.isLoading
              ? const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: SizeConfig.widthPercentage(2)),
                    Text(
                      'Login',
                      style: AppStyles().button.copyWith(
                        fontSize: SizeConfig.widthPercentage(4.5),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
