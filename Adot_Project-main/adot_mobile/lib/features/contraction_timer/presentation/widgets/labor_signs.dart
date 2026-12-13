import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LaborSignDialog extends StatefulWidget {
  LaborSignDialog({super.key});

  @override
  State<LaborSignDialog> createState() => _LaborSignDialogState();
}

class _LaborSignDialogState extends State<LaborSignDialog> {
  List<bool> laborSignValues =
      List<bool>.filled(laborSignQuestions.length, false);

  bool _isShowingNoSymptoms = false;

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
            borderRadius: BorderRadius.circular(20),
            color: ThemeColors.backgroundColor),
        child: Column(
          children: [
            _header(context),
            Expanded(
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: laborSignQuestions.length + 1,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              index < laborSignQuestions.length
                                  ? laborSignQuestions[index]
                                  : "laborSignNotShowingAnySymptoms".tr(),
                              style: const TextStyle(fontSize: 16),
                              maxLines: 20,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (index < laborSignQuestions.length)
                            Checkbox(
                                value: laborSignValues[index],
                                onChanged: (value) {
                                  laborSignValues[index] =
                                      !laborSignValues[index];
                                  if (laborSignValues[index] &&
                                      _isShowingNoSymptoms) {
                                    _isShowingNoSymptoms = false;
                                  }
                                  setState(() {});
                                })
                          else
                            Checkbox(
                                value: _isShowingNoSymptoms,
                                onChanged: (value) {
                                  _isShowingNoSymptoms = !_isShowingNoSymptoms;
                                  if (_isShowingNoSymptoms &&
                                      laborSignValues.contains(true)) {
                                    for (int i = 0;
                                        i < laborSignValues.length;
                                        i++) {
                                      laborSignValues[i] = false;
                                    }
                                  }
                                  setState(() {});
                                })
                        ],
                      ),
                    );
                  }),
            ),
            _submitButton(context)
          ],
        ),
      ),
    ));
  }

  MaterialButton _submitButton(BuildContext context) {
    return MaterialButton(
      onPressed: () {
        if (!_isShowingNoSymptoms && !laborSignValues.contains(true)) return;
        Navigator.pop(context);
        if (laborSignValues.contains(true)) {
          showDialog(
              context: context,
              builder: (context) => _laborSignDialog(context));
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        height: 50,
        alignment: Alignment.center,
        margin: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
            color: !_isShowingNoSymptoms && !laborSignValues.contains(true)
                ? Colors.grey
                : ThemeColors.primary,
            borderRadius: BorderRadius.circular(20)),
        child: Text(
          'save'.tr(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Container _header(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: ThemeColors.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(
          'laborSigns'.tr(),
          style: GoogleFonts.lobster(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        )
      ]),
    );
  }

  AlertDialog _laborSignDialog(BuildContext context) {
    return AlertDialog(
      icon: const Icon(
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
            'laborNegativeResponse'.tr(),
            style: const TextStyle(fontSize: 20),
            textAlign: TextAlign.justify,
          ),
          const SizedBox(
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
                style: const TextStyle(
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
}
