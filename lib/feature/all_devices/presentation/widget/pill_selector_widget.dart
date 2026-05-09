import 'package:ecoshid/feature/all_devices/presentation/widget/pill_select_table.dart';
import 'package:flutter/material.dart';

class PillSelectorWidget extends StatelessWidget {
  const PillSelectorWidget({
    super.key,
    required this.showLocation,
    required this.onSelect,
  });

  final bool showLocation;
  final ValueChanged<bool> onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: PillSelectable(
            label: 'Location',
            selected: showLocation,
            onTap: () => onSelect(true),
            left: true,
          ),
        ),
        Expanded(
          child: PillSelectable(
            label: 'Category',
            selected: !showLocation,
            onTap: () => onSelect(false),
            left: false,
          ),
        ),
      ],
    );
  }
}
