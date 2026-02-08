
import 'package:flutter/material.dart';
import 'package:my_chat_app/presentation/providers/chat_providers.dart';
import 'package:provider/provider.dart';


class InputMessageBar extends StatefulWidget {
  const InputMessageBar({super.key});

  @override
    State<InputMessageBar> createState() => _InputMessageBarState();
  }
  class _InputMessageBarState extends State<InputMessageBar> {

    final messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final controller = context.read<ChatProvider>();
    final myFocusNode = FocusNode();

  final inputDecoration = InputDecoration(
    hintText: 'end your message with "?"'
  );
    
    return Padding(
            padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: inputDecoration,
                      controller: messageController,
                      focusNode: myFocusNode,
                      onTapOutside: (event) {
                        myFocusNode.unfocus();
                      },
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                     final textvalue = messageController.value.text;
                     controller.sendMessage(textvalue);

                     messageController.clear();
                    }, 
                    
                    icon: Icon(Icons.send)
                    )
                    
                  ],
              ),
            );
        
  }
}