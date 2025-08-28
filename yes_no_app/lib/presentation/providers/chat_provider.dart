import 'package:flutter/material.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answer.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier {

  
  final ScrollController chatScrollController = ScrollController();
  final GetYesNoAnswer getYesNoAnswer = GetYesNoAnswer();


  List<Message> messageList = [
    Message(text: "Hola", fromWho: FromWho.me),
  ];

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final trimmedText = text.trim();
    final isQuestion = trimmedText.endsWith("?");

    final newMessage = Message(text: text, fromWho: FromWho.me);

    messageList.add(newMessage);

    if (isQuestion) {
      yoursReply();
    }

    notifyListeners();
    moveScrollToBottom();
  }

Future<void> yoursReply() async {

    final yourMessage = await getYesNoAnswer.getAnswer();
    messageList.add(yourMessage);
    
    notifyListeners();
    moveScrollToBottom();
  }


  Future<void> moveScrollToBottom() async {

    await Future.delayed(const Duration(milliseconds: 100));

    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
