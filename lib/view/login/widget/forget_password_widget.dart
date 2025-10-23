
import 'package:doctor_avetarukma/res/core/config.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:flutter/material.dart';

class ForgetPasswordWidget extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  ForgetPasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize SizeConfig
    SizeConfig().init(context);

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(
          SizeConfig.widthPercentage(5),
        ), // same as 20 px approx
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const Icon(Icons.close, color: Colors.grey),
              ),
            ),
            SizeConfig.heightPercentage(0.6).toInt().kH, // ~5 px
            // Title
            Text("Forgot Password", style: AppStyles().resetmail),
            SizeConfig.heightPercentage(1.2).toInt().kH, // ~10 px
            // Subtitle
            Text(
              "Enter your email to receive a password reset link.",
              style: AppStyles().resetmailsub,
            ),
            SizeConfig.heightPercentage(1.8).toInt().kH, // ~15 px
            // Email input
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "Enter your email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizeConfig.heightPercentage(2.4).toInt().kH, // ~20 px
            // Send button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(
                    vertical: SizeConfig.heightPercentage(1.7), // ~14 px
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Password reset link sent!")),
                  );
                },
                child: Text(
                  "Send Reset Link",
                  style: AppStyles().resetmailbutton,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
