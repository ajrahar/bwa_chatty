import 'package:bwa_chatty/pages/chat_page.dart';
import 'package:bwa_chatty/pages/home_page.dart';
import 'package:bwa_chatty/pages/message_page.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Poppins'),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/message': (context) => MessagePage(),
        '/chat': (context) => ChatPage(),
      },
    );
  }
}
