import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DangerSignDialog extends StatefulWidget {
  DangerSignDialog({super.key});

  @override
  State<DangerSignDialog> createState() => _DangerSignDialogState();
}

class _DangerSignDialogState extends State<DangerSignDialog> {
  bool isSelected = false;
  List<DangerModel> dangerSigns = [];
  void initState() {
    for (var danger in dangerSignQuestion) {
      dangerSigns.add(DangerModel(question: danger, answer: false));
    }
    dangerSigns.add(DangerModel(question: 'dangerNoSign'.tr(), answer: false));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Material(
      color: Colors.transparent,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.75,
        width: MediaQuery.of(context).size.width * 0.9,
        // padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20), color: Colors.white),
        child: Column(
          children: [
            top_part_danger_sign(context),
            Expanded(
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: dangerSigns.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              dangerSigns[index].question,
                              style: TextStyle(fontSize: 16),
                              maxLines: 20,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Checkbox(
                              value: dangerSigns[index].answer,
                              onChanged: (value) {
                                isSelected = false;
                                for (var danger in dangerSigns) {
                                  if (danger.answer) {
                                    isSelected = true;
                                  }
                                }
                                if (index == dangerSigns.length - 1) {
                                  if (isSelected &&
                                      !dangerSigns[index].answer) {
                                    return;
                                  }
                                } else {
                                  if (value!) {
                                    dangerSigns[dangerSigns.length - 1].answer =
                                        false;
                                  }
                                }
                                dangerSigns[index].answer = value!;
                                setState(() {});
                              })
                        ],
                      ),
                    );
                  }),
            ),
            danger_button(context)
          ],
        ),
      ),
    ));
  }

  MaterialButton danger_button(BuildContext context) {
    isSelected = false;
    for (var danger in dangerSigns) {
      if (danger.answer) {
        isSelected = true;
      }
    }
    return MaterialButton(
      onPressed: () {
        if (!isSelected) return;

        UserSimplePrefernce.setLastDangerSignSubmit(
            DateTime.now().toIso8601String());

        if (dangerSigns[dangerSigns.length - 1].answer) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              margin: EdgeInsets.all(20),
              behavior: SnackBarBehavior.floating,
              padding: EdgeInsets.all(10),
              backgroundColor: ThemeColors.primary,
              content: Text('dangerPositiveResponse'.tr())));
        } else {
          Navigator.pop(context);

          showDialog(
              context: context,
              builder: (context) => customeAlertDialog(context));
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        height: 50,
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(vertical: 20),
        child: Text(
          'save'.tr(),
          style: TextStyle(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
        ),
        decoration: BoxDecoration(
            color: isSelected ? ThemeColors.primary : Colors.grey,
            borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  AlertDialog customeAlertDialog(BuildContext context) {
    return AlertDialog(
      icon: Icon(
        Icons.warning_amber,
        color: ThemeColors.primary,
        size: 20,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'dangerNegativeResponse'.tr(),
            style: TextStyle(fontSize: 20),
            textAlign: TextAlign.justify,
          ),
          SizedBox(
            height: 10,
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: ThemeColors.primary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20))),
            onPressed: () {
              Navigator.pop(context);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                'ok'.tr(),
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white),
              ),
            ),
          )
        ],
      ),
    );
  }

  Container top_part_danger_sign(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ThemeColors.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      padding: EdgeInsets.all(16),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(
          'dangerSign'.tr(),
          style: GoogleFonts.lobster(
              fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
        ),
        IconButton(
          icon: Icon(Icons.close, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        )
      ]),
    );
  }
}

class DangerModel {
  String question;
  bool answer;
  DangerModel({required this.question, required this.answer});
}
