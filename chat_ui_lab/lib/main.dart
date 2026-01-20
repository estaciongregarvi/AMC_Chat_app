import 'package:flutter/material.dart';
import 'models/chat_message.dart';
import 'widgets/message_bubble.dart';
import 'widgets/input_bar.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat UI Lab - Complete ✅',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.redAccent,
      ),
      home: const ChatScreen(),
    );
  }
}

// ================= CHAT SCREEN =================

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> _messages = [
    ChatMessage(
      text: "User Hello",
      isUserMessage: true,
      timestamp: DateTime.now(),
    ),
    ChatMessage(
      text: "AI: Hi there 👋",
      isUserMessage: false,
      timestamp: DateTime.now(),
    ),
  ];

  void _onSendMessage(String message) {
    if (message.trim().isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(
          text: message,
          isUserMessage: true,
          timestamp: DateTime.now(),
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You sent: "$message"'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade100, // 🌸 PINK BACKGROUND
      appBar: AppBar(
        title: const Text('Chat UI'),
        backgroundColor: Colors.pink,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return MessageBubble(message: _messages[index]);
              },
            ),
          ),
          InputBar(onSendMessage: _onSendMessage),
        ],
      ),
    );
  }
}
