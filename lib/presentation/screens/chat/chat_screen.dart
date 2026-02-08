
import 'package:flutter/material.dart';
import 'package:my_chat_app/presentation/widget/shared/chat_view.dart';
//import 'package:my_chat_app/presentation/providers/chat_providers.dart';
//import 'package:provider/provider.dart';





class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Icon(Icons.call),
          )
        ],
        backgroundColor: Colors.transparent,
        elevation: 20,
        centerTitle: true,
        title: Text('Chat Bot'),
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          child: CircleAvatar(
            backgroundColor: Colors.green,
            backgroundImage: NetworkImage('https://localo.com/es/assets/img/definitions/what-is-bot.webp'),
          ),
        ),
      ),

      body: ChatView() 
    );
  }
}
