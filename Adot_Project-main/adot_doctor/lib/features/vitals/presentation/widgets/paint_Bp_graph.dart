import 'dart:math';

import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/vitals/domain/entity/bp_graph_entity.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PaintGraphBpWidget extends StatefulWidget {
  const PaintGraphBpWidget({required this.points, super.key});
  final List<BpGraphEntity> points;

  @override
  State<PaintGraphBpWidget> createState() => _PaintGraphBpWidgetState();
}

class _PaintGraphBpWidgetState extends State<PaintGraphBpWidget> {
  double maxpoint = 240;
  double minpoint = 60;
  int horizontalInterval = 10;
  @override
  void initState() {
    // TODO: implement initState
    for (BpGraphEntity p in widget.points) {
      if (maxpoint < max(p.systolic!, p.diastolic!)) {
        maxpoint = max(p.systolic! as double, p.diastolic! as double);
      }
      if (minpoint > min(p.systolic!, p.diastolic!)) {
        minpoint = min(p.systolic! as double, p.diastolic! as double);
      }
    }

    horizontalInterval = ((maxpoint - minpoint) / 6).ceil();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(right: 20, top: 20, left: 5, bottom: 5),
      decoration: BoxDecoration(
          color: ThemeColors.graphBackground,
          borderRadius: BorderRadius.circular(10)),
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
                          color: ThemeColors.graphline,
                          strokeWidth: 1,
                        );
                      },
                      getDrawingVerticalLine: (value) {
                        return FlLine(
                            color: ThemeColors.graphline, strokeWidth: 1);
                      }),
                  borderData: FlBorderData(
                    show: true,
                    border: const Border(
                      right: BorderSide(
                        color: ThemeColors.graphline,
                      ),
                      top: BorderSide(
                        color: ThemeColors.graphline,
                      ),
                    ),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(),
                    rightTitles: AxisTitles(),
                    bottomTitles: AxisTitles(
                        axisNameSize: 30,
                        axisNameWidget:
                            Text('Days', style: CustomTextStyle.bodyGray),
                        sideTitles: SideTitles(
                            getTitlesWidget: (value, meta) => Text(
                                meta.formattedValue,
                                style: CustomTextStyle.bodyGray),
                            interval: 5,
                            showTitles: true,
                            reservedSize: 30)),
                    leftTitles: AxisTitles(
                      axisNameSize: 30,
                      axisNameWidget: Text('Blood Pressure',
                          style: CustomTextStyle.bodyGray),
                      sideTitles: SideTitles(
                          getTitlesWidget: (value, meta) => Text(
                              meta.formattedValue,
                              style: CustomTextStyle.bodyGray),
                          interval: double.parse(horizontalInterval.toString()),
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
                      dotData: FlDotData(show: true),
                      // isCurved: true,
                      color: Color(0XFFAE709F),
                      spots: widget.points
                          .map((e) => FlSpot(double.parse(e.day.toString()),
                              double.parse(e.diastolic.toString())))
                          .toList(),
                    ),
                    LineChartBarData(
                      preventCurveOverShooting: true,
                      // preventCurveOvershootingThreshold: 4,
                      barWidth: 1.5,
                      // isStepLineChart: true,

                      // isCurved: true,
                      // curveSmoothness: 0.1,
                      dotData: FlDotData(show: true),
                      // isCurved: true,
                      color: Color(0XFF975BB2),
                      spots: widget.points
                          .map((e) => FlSpot(double.parse(e.day.toString()),
                              double.parse(e.systolic.toString())))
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
