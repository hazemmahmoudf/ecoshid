import 'package:ecoshid/feature/reports/presentation/cubit/reports_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'card_item_date.dart';
import 'package:flutter/material.dart';

class DateSelector extends StatelessWidget {


  const DateSelector({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36.h,
      child: BlocBuilder<ReportsCubit, ReportsState>(
        builder: (context, state) {

          final cubit=context.read<ReportsCubit>();
          int selectedIndex = 0;
          if (state is UpdateDate) {
            selectedIndex = state.selectedIndex;
          }
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(dates.length, (i) {
              return CardItemDate(
                label: dates[i],
                selected: i == selectedIndex,
                onTap: () => cubit.changeIndex(i),
              );
            }),
          );
        },
      ),
    );
  }
}

List<String> dates = ["Weekly", "Monthly", "Yearly"];