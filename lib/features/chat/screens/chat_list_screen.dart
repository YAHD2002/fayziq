import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../routes/app_routes.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
      ),
      body: ListView(
        children: const [
          ChatTile(name: 'Alice', lastMessage: 'Hello there'),
          ChatTile(name: 'Bob', lastMessage: 'How are you?'),
          ChatTile(name: 'Charlie', lastMessage: 'Let’s test PQC'),
        ],
      ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final String name;
  final String lastMessage;

  const ChatTile({
    super.key,
    required this.name,
    required this.lastMessage,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: TColors.primary,
        child: Icon(Icons.person, color: Colors.white),
      ),
      title: Text(name),
      subtitle: Text(lastMessage),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.chat,
          arguments: name,
        );
      },
    );
  }
}
