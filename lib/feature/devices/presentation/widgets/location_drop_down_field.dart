import 'package:ecoshid/core/utils/validators.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../admin/data/models/location_data.dart';
import '../../logic/location/location_cubit.dart';
import '../../logic/location/location_state.dart';
import 'custom_drop_down_field.dart';
import 'package:flutter/material.dart';

class LocationDropDownField extends StatelessWidget {
  const LocationDropDownField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationCubit, LocationState>(
      builder: (context, state) {
        return CustomDropdownField<LocationData>(
          label: "Location",
          items: state.locations.toList(),
          hint: "Select location",
          itemLabel: (location) => location.name,
          value: state.selectedLocation,
          validator: (value) => Validators.validateSelector(
            value?.name,
            "location",
          ),
          onChanged: (location) {
            if (location == null) return;
            context.read<LocationCubit>().selectLocation(location);
          },
        );
      },
    );
  }
}
