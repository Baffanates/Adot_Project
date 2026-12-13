import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RecordedTimerWidget extends StatelessWidget {
  const RecordedTimerWidget({
    super.key,
    required this.duration,
  });
  final String duration;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            duration,
            style: GoogleFonts.inter(
              fontSize: 25.0,
              color: ThemeColors.primary,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Container(
            width: 50.0,
            height: 50.0,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 2.0,
                  offset: const Offset(0, 2),
                ),
              ],
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Center(
              child: Container(
                width: 40.0,
                height: 40.0,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFFDDFED), Color(0xFFEBCDB5)]),
                    border: Border.all(
                      color: const Color(0xFFBF2929).withOpacity(0.3),
                      width: 1,
                    )),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: EdgeInsets.only(top: 2, right: 3),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.3),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: width * 0.2,
          ),
        ],
      ),
    );
  }
}
