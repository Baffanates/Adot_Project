import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/vitals/domain/entity/graph_entity.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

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
    // horizontalInterval = 1;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(right: 20, top: 20, left: 5, bottom: 5),
      decoration: BoxDecoration(
          color: ThemeColors.graphBackground,
          borderRadius: BorderRadius.circular(10)),
      child: SizedBox(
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
                      color: ThemeColors.graphline,
                      strokeWidth: 1,
                    );
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(color: ThemeColors.graphline, strokeWidth: 1);
                  }),
              borderData: FlBorderData(
                show: true,
                border: const Border(
                  right: BorderSide(color: ThemeColors.graphline),
                  left: BorderSide(
                    color: ThemeColors.graphline,
                  ),
                  top: BorderSide(
                    color: ThemeColors.graphline,
                  ),
                ),
              ),
              titlesData: FlTitlesData(
                topTitles: AxisTitles(),
                leftTitles: AxisTitles(
                  axisNameSize: 30,
                  axisNameWidget: Text(
                    widget.title,
                    style: CustomTextStyle.bodyGray,
                  ),
                  sideTitles: SideTitles(
                      getTitlesWidget: (value, meta) => Text(
                          meta.formattedValue,
                          style: CustomTextStyle.bodyGray),
                      interval: double.parse(horizontalInterval.toString()),
                      showTitles: true,
                      reservedSize: 30),
                ),

                //
                rightTitles: AxisTitles(),
                bottomTitles: AxisTitles(
                  axisNameSize: 20,
                  axisNameWidget: Container(
                    child: Text(
                      'Days',
                      style: CustomTextStyle.bodyGray,
                    ),
                  ),
                  sideTitles: SideTitles(
                      getTitlesWidget: (value, meta) => Text(
                          meta.formattedValue,
                          style: CustomTextStyle.bodyGray),
                      interval: 5,
                      showTitles: true,
                      reservedSize: 30),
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
    );
  }
}
