import 'package:doctor_avetarukma/gen/assets.gen.dart';
import 'package:doctor_avetarukma/res/core/config.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/utils/commom_widgets/common_text_field_widget.dart';
import 'package:doctor_avetarukma/utils/validation.dart';
import 'package:doctor_avetarukma/view/login/widget/forget_password_widget.dart';
import 'package:doctor_avetarukma/view/login/widget/login_button_widget.dart';
import 'package:doctor_avetarukma/view_model/controller/login_controller.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class LoginWidget extends StatelessWidget {
  const LoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return ChangeNotifierProvider<LoginController>(
      create: (_) => LoginController(),
      child: Consumer<LoginController>(
        builder: (context, loginController, _) {
          return SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.only(top: SizeConfig.heightPercentage(5)),
                child: Form(
                  key: loginController.formKey, // <- Form key added here
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      Center(
                        child: Assets.images.avethrukma.image(
                          width: SizeConfig.widthPercentage(50),
                        ),
                      ),
                      SizedBox(height: SizeConfig.heightPercentage(2.5)),

                      Padding(
                        padding: EdgeInsets.only(
                          left: SizeConfig.widthPercentage(6),
                        ),
                        child: Text(
                          "Doctor Login",
                          style: AppStyles().loginheading,
                        ),
                      ),
                      SizedBox(height: SizeConfig.heightPercentage(2.5)),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: SizeConfig.widthPercentage(5),
                          ),
                          child: Text(
                            "Email",
                            style: AppStyles().onbordrdingsub,
                          ),
                        ),
                      ),
                      SizedBox(height: SizeConfig.heightPercentage(1.2)),

                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthPercentage(5),
                        ),
                        child: CommonTextFieldWidget(
                          hinttext: 'Enter your email',
                          icon: Icons.email,
                          obscureText: false,
                          controller: loginController.emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.validateEmail,
                        ),
                      ),
                      SizedBox(height: SizeConfig.heightPercentage(2.5)),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: SizeConfig.widthPercentage(5),
                          ),
                          child: Text(
                            "Password",
                            style: AppStyles().onbordrdingsub,
                          ),
                        ),
                      ),
                      SizedBox(height: SizeConfig.heightPercentage(1.2)),

                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthPercentage(5),
                        ),
                        child: CommonTextFieldWidget(
                          hinttext: 'Enter your password',
                          icon: Icons.password,
                          obscureText: true,
                          controller: loginController.passwordController,
                          keyboardType: TextInputType.text,
                          validator: Validators.validatePassword,
                        ),
                      ),
                      SizedBox(height: SizeConfig.heightPercentage(2.5)),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: SizeConfig.widthPercentage(6),
                          ),
                          child: TextButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => ForgetPasswordWidget(),
                              );
                            },
                            child: Text(
                              "Forgot password?",
                              style: AppStyles().onbordrdingsub,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: SizeConfig.heightPercentage(2.5)),

                      LoginButtonWidget(),
                      SizedBox(height: SizeConfig.heightPercentage(2.5)),

                      // Text(
                      //   "Or",
                      //   style: AppStyles().onbordrdingsub.copyWith(
                      //     color: Colors.grey,
                      //   ),
                      // ),
                      // SizedBox(height: SizeConfig.heightPercentage(1.2)),

                      // const LoginGoogleSignupWidget(),
                      // SizedBox(height: SizeConfig.heightPercentage(2.5)),

                      // Center(
                      //   child: Row(
                      //     mainAxisSize: MainAxisSize.min,
                      //     children: [
                      //       Text(
                      //         "New Here?",
                      //         style: AppStyles().onbordrdingsub,
                      //       ),
                      //       SizedBox(width: SizeConfig.widthPercentage(1.5)),
                      //       InkWell(
                      //         onTap: () => context.go(AppRoutes.registration),
                      //         child: Text(
                      //           "REGISTER",
                      //           style: AppStyles().onbordrdingsub.copyWith(
                      //             fontWeight: FontWeight.bold,
                      //           ),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
