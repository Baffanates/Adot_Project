import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class TopPart extends StatelessWidget {
  final Color txtColor;
  Color skipColor;
  bool displaySkip;
  TopPart(
      {super.key,
      required this.txtColor,
      required this.skipColor,
      this.displaySkip = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20, top: 40, bottom: 60),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Adot',
            style:
                TextStyle(fontFamily: "Miama", fontSize: 30, color: txtColor),
          ),
          if (displaySkip)
            TextButton(
              onPressed: () {
                UserSimplePrefernce.setOnBoardingStatus();
                context.go(RouteNames.signupRoute);
              },
              child: Text("skip_button_text".tr(),
                  style: GoogleFonts.lato(
                      color: skipColor, fontWeight: FontWeight.w600)),
            )
        ],
      ),
    );
  }
}
