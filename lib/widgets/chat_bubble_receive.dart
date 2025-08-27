// receive
import 'package:flutter/material.dart';
import 'package:bwa_chatty/theme.dart';

class ReceiveChat extends StatelessWidget {
  final String? imageUrl;
  final String? text;
  final String? time;

  ReceiveChat({this.imageUrl, this.text, this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Image.asset(imageUrl!, width: 40, height: 40),
          SizedBox(width: 12),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: greyColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              // Corrected alignment
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text!,
                  style: subtitleTextStyle.copyWith(color: whiteColor),
                ),
                SizedBox(height: 5),
                Text(
                  time!,
                  style: subtitleTextStyle.copyWith(color: whiteColor),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
        ],
      ),
    );
  }
}
