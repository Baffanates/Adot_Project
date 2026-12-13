import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PlaceHolderForEmptyListWidget extends StatelessWidget {
  final String title;
  final String content;
  final String buttonTitle;
  final VoidCallback onpressed;
  PlaceHolderForEmptyListWidget(
      {required this.buttonTitle,
      required this.content,
      required this.onpressed,
      required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            title,
            style: GoogleFonts.inter(fontWeight: FontWeight.bold),
          ),
          Text(content),
          ElevatedButton(onPressed: onpressed, child: Text(buttonTitle))
        ]),
      ),
    );
  }
}
