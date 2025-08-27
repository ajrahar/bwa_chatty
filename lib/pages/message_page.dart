// message_page.dart
import 'package:bwa_chatty/widgets/chat_bubble_receive.dart';
import 'package:bwa_chatty/widgets/chat_bubble_send.dart';
import 'package:bwa_chatty/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

// Represents a single message in the chat.
class Message {
  final String sender;
  final String text;
  final String time;

  Message({required this.sender, required this.text, required this.time});
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MessagePage(),
    );
  }
}

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  // Mock data for the chat messages.
  final List<Message> _messages = [
    Message(sender: 'Jane', text: 'How are ya guys?', time: '2:30'),
    Message(sender: 'John', text: 'Find here :P', time: '3:11'),
    Message(
      sender: 'Me',
      text: 'Thinking about how to deal with this client from hell...',
      time: '22:08',
    ),
    Message(sender: 'Jane', text: 'Love them', time: '23:11'),
    Message(sender: 'Me', text: 'Nice one', time: '23:18'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: CustomAppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: CircleAvatar(
            backgroundColor: Colors.blue.withOpacity(0.1),
            child: Image.asset('assets/images/group1.png'),
          ),
        ),
        title: Column(
          children: [
            const Text(
              'Jakarta Fair',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 2),
            Text(
              '14,209 members',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Colors.blue.withOpacity(0.1),
              child: Icon(Icons.call_rounded, color: Colors.blue),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemCount: _messages.length,
            itemBuilder: (context, index) {
              final message = _messages[index];
              if (message.sender == 'Me') {
                return SendChat(
                  text: message.text,
                  time: message.time,
                  imageUrl: 'assets/images/friend1.png',
                );
              } else {
                return ReceiveChat(
                  text: message.text,
                  time: message.time,
                  imageUrl: 'assets/images/friend2.png',
                );
              }
            },
          ),
          Align(alignment: Alignment.bottomCenter, child: _buildMessageInput()),
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Type message ...',
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 12.0,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8.0),
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue,
            ),
            child: const Icon(Icons.send_rounded, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
