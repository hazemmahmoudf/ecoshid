import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../logic/device_cubit/device_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/device_cubit/device_state.dart';
import 'pill_select_table.dart';

class PillSelectorWidget extends StatelessWidget {
  const PillSelectorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DeviceCubit>();

    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PillSelectable(
                label: 'Location',
                selected: state.showLocation,
                onTap: () => cubit.changeFilterType(true),
              ),
              SizedBox(width: 16.w),
              PillSelectable(
                label: 'Category',
                selected: !state.showLocation,
                onTap: () => cubit.changeFilterType(false),
              ),
            ],
          ),
        );
      },
    );
  }
}









// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../logic/device_cubit/device_cubit.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../logic/device_cubit/device_state.dart';
// import 'pill_select_table.dart';
//
// class PillSelectorWidget extends StatelessWidget {
//   const PillSelectorWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final cubit = context.read<DeviceCubit>();
//
//     return BlocBuilder<DeviceCubit, DeviceState>(
//       builder: (context, state) {
//         final showLocation = state.maybeWhen(
//           getDevicesSuccess: (_, _, show) => show,
//           getCategoriesSuccess: (_, _, show, _, _) => show,
//           orElse: () => true,
//         );
//
//         return SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               PillSelectable(
//                 label: 'Location',
//                 selected: showLocation,
//                 onTap: () => cubit.changeFilterType(true),
//               ),
//               SizedBox(width: 16.w),
//               PillSelectable(
//                 label: 'Category',
//                 selected: !showLocation,
//                 onTap: () => cubit.changeFilterType(false),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }