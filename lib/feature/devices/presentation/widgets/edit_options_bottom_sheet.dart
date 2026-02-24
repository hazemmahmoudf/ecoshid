import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/utils/enums.dart';
import '../../../../core/widgets/widget_show_error.dart';
import '../../logic/device_cubit/device_cubit.dart';

class EditOptionsBottomSheet extends StatelessWidget {
  const EditOptionsBottomSheet({
    super.key,
    required this.deviceName,
    required this.deviceId,
  });
  final String deviceName;
  final String deviceId;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      decoration: BoxDecoration(
        gradient: const RadialGradient(
          radius: 1.0,
          center: Alignment.topCenter,
          colors: [AppColors.kColor, AppColors.backGroundColor],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Colors.grey[700],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          SizedBox(height: 20.h),
          _buildOption(
            Icons.edit_outlined,
            "Update $deviceName",
            Colors.blue,
            () {
              // context.pushNamed(
              //   AppRoutes.addNewDevice,
              //   arguments: deviceId,
              // );
              context.go(AppRouter.kAddNewDevice, extra: deviceId);
            },
          ),
          Divider(color: Colors.grey[800]),
          _buildOption(
            Icons.delete_outline,
            "Delete $deviceName",
            Colors.redAccent,
            () {
              showDeleteDialog(context, deviceId);
            },
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }

  Widget _buildOption(
    IconData icon,
    String title,
    Color color,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: onTap,
    );
  }
}

void showDeleteDialog(BuildContext pageContext, String deviceId) {
  final deviceCubit = pageContext.read<DeviceCubit>();

  showDialog(
    context: pageContext,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        backgroundColor: AppColors.backGroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Text(
          "Confirm Delete",
          style: Theme.of(dialogContext).textTheme.headlineLarge?.copyWith(
            color: AppColors.background2Color,
          ),
        ),
        content: const Text("Are you sure you want to delete this device?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await deviceCubit.deleteDevice(deviceId);
              if (deviceCubit.state.deleteDeviceState == RequestState.success) {
                if (dialogContext.mounted) Navigator.pop(dialogContext);
                if (pageContext.mounted) Navigator.pop(pageContext);
                ScaffoldMessenger.of(pageContext).showSnackBar(
                  WidgetShowError.show("Device deleted successfully"),
                );
                await deviceCubit.getDevices();
              } else if (deviceCubit.state.deleteDeviceState ==
                  RequestState.failure) {
                ScaffoldMessenger.of(
                  pageContext,
                ).showSnackBar(WidgetShowError.show("Failed to delete device"));
                if (dialogContext.mounted) Navigator.pop(dialogContext);
                if (pageContext.mounted) Navigator.pop(pageContext);
              }
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      );
    },
  );
}
