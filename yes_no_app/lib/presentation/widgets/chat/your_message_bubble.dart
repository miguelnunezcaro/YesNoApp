import 'package:flutter/material.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class YourMessageBubble extends StatelessWidget {
  const YourMessageBubble({super.key, required this.message});
  final Message message;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MessageTextField(colors: colors, message: message),
        SizedBox(height: 5),

        _ImageBubble(imageUrl: message.imageUrl!),

        SizedBox(height: 10),
      ],
    );
  }
}

class MessageTextField extends StatelessWidget {
  const MessageTextField({
    super.key,
    required this.colors,
    required this.message,
  });

  final ColorScheme colors;
  final Message message;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: colors.secondary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Text(message.text, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class _ImageBubble extends StatelessWidget {

  const _ImageBubble({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        imageUrl,
        width: size.width * 0.5,
        height: 150,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: size.width * 0.5,
            height: 150,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text("Dembele 🦟 está mandando un gif..."),
          );
        },
      ),
    );
  }
}
