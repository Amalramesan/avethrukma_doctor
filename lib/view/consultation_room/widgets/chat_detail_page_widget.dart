import 'package:doctor_avetarukma/view/consultation_room/widgets/chat_typing_field.dart';
import 'package:flutter/material.dart';

class ChatDetailPage extends StatelessWidget {
  final String name;
  final String avatarUrl;

  const ChatDetailPage({
    super.key,
    required this.name,
    required this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(avatarUrl)),
            const SizedBox(width: 10),
            Text(name),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.video_call, size: 30),
          ),
        ],
      ),
      body: Column(
        children: [
          //  Chat messages area
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                Align(
                  alignment: Alignment.centerLeft,
                  child: ChatBubble(message: "Hey! How are you?", isMe: false),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: ChatBubble(message: "I'm good! You?", isMe: true),
                ),
              ],
            ),
          ),

          // Chat input field
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: ChatInputField(),
            ),
          ),
        ],
      ),
    );
  }
}

//  Chat bubble widget
class ChatBubble extends StatelessWidget {
  final String message;
  final bool isMe;

  const ChatBubble({super.key, required this.message, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isMe ? Colors.green[100] : Colors.grey[300],
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(12),
          topRight: const Radius.circular(12),
          bottomLeft: isMe
              ? const Radius.circular(12)
              : const Radius.circular(0),
          bottomRight: isMe
              ? const Radius.circular(0)
              : const Radius.circular(12),
        ),
      ),
      child: Text(message),
    );
  }
}
