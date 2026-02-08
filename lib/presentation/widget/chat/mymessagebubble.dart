
import 'package:flutter/material.dart';
import 'package:my_chat_app/domain/entities/message.dart';


class MyMessageBubble extends StatelessWidget {

    final Message message;
  const MyMessageBubble({
    super.key, 
    required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
      children: [
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.blueAccent,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              child: Text(message.text, style: TextStyle(color: Colors.white),),
            ),
          ),
          SizedBox(height: 10,)
      ],
    );
  }
}