

import 'package:flutter/material.dart';
import 'package:my_chat_app/config/helpers/get_yes_no_answer.dart';
import 'package:my_chat_app/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier {

 final getYesNoAnswer = GetYesNoAnswer(); 
  
  List<Message> messageList = [];


Future<void> sendMessage(String text)async{

  if(text.isEmpty)return;

  final myMessage = Message(
    text: text, 
    fromWho: FromWho.me);

   messageList.add(myMessage);
   notifyListeners(); 


  if (!text.trim().endsWith('?')) return;

   final yesNoModel = await getYesNoAnswer.getAnswer();

  final botMessage = Message(
    text:yesNoModel.answer, 
    fromWho: FromWho.bot,
    imageUrl: yesNoModel.image,
    );

    messageList.add(botMessage);
    notifyListeners();

}

}