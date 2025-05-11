import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/Theming/styles.dart';
import 'legend.dart';

class ChartSectionWidget extends StatelessWidget {
  final int? year;
  final int momth;
  final String week;
  const ChartSectionWidget({
    super.key,
    required this.year,
    required this.momth,
    required this.week,
  });
  final pilateColor = ColorManager.mainGreen;
  final cyclingColor = ColorManager.darkGrey;
  final quickWorkoutColor = Colors.red;
  final betweenSpace = 0.2;

  BarChartGroupData generateGroupData(
    int x,
    double pilates,
    double quickWorkout,
    double cycling,
    double groupWidth,
  ) {
    return BarChartGroupData(
      x: x,
      groupVertically: true,
      barRods: [
        BarChartRodData(
          fromY: pilates + betweenSpace + quickWorkout + betweenSpace,
          toY: pilates + betweenSpace + quickWorkout + betweenSpace + cycling,
          color: cyclingColor,
          width: groupWidth,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50), topRight: Radius.circular(50)),
        ),
        BarChartRodData(
          fromY: pilates + betweenSpace,
          toY: pilates + betweenSpace + quickWorkout + 0.6,
          color: quickWorkoutColor,
          width: groupWidth,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50), topRight: Radius.circular(50)),
        ),
        BarChartRodData(
          fromY: 0,
          toY: pilates + 0.6,
          color: pilateColor,
          width: groupWidth,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50), topRight: Radius.circular(50)),
        ),
      ],
    );
  }

  /// Creates a widget that displays a month abbreviation for the given [value].
  ///
  /// The [value] is interpreted as an integer and used to select a month
  /// abbreviation from a list of 12. The selected abbreviation is then used
  /// to create a [Text] widget, which is styled with a font size of 14,
  /// a black color, and a bold weight.
  ///
  /// The [meta] parameter is not used in this method.
  ///
  /// Returns a [SideTitleWidget] containing the created [Text] widget.
  Widget bottomTitles(double value, TitleMeta meta) {
    const style = TextStyle(
        fontSize: 14, color: Colors.black, fontWeight: FontWeight.bold);
    String text;
    switch (value.toInt()) {
      case 0:
        text = 'JAN';
        break;
      case 1:
        text = 'FEB';
        break;
      case 2:
        text = 'MAR';
        break;
      case 3:
        text = 'APR';
        break;
      case 4:
        text = 'MAY';
        break;
      case 5:
        text = 'JUN';
        break;
      case 6:
        text = 'JUL';
        break;
      case 7:
        text = 'AUG';
        break;
      case 8:
        text = 'SEP';
        break;
      case 9:
        text = 'OCT';
        break;
      case 10:
        text = 'NOV';
        break;
      case 11:
        text = 'DEC';
        break;
      default:
        text = '';
    }
    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text(text, style: style),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الطلبات',
                style: TextStyles.headlineSmallDark(context).copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: 8.sp,
                  color: ColorManager.mainBlack,
                ),
              ),
              LegendsListWidget(
                width: 15.w,
                height: 35.h,
                legends: [
                  Legend('إنتظار', pilateColor),
                  Legend('مؤجلة', quickWorkoutColor),
                  Legend('ملغاة', cyclingColor),
                ],
              ),
            ],
          ),
          Expanded(
            flex: 8,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceBetween,
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),
                  topTitles: const AxisTitles(),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: bottomTitles,
                      reservedSize: 30,
                    ),
                  ),
                ),
                barTouchData: BarTouchData(enabled: false),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                barGroups: List.generate(
                  12,
                  (index) => generateGroupData(0, 2, 3, 2, 10),
                ),
                maxY: 11 + (betweenSpace * 3),
                extraLinesData: ExtraLinesData(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
