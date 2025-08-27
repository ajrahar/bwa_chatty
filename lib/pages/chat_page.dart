import 'package:bwa_chatty/widgets/chat_bubble_receive.dart';
import 'package:bwa_chatty/widgets/chat_bubble_send.dart';
import 'package:flutter/material.dart';
import 'package:bwa_chatty/theme.dart';

class ChatPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        toolbarHeight: 80,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Jakarta Fair',
              style: titleTextStyle.copyWith(
                color: blackColor,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 2),
            Text(
              '14,209 members',
              style: subtitleTextStyle.copyWith(
                color: greyColor,
                fontSize: 14,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
        centerTitle: false,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Image.asset('assets/images/group1.png', width: 55, height: 55),
        ),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: Image.asset(
                'assets/images/call_btn.png',
                width: 35,
                height: 35,
              ),
            ),
          ),
        ],
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(25),
            bottomRight: Radius.circular(25),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              children: [
                // Contoh penggunaan ChatBubbleSend
                ReceiveChat(
                  imageUrl: 'assets/images/friend1.png',
                  text: 'How are you ya guys?',
                  time: '2:30',
                ),
                ReceiveChat(
                  imageUrl: 'assets/images/friend3.png',
                  text: 'Find here :P',
                  time: '3:11',
                ),
                SendChat(
                  imageUrl: 'assets/images/pic.png',
                  text:
                      'Thinking about how to deal with this client from hell...',
                  time: '22:08',
                ),
                ReceiveChat(
                  imageUrl: 'assets/images/friend2.png',
                  text: 'Love them',
                  time: '23:11',
                ),
                // Tambahkan lebih banyak pesan sesuai kebutuhan
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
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
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Type your message...',
                          border: InputBorder.none,
                          hintStyle: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                  Image.asset('assets/images/send_btn.png', width: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
