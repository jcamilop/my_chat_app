import 'package:flutter/material.dart';
import 'package:my_chat_app/domain/entities/message.dart';
import 'package:my_chat_app/presentation/widget/chat/botmessagebubble.dart';
import 'package:my_chat_app/presentation/widget/chat/mymessagebubble.dart';
import 'package:my_chat_app/presentation/widget/shared/input_message_bar.dart';
import 'package:my_chat_app/presentation/providers/chat_providers.dart';
import 'package:provider/provider.dart';

/// ChatView es un StatefulWidget porque necesitamos manejar el ScrollController
/// para hacer que la lista de mensajes haga scroll automáticamente al final.
class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  // Controlador para manejar el scroll del ListView
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    // Inicializamos el controller cuando se crea el widget
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    // Liberamos el controller cuando el widget se destruye para evitar fugas de memoria
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Escuchamos cambios en ChatProvider
    final chatProvider = context.watch<ChatProvider>();

    // Scroll automático: después de que la UI se pinte, bajamos al último mensaje
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });

    return SafeArea(
      child: Column(
        children: [
          // La lista de mensajes ocupa todo el espacio disponible
          Expanded(
            child: ListView.builder(
              controller: _scrollController, // Conectamos el ScrollController
              itemCount: chatProvider.messageList.length,
              itemBuilder: (context, index) {
                final message = chatProvider.messageList[index];

                // Decidimos qué burbuja mostrar según quién envió el mensaje
                return (message.fromWho == FromWho.bot)
                    ? BotMessageBubble(message: message)
                    : MyMessageBubble(message: message);
              },
            ),
          ),
          // Barra de input de mensajes, siempre visible abajo
           InputMessageBar(),
        ],
      ),
    );
  }
}
