import 'dart:math';

import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/vitals/domain/entities/bp_graph_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          SizedBox(
            child: AspectRatio(
              aspectRatio: 1.5,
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
                      top: BorderSide(color: Colors.grey),
                    ),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(),
                    rightTitles: AxisTitles(),
                    bottomTitles: AxisTitles(
                        axisNameSize: 20,
                        axisNameWidget: Text(
                          'days'.tr(),
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              color: ThemeColors.primary),
                        ),
                        sideTitles:
                            SideTitles(showTitles: true, reservedSize: 40)),
                    leftTitles: AxisTitles(
                        axisNameSize: 20,
                        axisNameWidget: Text(
                          'bloodPressure'.tr(),
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              color: ThemeColors.primary),
                        ),
                        sideTitles:
                            SideTitles(showTitles: true, reservedSize: 40)),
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
