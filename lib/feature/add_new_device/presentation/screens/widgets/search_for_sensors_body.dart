import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:ecoshid/core/widgets/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/navigator_extentions.dart';

class SearchForSensorsBody extends StatelessWidget {
  const SearchForSensorsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 24,right: 16,left: 16),
            child: Column(
              children: [
                const CustomAppBar(label: 'Searching for Sensors'),
                SizedBox(height: 110.h),
                Icon(Icons.circle, size: 160.w, color: Colors.white),
                SizedBox(height: 30.h),
                Text('Make sure bluetooth and wi-fi are enabled',style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),),
                SizedBox(height: 69.h,),
                CustomButton(onPressed: (){
                context.pop();
                }, child: Text('cancel',style: Theme.of(context).textTheme.labelLarge,)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
