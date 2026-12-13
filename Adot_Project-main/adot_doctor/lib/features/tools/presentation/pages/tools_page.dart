import 'package:go_router/go_router.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/colors/colors.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Miscellaneous Tools',
                maxLines: 2,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: ThemeColors.blueGrey700)),
            const SizedBox(
              height: 20,
            ),
            Wrap(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width / 2 - 30,
                  height: MediaQuery.of(context).size.width / 2 - 30,
                  margin: const EdgeInsets.all(5),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: ThemeColors.lightGrey2,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      context.push(RouteNames.dueDateCalculator);
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                            margin: const EdgeInsets.all(10),
                            width: 80,
                            height: 80,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: ThemeColors.lightGrey2,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Image.asset(AppImages.dueDateCalculator)),
                        Text('Due Date Calculator',
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                                fontSize: 15, fontWeight: FontWeight.w400)),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width / 2 - 30,
                  height: MediaQuery.of(context).size.width / 2 - 30,
                  margin: const EdgeInsets.all(5),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: ThemeColors.lightGrey2,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      context.push(RouteNames.referencesRoute);
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                            margin: const EdgeInsets.all(10),
                            width: 80,
                            height: 80,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: ThemeColors.lightGrey2,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Image.asset(AppImages.references)),
                        Text('References',
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                                fontSize: 15, fontWeight: FontWeight.w400)),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
