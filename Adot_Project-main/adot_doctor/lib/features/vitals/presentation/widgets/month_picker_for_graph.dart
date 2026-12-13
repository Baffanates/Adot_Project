import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MonthPickerForGraph extends StatefulWidget {
  MonthPickerForGraph(
      {required this.onMonthSelected,
      required this.lastMonth,
      required this.lastYear,
      super.key});
  final Function onMonthSelected;
  int lastYear;
  int lastMonth;

  @override
  State<MonthPickerForGraph> createState() => _MonthPickerForGraphState();
}

class _MonthPickerForGraphState extends State<MonthPickerForGraph> {
  int selectedMonth = DateTime.now().month - 1;
  int selectedYear = DateTime.now().year;

  final ScrollController _scrollController =
      ScrollController(initialScrollOffset: DateTime.now().month * 50);
  void scrollToIndex(int index) {
    double itemHeight = index * 60.0;

    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        itemHeight,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    }
  }

  @override
  void initState() {
    super.initState();

    scrollToIndex(selectedMonth);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          yearPicker(),
          Expanded(
            child: ListView.builder(
                controller: _scrollController,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: 12,
                itemBuilder: ((context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(
                        () {
                          selectedMonth = index;
                        },
                      );
                      widget.onMonthSelected(
                          month: selectedMonth + 1, year: selectedYear);
                    },
                    child: Container(
                      margin: EdgeInsets.all(8),
                      padding: EdgeInsets.all(8),
                      width: 60,
                      decoration: BoxDecoration(
                          color: selectedMonth == index
                              ? ThemeColors.primary
                              : Colors.grey[100],
                          borderRadius: BorderRadius.circular(10)),
                      child: Center(
                        child: Text(monthAbbrevations[index],
                            style: selectedMonth == index
                                ? CustomTextStyle.whiteTextSmall
                                : CustomTextStyle.blackTextSmall),
                      ),
                    ),
                  );
                })),
          ),
          SizedBox(
            height: 10,
          )
        ],
      ),
    );
  }

  Row yearPicker() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        IconButton(
            icon: Icon(Icons.arrow_back_ios, color: ThemeColors.primary),
            onPressed: () {
              if (selectedYear == widget.lastYear) {
                customSnackBar(
                    'This Mother did not have any data prior to this year.');
                return;
              }
              setState(() {
                selectedYear--;
              });
              widget.onMonthSelected(
                  month: selectedMonth + 1, year: selectedYear);
            }),
        Text(
          '$selectedYear',
          style: CustomTextStyle.bodyGray,
        ),
        IconButton(
          icon: Icon(Icons.arrow_forward_ios, color: ThemeColors.primary),
          onPressed: () {
            if (selectedYear < DateTime.now().year) {
              setState(() {
                selectedYear++;
              });
              widget.onMonthSelected(
                  month: selectedMonth + 1, year: selectedYear);
            }
          },
        )
      ],
    );
  }
}
