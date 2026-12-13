import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_bp_graph/get_bp_graph_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_graph_element/get_graph_element_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class MonthPickerForGraph extends StatefulWidget {
  MonthPickerForGraph(this.prev, {super.key});
  final String prev;

  @override
  State<MonthPickerForGraph> createState() => _MonthPickerForGraphState();
}

class _MonthPickerForGraphState extends State<MonthPickerForGraph> {
  int selectedMonth = DateTime.now().month - 1;
  int selectedYear = DateTime.now().year;

  final ScrollController _scrollController = ScrollController();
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
                      reconstructGraph();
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
                        child: Text(
                          monthAbbrevations[index],
                          style: GoogleFonts.inter(
                              fontSize: 15,
                              color: selectedMonth == index
                                  ? Colors.white
                                  : Colors.black),
                        ),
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
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
            icon: Icon(Icons.arrow_back_ios, color: ThemeColors.primary),
            onPressed: () {
              setState(() {
                selectedYear--;
              });
              reconstructGraph();
            }),
        Text(
          '$selectedYear',
          style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: ThemeColors.primary),
        ),
        IconButton(
          icon: Icon(Icons.arrow_forward_ios, color: ThemeColors.primary),
          onPressed: () {
            if (selectedYear < DateTime.now().year) {
              setState(() {
                selectedYear++;
              });
              reconstructGraph();
            }
          },
        )
      ],
    );
  }

  void reconstructGraph() {
    if (widget.prev == 'weight') {
      context.read<GetGraphElementBloc>().add(GetWeightGraphElementEvent(
          month: selectedMonth + 1, year: selectedYear));
    }
    if (widget.prev == 'blood') {
      context.read<GetBpGraphBloc>().add(
          GetBpGraphEventImp(month: selectedMonth + 1, year: selectedYear));
    }
    if (widget.prev == 'sugar') {
      context.read<GetGraphElementBloc>().add(GetSugarGraphElementEvent(
          month: selectedMonth + 1, year: selectedYear));
    }
  }
}
