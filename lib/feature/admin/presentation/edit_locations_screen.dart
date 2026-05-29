import 'package:ecoshid/feature/admin/data/models/location_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/dependency_injection.dart';
import '../logic/get_location_cubit/get_location_cubit.dart';
import '../logic/update_location_cubit/update_location_cubit.dart';
import 'widgets/edit_locations_body.dart';

class EditLocationsScreen extends StatelessWidget {
  final String locationId;
  final LocationData location;

  const EditLocationsScreen({
    super.key,
    required this.locationId,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<GetLocationCubit>(),
        ),
        BlocProvider(
          create: (_) => getIt<UpdateLocationCubit>(),
        ),
      ],
      child: EditLocationsBody(
        locationId: locationId,
        location: location,
      ),
    );
  }
}

