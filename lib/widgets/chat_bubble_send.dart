// send
import 'package:flutter/material.dart';
import 'package:bwa_chatty/theme.dart';

class SendChat extends StatelessWidget {
  final String? imageUrl;
  final String? text;
  final String? time;

  SendChat({this.imageUrl, this.text, this.time});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Tambahkan SizedBox untuk menjaga jarak dari kiri
          SizedBox(width: 50),
          // Hapus Expanded dan biarkan Container menyesuaikan dengan konten
          Flexible(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [
                  Text(
                    text!,
                    style: subtitleTextStyle.copyWith(color: blackColor),
                  ),
                  SizedBox(height: 5),
                  Text(
                    time!,
                    style: subtitleTextStyle.copyWith(color: greyColor),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 12),
          Image.asset(imageUrl!, width: 40, height: 40),
        ],
      ),
    );
  }
}
