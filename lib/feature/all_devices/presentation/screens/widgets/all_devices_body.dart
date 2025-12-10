import 'package:ecoshid/feature/all_devices/presentation/screens/widgets/all_devices_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

    return Column(
      children: [
        AllDevicesAppBar(),
        SizedBox(height: 60.h),
        PillSelectorWidget(
          showLocation: showLocation,
          onSelect: (isLocation) {
            setState(() {
              showLocation = isLocation;
              selectedCardIndex = 0;
            });
          },
        ),
        SizedBox(height: 20.h),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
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
      ],
    );
  }
}
