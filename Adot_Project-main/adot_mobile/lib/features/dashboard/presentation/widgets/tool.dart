import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Tool extends StatelessWidget {
  const Tool(
      {super.key,
      required this.title,
      required this.action,
      required this.image,
      required this.url});
  final String title;
  final String action;
  final String image;
  final String url;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width * 0.4,
      height: 190,
      child: GestureDetector(
        onTap: () {
          context.push(url);
        },
        child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(245, 245, 245, 100),
              borderRadius: BorderRadius.all(Radius.circular(15)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 0.2,
                  blurRadius: 0.2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Image.asset(
                  image,
                  height: 80,
                  width: 80,
                ),
                title == "contractionTimerTitle".tr()
                    ? const SizedBox(
                        height: 15,
                      )
                    : title == "journalTitle".tr()
                        ? const SizedBox(
                            height: 6,
                          )
                        : title == "kickCounterTitle".tr()
                            ? const SizedBox(
                                height: 20,
                              )
                            : const SizedBox(
                                height: 0,
                              ),
                SizedBox(
                  width: 100,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                title == "kickCounterTitle".tr()
                    ? const SizedBox(
                        height: 14,
                      )
                    : title == "journalTitle".tr()
                        ? const SizedBox(
                            height: 14,
                          )
                        : const SizedBox(
                            height: 5,
                          ),
                Text(
                  action,
                  style: GoogleFonts.inter(
                    color: Color.fromRGBO(107, 119, 154, 100),
                    fontWeight: FontWeight.w200,
                  ),
                )
              ],
            )),
      ),
    );
  }
}
