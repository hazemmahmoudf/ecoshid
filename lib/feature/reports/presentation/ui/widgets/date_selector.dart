import 'package:ecoshid/feature/reports/presentation/cubit/reports_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/reports_state.dart';
import 'card_item_date.dart';

class DateSelector extends StatelessWidget {
  const DateSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportsCubit, ReportsState>(
      builder: (context, state) {
        final cubit = context.read<ReportsCubit>();
        final selectedIndex = state.selectedIndex;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(dates.length, (i) {
              return CardItemDate(label: dates[i], selected: i == selectedIndex, onTap: () => cubit.changeIndex(i));
            }),
          ),
        );
      },
    );
  }
}

const List<String> dates = ["Weekly", "Monthly", "Yearly"];
