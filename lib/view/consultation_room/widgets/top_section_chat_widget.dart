import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/view/consultation_room/widgets/search_bar_chat_widget.dart';
import 'package:flutter/widgets.dart';

class TopSectionChatWidget extends StatelessWidget {
  const TopSectionChatWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: Text("Chat", style: AppStyles().chatheading),
          ),
          SizedBox(height: 20),
          Center(child: SearchBarChatWidget()),
          
        ],
      ),
    );
  }
}
