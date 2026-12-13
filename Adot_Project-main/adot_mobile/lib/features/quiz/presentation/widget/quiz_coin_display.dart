import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizCoinDisplay extends StatefulWidget {
  final Color backgroundColor;
  final String icon;
  final String text;
  final int gain; // Changed to int for simplicity in animation

  QuizCoinDisplay({
    required this.gain,
    required this.text,
    required this.icon,
    required this.backgroundColor,
    super.key,
  });

  @override
  _QuizCoinDisplayState createState() => _QuizCoinDisplayState();
}

class _QuizCoinDisplayState extends State<QuizCoinDisplay> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            widget.text,
            style: GoogleFonts.poppins(color: Colors.white, fontSize: 15),
          ),
          const SizedBox(height: 5),
          Container(
            width: 130,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(widget.icon, height: 30),
                const SizedBox(width: 10),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 500),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(0, -1),
                        end: Offset(0, 0),
                      ).animate(animation),
                      child: child,
                    );
                  },
                  child: Text(
                    widget.gain.toString(),
                    key: ValueKey<int>(widget.gain),
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      color: widget.backgroundColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
