import 'package:ecoshid/core/utils/validators.dart';
import 'package:ecoshid/feature/admin/data/models/location_data.dart';
import 'package:ecoshid/feature/admin/logic/locations_cubit/locations_cubit.dart';
import 'package:ecoshid/feature/add_update_device/logic/device_form/device_form_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'custom_drop_down_field.dart';

class LocationDropDownField extends StatelessWidget {
  const LocationDropDownField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationsCubit, LocationsState>(
      builder: (context, locState) {
        final List<LocationData> apiLocations = locState.maybeWhen(
          success: (locations) => locations,
          orElse: () => <LocationData>[],
        );

        final selectedLocation = context.select<DeviceFormCubit, LocationData?>(
          (cubit) => cubit.state.selectedLocation,
        );

        // نضمن إن القيمة المختارة موجودة في اللستة حتى لو الـ API لسه بيحمل
        List<LocationData> items = List.from(apiLocations);
        if (selectedLocation != null && !items.any((loc) => loc.id == selectedLocation.id)) {
          items.add(selectedLocation);
        }

        return CustomDropdownField<LocationData>(
          label: "Location",
          items: items,
          hint: "Select location",
          itemLabel: (location) => location.name,
          value: selectedLocation != null 
              ? items.firstWhere((loc) => loc.id == selectedLocation.id, orElse: () => selectedLocation)
              : null,
          validator: (value) => Validators.validateSelector(
            value?.name,
            "location",
          ),
          onChanged: (location) {
            if (location == null) return;
            context.read<DeviceFormCubit>().selectLocation(location);
          },
        );
      },
    );
  }
}
