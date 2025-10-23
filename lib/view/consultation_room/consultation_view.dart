import 'package:doctor_avetarukma/view/consultation_room/widgets/chat_list_widget.dart';
import 'package:doctor_avetarukma/view/consultation_room/widgets/top_section_chat_widget.dart';
import 'package:flutter/material.dart';

class ConsultationView extends StatelessWidget {
  const ConsultationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TopSectionChatWidget(),
          Expanded(child: ChatListPage()),
        ],
      ),
    );
  }
}
