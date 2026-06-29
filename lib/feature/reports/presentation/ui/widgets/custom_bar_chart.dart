import 'package:ecoshid/feature/reports/logic/monthly_consumption/monthly_consumption_cubit.dart';
import 'package:ecoshid/feature/reports/logic/monthly_consumption/monthly_consumption_state.dart';
import 'package:ecoshid/feature/reports/logic/weekly_consumption/weekly_consumption_cubit.dart';
import 'package:ecoshid/feature/reports/logic/weekly_consumption/weekly_consumption_state.dart';
import 'package:ecoshid/feature/reports/logic/yearly_consumption/yearly_consumption_cubit.dart';
import 'package:ecoshid/feature/reports/logic/yearly_consumption/yearly_consumption_state.dart';
import 'package:ecoshid/feature/reports/presentation/cubit/reports_cubit.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../cubit/reports_state.dart';

class CustomBarChart extends StatelessWidget {
  const CustomBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportsCubit, ReportsState>(
      builder: (context, state) {
        final int select = state.selectedIndex;

        if (select == 0) {
          return BlocBuilder<WeeklyConsumptionCubit, WeeklyConsumptionState>(
            builder: (context, weeklyState) => weeklyState.maybeWhen(
              success: (response) =>
                  _buildWeeklyChart(response.data?.weeks ?? []),
              error: (error) =>
              (error.code == 404 ||
                  (error.message
                      ?.toLowerCase()
                      .contains('plan') ??
                      false))
                  ? _buildWeeklyChart([], showZero: true)
                  : _buildEmptyState(
                error.message ?? "No weekly data",
              ),
              orElse: () => Skeletonizer(
                enabled: true,
                child: _buildWeeklyChart([]),
              ),
            ),
          );
        } else if (select == 1) {
          return BlocBuilder<MonthlyConsumptionCubit,
              MonthlyConsumptionState>(
            builder: (context, monthlyState) =>
                monthlyState.maybeWhen(
                  success: (response) =>
                      _buildMonthlyChart(response.data?.months ?? []),
                  error: (error) =>
                  (error.code == 404 ||
                      (error.message
                          ?.toLowerCase()
                          .contains('plan') ??
                          false))
                      ? _buildMonthlyChart([], showZero: true)
                      : _buildEmptyState(
                    error.message ?? "No monthly data",
                  ),
                  orElse: () => Skeletonizer(
                    enabled: true,
                    child: _buildMonthlyChart([]),
                  ),
                ),
          );
        } else {
          return BlocBuilder<YearlyConsumptionCubit,
              YearlyConsumptionState>(
            builder: (context, yearlyState) =>
                yearlyState.maybeWhen(
                  success: (response) =>
                      _buildYearlyChart(response.data?.years ?? []),
                  error: (error) =>
                  (error.code == 404 ||
                      (error.message
                          ?.toLowerCase()
                          .contains('plan') ??
                          false))
                      ? _buildYearlyChart([], showZero: true)
                      : _buildEmptyState(
                    error.message ?? "No yearly data",
                  ),
                  orElse: () => Skeletonizer(
                    enabled: true,
                    child: _buildYearlyChart([]),
                  ),
                ),
          );
        }
      },
    );
  }

  double _getMaxY(List data) {
    double maxVal = 0;

    for (var item in data) {
      double val = (item.consumption ?? 0).toDouble();

      if (val > maxVal) {
        maxVal = val;
      }
    }

    return maxVal > 0 ? (maxVal * 1.5) : 100;
  }

  FlGridData _getGridData({bool horizontal = true}) {
    return FlGridData(
      show: true,
      drawHorizontalLine: horizontal,
      drawVerticalLine: !horizontal,
      getDrawingHorizontalLine: (val) => FlLine(
        color: Colors.grey.withValues(alpha: 0.3),
        strokeWidth: 0.7,
      ),
      getDrawingVerticalLine: (val) => FlLine(
        color: Colors.grey.withValues(alpha: 0.3),
        strokeWidth: 0.7,
      ),
    );
  }

  BarTouchData _getBarTouchData() {
    return BarTouchData(
      enabled: true,
      touchTooltipData: BarTouchTooltipData(
        getTooltipColor: (_) => Colors.transparent,
        tooltipPadding: EdgeInsets.only(bottom: 4.sp),
        tooltipMargin: 0,
        getTooltipItem: (group, groupIndex, rod, rodIndex) {
          return BarTooltipItem(
            rod.toY.toStringAsFixed(1),
            TextStyle(
              color: AppColors.primaryColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
            ),
          );
        },
      ),
    );
  }

  Widget _buildWeeklyChart(
      List weeks, {
        bool showZero = false,
      }) {
    final bool hasData = weeks.isNotEmpty;

    return AspectRatio(
      aspectRatio: 1.5,
      child: BarChart(
        BarChartData(
          maxY: _getMaxY(weeks),
          borderData: FlBorderData(show: false),
          gridData: _getGridData(horizontal: true),
          barTouchData: _getBarTouchData(),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 20.sp,
                interval: 1,
                getTitlesWidget: (v, m) {
                  final index = v.toInt();
                  final isValidIndex = hasData && index >= 0 && index < weeks.length;

                  return SideTitleWidget(
                    space: 6.sp,
                     meta: m,
                    child: SizedBox(
                      width: 50.sp,
                      child: Text(
                        isValidIndex ? 'Week ${weeks[index].week}' : 'Week ${index + 1}',
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.secondaryTextColor,
                          fontSize: 11.sp,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 42.sp,
                interval: _getMaxY(weeks) / 4,
                getTitlesWidget: (v, m) {
                  return Text(
                    '${v.toInt()}K',
                    style: TextStyle(
                      color: AppColors.secondaryTextColor,
                      fontSize: 9.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  );
                },
              ),
            ),
          ),
          barGroups: List.generate(
            hasData ? weeks.length : 4,
                (i) => BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: hasData
                      ? (weeks[i].consumption?.toDouble() ?? 0)
                      : (showZero ? 0 : 20),
                  width: 24.w,
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMonthlyChart(
      List months, {
        bool showZero = false,
      }) {
    final bool hasData = months.isNotEmpty;

    const monthLabels = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];

    final double maxY = _getMaxY(months);
    final double interval = (maxY / 2).ceilToDouble();

    return RotatedBox(
      quarterTurns: 1,
      child: AspectRatio(
        aspectRatio: 1.4,
        child: BarChart(
          BarChartData(
            maxY: maxY,
            borderData: FlBorderData(show: false),
            gridData: _getGridData(horizontal: false),
            barTouchData: _getBarTouchData(),
            titlesData: FlTitlesData(
              leftTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),

              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 35.sp,
                  getTitlesWidget: (value, meta) {
                    return SideTitleWidget(
                      meta: meta,
                      space: 8,
                      child: RotatedBox(
                        quarterTurns: -1,
                        child: SizedBox(
                          width: 35.w,
                          child: Text(
                            hasData
                                ? (months[value.toInt()].month ?? "")
                                : monthLabels[value.toInt()],
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppColors.secondaryTextColor,
                              fontSize: 10.sp,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
          rightTitles: AxisTitles(
          sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 38.sp,
          interval: interval,
          getTitlesWidget: (value, meta) {
            return SideTitleWidget(
              meta: meta,
              fitInside: SideTitleFitInsideData(
                enabled: true,
                distanceFromEdge: 0,
                parentAxisSize: meta.parentAxisSize,
                axisPosition: meta.axisPosition,
              ),
              space: 4,
              child: RotatedBox(
                quarterTurns: -1,
                child: Text(
                  '${value.toInt()}K',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.secondaryTextColor,
                    fontSize: 10.sp,
                  ),
                ),
              ),
            );
          },
        ),
      ),
            ),

            barGroups: List.generate(
              hasData ? months.length : 12,
                  (i) => BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: hasData
                        ? (months[i].consumption?.toDouble() ?? 0)
                        : (showZero ? 0 : 10),
                    width: 10.w,
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  Widget _buildYearlyChart(
      List years, {
        bool showZero = false,
      }) {
    final bool hasData = years.isNotEmpty;

    return AspectRatio(
      aspectRatio: 1.5,
      child: BarChart(
        BarChartData(
          maxY: _getMaxY(years),
          borderData: FlBorderData(show: false),
          gridData: _getGridData(horizontal: true),
          barTouchData: _getBarTouchData(),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30.sp,
                getTitlesWidget: (v, m) {
                  return Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Text(
                      hasData
                          ? (years[v.toInt()].year?.toString() ?? "")
                          : '${2023 + v.toInt()}',
                      style: TextStyle(
                        color: AppColors.secondaryTextColor,
                        fontSize: 11.sp,
                      ),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 42.sp,
                interval: _getMaxY(years) / 4,
                getTitlesWidget: (v, m) {
                  return Text(
                    '${v.toInt()}K',
                    style: TextStyle(
                      color: AppColors.secondaryTextColor,
                      fontSize: 9.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  );
                },
              ),
            ),
          ),
          barGroups: List.generate(
            hasData ? years.length : 4,
                (i) => BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: hasData
                      ? (years[i].consumption?.toDouble() ?? 0)
                      : (showZero ? 0 : 50),
                  width: 24.w,
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return AspectRatio(
      aspectRatio: 1.5,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.bar_chart_rounded,
              color: AppColors.secondaryTextColor.withValues(alpha: 0.2),
              size: 40.sp,
            ),
            SizedBox(height: 8.h),
            Text(
              message,
              style: TextStyle(
                color: AppColors.secondaryTextColor,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}