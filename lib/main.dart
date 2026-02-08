import 'package:flutter/material.dart';
import 'package:my_chat_app/presentation/screens/chat/chat_screen.dart';
import 'package:provider/provider.dart';
import 'package:my_chat_app/presentation/providers/chat_providers.dart';

void main() => runApp(ChangeNotifierProvider(
  create:(_)=> ChatProvider(),
  child:  MyApp()
  )
);


class MyApp   extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}
  
