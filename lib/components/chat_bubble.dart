import 'package:chatter/theme/theme_provider.dart';
import 'package:flutter/material.dart ';
import 'package:provider/provider.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.message,
    required this.isCurrentUser,
  });
  final String message;
  final bool isCurrentUser;

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Provider.of<ThemeProvider>(context, listen: false).isDarkMode;

    return Container(
      decoration: BoxDecoration(
        color: isCurrentUser
            ? (isDarkMode ? Colors.grey.shade800 : Colors.grey.shade400)
            : (isDarkMode ? Colors.grey.shade900 : Colors.grey.shade500),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 12),
      child: Text(
        message,
        style: TextStyle(
          color: isDarkMode ? Colors.white : Colors.grey.shade700,
        ),
      ),
    );
  }
}
