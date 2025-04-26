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
          toY: pilates + betweenSpace + quickWorkout + 0.50,
          color: quickWorkoutColor,
          width: groupWidth,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50), topRight: Radius.circular(50)),
        ),
        BarChartRodData(
          fromY: 0,
          toY: pilates + 0.5,
          color: pilateColor,
          width: groupWidth,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50), topRight: Radius.circular(50)),
        ),
      ],
    );
  }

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
                style: TextStyles.headlineLargeDark(context).copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 16.sp,
                  color: ColorManager.mainBlack,
                ),
              ),
              LegendsListWidget(
                width: 20.w,
                height: 20.h,
                legends: [
                  Legend('إنتظار', pilateColor),
                  Legend('مرفوضة', quickWorkoutColor),
                  Legend('ملغاة', cyclingColor),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          AspectRatio(
            aspectRatio: (MediaQuery.of(context).size.width >= 1633) ? 4 : 3,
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
                  (index) => generateGroupData(0, 2, 3, 2, 20),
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
