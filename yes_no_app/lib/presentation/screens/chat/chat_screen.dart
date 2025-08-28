import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/your_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarChat(
        titulo: "Dembele 🦟",
        avatarUrl:
            "https://imgs.search.brave.com/i5GiodNsOfh4D9iYT1cxzNfK83EFjIxV7UCivow1kUg/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9lMDAt/bWFyY2EudWVjZG4u/ZXMvYXNzZXRzL211/bHRpbWVkaWEvaW1h/Z2VuZXMvMjAyNS8w/Ni8xNC8xNzQ5ODk2/Nzk4NzY3Mi5qcGc",
      ),
      body: _ChatView(),
    );
  }
}

class AppBarChat extends StatelessWidget implements PreferredSizeWidget {
  final String titulo;
  final String? avatarUrl;
  final List<IconButton>? acciones;

  const AppBarChat({
    super.key,
    required this.titulo,
    this.avatarUrl,
    this.acciones,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: avatarUrl != null
          ? Padding(
              padding: const EdgeInsets.only(left: 5),
              child: CircleAvatar(backgroundImage: NetworkImage(avatarUrl!)),
            )
          : null,
      title: Text(titulo),
      centerTitle: false,
      actions: acciones,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];

                  return (message.fromWho == FromWho.yours)
                      ? YourMessageBubble(message: message)
                      : MyMessageBubble(message: message);
                },
              ),
            ),
             MessageFieldBox(onValue: (String value) { chatProvider.sendMessage(value); },),
          ],
        ),
      ),
    );
  }
}
