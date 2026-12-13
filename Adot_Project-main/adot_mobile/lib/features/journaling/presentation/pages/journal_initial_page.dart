import 'package:adot_mobile/core/constants/colors.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:easy_localization/easy_localization.dart';

class JournalInitialPage extends StatelessWidget {
  const JournalInitialPage({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          toolbarHeight: 100,
          foregroundColor: Colors.black,
          title: Text(
            "journal".tr(),
            style: GoogleFonts.inter(),
          ),
          centerTitle: true,
          leading: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(Icons.arrow_back)),
          actions: [
            // PopupMenuButton(
            //   surfaceTintColor: Colors.white,
            //   itemBuilder: (context) => [
            //     PopupMenuItem(
            //       height: 0,
            //       child: Text("showAllData".tr()),
            //       onTap: () {
            //         context.push(RouteNames.journalListRoute);
            //       },
            //     )
            //   ],
            //   offset: Offset(-20, 40),
            //   padding: EdgeInsets.all(0),
            //   color: Colors.white,
            // ),

            TextButton(
              onPressed: () {
                context.push(RouteNames.journalListRoute);
              },
              child: Text(
                "showAllData".tr(),
                style: GoogleFonts.inter(color: textColor),
              ),
            )
          ]),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          height: height - 140,
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(40)),
          child: Stack(
            children: [
              Container(
                height: height * 0.58,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: Image.asset("assets/images/journal/journal.png")
                            .image,
                        fit: BoxFit.cover),
                    borderRadius: BorderRadius.circular(40)),
              ),
              Positioned.fill(
                  child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: 80,
                  width: width * 0.88,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image:
                              Image.asset("assets/images/journal/journal.png")
                                  .image,
                          fit: BoxFit.cover),
                      borderRadius: BorderRadius.circular(40)),
                  child: InkWell(
                    onTap: () {
                      context.push(RouteNames.writeJournal);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                          height: 60,
                          width: width * 0.8,
                          child: Center(
                            child: Text(
                              "startJournaling".tr(),
                              style: GoogleFonts.inter(
                                  color: textColor,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30))),
                    ),
                  ),
                ),
              )),
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding:
                      const EdgeInsets.only(left: 10.0, top: 30, right: 10),
                  child: Text(
                    "keepJournaling".tr(),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(fontSize: 26, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
