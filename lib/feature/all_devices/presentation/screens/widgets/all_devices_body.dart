import 'package:ecoshid/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
  
 import '../../../../../core/routing/app_router.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../home/presentation/screens/widgets/device_card_list_view.dart';
import 'card_item_list_view.dart';
import 'pill_selector_widget.dart';

class AllDevicesBody extends StatefulWidget {
  const AllDevicesBody({super.key});

  @override
  State<AllDevicesBody> createState() => _AllDevicesBodyState();
}

class _AllDevicesBodyState extends State<AllDevicesBody> {
  bool showLocation = true;
  int selectedCardIndex = 0;

  final List<String> locationItems = [
    'All Devices',
    'Living room',
    'Kitchen',
    'Bedroom',
  ];

  final List<String> categoryItems = ['All', 'Lights', 'Fridge', 'Smart TV'];

  @override
  Widget build(BuildContext context) {
    List<String> items = showLocation ? locationItems : categoryItems;

    return SingleChildScrollView(
      child: Column(
        children: [
          const CustomAppBar(label: 'Devices', showBackIcon: false),
          SizedBox(height: 40.h),
          PillSelectorWidget(
            showLocation: showLocation,
            onSelect: (isLocation) {
              setState(() {
                showLocation = isLocation;
                selectedCardIndex = 0;
              });
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30.0),
            child: CardItemListView(
              items: items,
              selectedIndex: selectedCardIndex,
              onItemTap: (index) {
                setState(() {
                  selectedCardIndex = index;
                });
              },
            ),
          ),
           const DeviceCardListView(),
                SizedBox(height: 24.h),
                CustomButton(
                  onPressed: () {
                     context.push(
                       AppRouter.kAddNewDevice,
                    );
                  },
                  child: Text(
                    'Add New Device',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
          SizedBox(height: 100.h),
        ],
      ),
    );
  }
}
