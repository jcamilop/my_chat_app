import 'package:flutter/material.dart';
import 'package:my_chat_app/domain/entities/message.dart';

class BotMessageBubble extends StatelessWidget {

  final Message message;
  const BotMessageBubble({
    super.key, 
    required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.green
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              child:Text(message.text),
            ),
          ),

          
          SizedBox(height: 10,),
          _ImageBubble(message.imageUrl!)
          
      ],
    );
  }
}

class _ImageBubble extends StatelessWidget {

  final String imageUrl;

  const _ImageBubble(this.imageUrl);
  
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(20),
      child: Image.network(imageUrl,
      width: size.width * 0.5,
      height: 150,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null ) return child;
        

        return Container(
          width: size.width * 0.5,
          height: 150,
          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
          child: Text('cargado imagen'),
        );
      },
      )
    );
  }
}