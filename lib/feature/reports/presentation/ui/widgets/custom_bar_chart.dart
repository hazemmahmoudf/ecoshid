import 'package:ecoshid/feature/reports/presentation/cubit/reports_cubit.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';

class CustomBarChart extends StatelessWidget {
  const CustomBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    List values= [150000, 200000, 180000, 250000, 300000, 220000, 270000, 320000, 290000, 310000, 330000, 350000];
    return BlocBuilder<ReportsCubit, ReportsState>(
  builder: (context, state) {
    int select = 0;
    if (state is UpdateDate) {
      select = state.selectedIndex;
    }    if(select==0){
       return AspectRatio(
        aspectRatio: 1.5,
        child: BarChart(
          BarChartData(
            maxY: 700000,
            minY: 0,
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              drawHorizontalLine: true,
              horizontalInterval: 100000,
              getDrawingHorizontalLine: (value) {
                return FlLine(
                  color: Colors.grey,
                  strokeWidth: 0.7,
                );
              },
            ),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    const weeks = ['Week 1', 'Week 2', 'Week 3', 'Week 4'];
                    return Text(
                      weeks[value.toInt()],
                      style:Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.background2Color,
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp
                      ),
                    );
                  },
                  reservedSize: 30,
                ),
              ),

              topTitles: AxisTitles(
                  sideTitles: SideTitles(
                      showTitles: false
                  )
              ),
              rightTitles: AxisTitles(
                  sideTitles: SideTitles(
                      showTitles: false
                  )
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 100000,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      '${(value / 1000).toInt()}K',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    );
                  },
                  reservedSize: 40,
                ),
              ),
            ),
            borderData: FlBorderData(
              show: false,
            ),
            barGroups: [
              BarChartGroupData(
                x: 0,
                barRods: [BarChartRodData(toY: 200000, color: AppColors.primaryColor, width: 25)],
              ),
              BarChartGroupData(
                x: 1,
                barRods: [BarChartRodData(toY: 500000, color: AppColors.primaryColor, width: 25)],
              ),
              BarChartGroupData(
                x: 2,
                barRods: [BarChartRodData(toY: 300000, color: AppColors.primaryColor, width: 25)],
              ),
              BarChartGroupData(
                x: 3,
                barRods: [BarChartRodData(toY: 600000,color:  AppColors.primaryColor, width: 25)],
              ),
            ],
          ),
        ),);
    }
    else if(select==1){
      return RotatedBox(
        quarterTurns: 1,
        child: AspectRatio(
          aspectRatio: 1.4, // عشان 12 عمود يكونوا واضحين
          child: BarChart(
            BarChartData(
              maxY: 400000,
              minY: 0,
              gridData: FlGridData(
                show: true,
                drawHorizontalLine: false,

                getDrawingVerticalLine: (d){
                  return FlLine(
                    color: Colors.grey,
                    strokeWidth: 0.7,
                  );
                }
              ),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      int index = value.toInt();
                      if (index >= 0 && index < months.length) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Transform.rotate(
                            angle: -90 * 3.1415927 / 180,
                            child: Text(
                              months[index],
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.background2Color,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                    reservedSize: 30,
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 100000,
                    reservedSize: 35,
                    getTitlesWidget: (value, meta) {
                      return Transform.rotate(
                        angle: -90 * 3.1415927 / 180,
                        child: Text(
                          '${(value / 1000).toInt()}K',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.background2Color,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              barGroups: List.generate(values.length, (index) {
                return BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(
                      toY: values[index].toDouble(),
                      color: AppColors.primaryColor, // لون الأعمدة أخضر
                      width: 10, // سمك أكبر شوية عشان يبان capsule
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                        bottom: Radius.circular(20),
                      ), // مدور من فوق وتحت زي الكبسولة
                    ),
                  ],
                );
              }),
            ),
          ),
        ),
      );
    }
    if(select==2){
      return AspectRatio(
        aspectRatio: 1.5,
        child: BarChart(
          BarChartData(
            maxY: 700000,
            minY: 0,
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              drawHorizontalLine: true,
              horizontalInterval: 300000,
              getDrawingHorizontalLine: (value) {
                return FlLine(
                  color: Colors.grey,
                  strokeWidth: 0.7,
                );
              },
            ),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    const weeks = ['2023','2024','2025', '2026'];
                    return Text(
                      weeks[value.toInt()],
                      style:Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.background2Color,
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp
                      ),
                    );
                  },
                  reservedSize: 30,
                ),
              ),

              topTitles: AxisTitles(
                  sideTitles: SideTitles(
                      showTitles: false
                  )
              ),
              rightTitles: AxisTitles(
                  sideTitles: SideTitles(
                      showTitles: false
                  )
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 100000,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      '${(value / 1000).toInt()}K',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    );
                  },
                  reservedSize: 40,
                ),
              ),
            ),
            borderData: FlBorderData(
              show: false,
            ),
            barGroups: [
              BarChartGroupData(
                x: 0,
                barRods: [BarChartRodData(toY: 200000, color: AppColors.primaryColor, width: 25)],
              ),
              BarChartGroupData(
                x: 1,
                barRods: [BarChartRodData(toY: 500000, color: AppColors.primaryColor, width: 25)],
              ),
              BarChartGroupData(
                x: 2,
                barRods: [BarChartRodData(toY: 300000, color: AppColors.primaryColor, width: 25)],
              ),
              BarChartGroupData(
                x: 3,
                barRods: [BarChartRodData(toY: 600000,color:  AppColors.primaryColor, width: 25)],
              ),
            ],
          ),
        ),);
    }
    else{
      return SizedBox.shrink();
    }
  },
);
  }
}
