import 'package:doctor_avetarukma/view/consultation_room/widgets/chat_detail_page_widget.dart';
import 'package:flutter/material.dart';

class ChatListPage extends StatelessWidget {
  final List<Map<String, String>> chats = [
    {
      'name': 'Alice',
      'message': 'Hey! How are you?',
      'time': '10:45 AM',
      'avatar': 'https://i.pravatar.cc/150?img=1',
    },
    {
      'name': 'Bob',
      'message': 'Let’s meet tomorrow.',
      'time': '9:12 AM',
      'avatar': 'https://i.pravatar.cc/150?img=2',
    },
    {
      'name': 'Charlie',
      'message': 'Got the files!',
      'time': 'Yesterday',
      'avatar': 'https://i.pravatar.cc/150?img=3',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: chats.length,
      separatorBuilder: (context, index) => const Divider(
        indent: 70,
        height: 0,
        thickness: 0.5,
        color: Colors.grey,
      ),
      itemBuilder: (context, index) {
        final chat = chats[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(chat['avatar']!),
            radius: 24,
          ),
          title: Text(
            chat['name']!,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(chat['message']!),
          trailing: Text(
            chat['time']!,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatDetailPage(
                  name: chat['name']!,
                  avatarUrl: chat['avatar']!,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
