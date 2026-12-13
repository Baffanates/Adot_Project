import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/vitals/domain/entities/graph_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';

class PaintGraphWidget extends StatefulWidget {
  PaintGraphWidget(
      {required this.maxp,
      required this.minp,
      required this.title,
      required this.points,
      super.key});
  final List<GraphEntity> points;
  final String title;
  final int maxp;
  final int minp;

  @override
  State<PaintGraphWidget> createState() => _PaintGraphWidgetState();
}

class _PaintGraphWidgetState extends State<PaintGraphWidget> {
  double maxpoint = 160;
  double minpoint = 40;
  int horizontalInterval = 10;
  @override
  void initState() {
    // TODO: implement initState
    for (GraphEntity p in widget.points) {
      if (maxpoint < p.averageValue) {
        maxpoint = p.averageValue;
      }
      if (minpoint > p.averageValue) {
        minpoint = p.averageValue;
      }
    }
    // if (maxpoint <= minpoint) {

    //   maxpoint = 150;

    //   minpoint = 40;
    // }

    horizontalInterval = ((maxpoint - minpoint) / 6).ceil();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          SizedBox(
            child: AspectRatio(
              aspectRatio: 1.3,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                      horizontalInterval:
                          double.parse(horizontalInterval.toString()),
                      verticalInterval: 5,
                      getDrawingHorizontalLine: (value) {
                        return FlLine(
                          color: Colors.grey.shade400,
                          strokeWidth: 1,
                        );
                      },
                      getDrawingVerticalLine: (value) {
                        return FlLine(
                            color: Colors.grey.shade400, strokeWidth: 1);
                      }),
                  borderData: FlBorderData(
                    show: true,
                    border: const Border(
                      right: BorderSide(color: Colors.grey),
                      // bottom: BorderSide(
                      //   color: Colors.grey,
                      // ),
                      // left: BorderSide(
                      //   color: Colors.grey,
                      // ),
                      top: BorderSide(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(
                        //   axisNameWidget: Container(
                        //     child: Text('Days',
                        //         style: TextStyle(
                        //             fontWeight: FontWeight.bold,
                        //             color: ThemeColors.primary)),
                        //   ),
                        //   // sideTitles: SideTitles(showTitles: true),
                        ),
                    leftTitles: AxisTitles(
                      axisNameSize: 20,
                      axisNameWidget: Text(
                        widget.title,
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            color: ThemeColors.primary),
                      ),
                      sideTitles:
                          SideTitles(showTitles: true, reservedSize: 40),
                    ),

                    //
                    rightTitles: AxisTitles(),
                    bottomTitles: AxisTitles(
                      axisNameSize: 20,
                      axisNameWidget: Container(
                        child: Text(
                          'days'.tr(),
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              color: ThemeColors.primary),
                        ),
                      ),
                      sideTitles:
                          SideTitles(showTitles: true, reservedSize: 30),
                    ),
                  ),
                  minY: minpoint,
                  maxY: maxpoint,
                  minX: 1,
                  maxX: 30,
                  // baselineX: 10,
                  // baselineY: 1,
                  lineBarsData: [
                    LineChartBarData(
                      preventCurveOverShooting: true,
                      // preventCurveOvershootingThreshold: 4,
                      barWidth: 1.5,
                      // isStepLineChart: true,

                      // isCurved: true,
                      // curveSmoothness: 0.1,
                      dotData: const FlDotData(show: true),
                      // isCurved: true,
                      color: const Color(0XFFAE709F),
                      spots: widget.points
                          .map((e) => FlSpot(
                              double.parse(e.day.toString()), e.averageValue))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
