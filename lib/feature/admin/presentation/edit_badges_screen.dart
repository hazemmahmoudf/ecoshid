import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/dependency_injection.dart';
import '../data/models/badge_data.dart';
import '../logic/get_badge_cubit/get_badge_cubit.dart';
import '../logic/update_badge_cubit/update_badge_cubit.dart';
import 'widgets/edit_badges_body.dart';

class EditBadgesScreen extends StatelessWidget {
  final String badgeId;
  final BadgeData badge;

  const EditBadgesScreen({
    super.key,
    required this.badgeId,
    required this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<GetBadgeCubit>(),
        ),
        BlocProvider(
          create: (_) => getIt<UpdateBadgeCubit>(),
        ),
      ],
      child: EditBadgesBody(
        badgeId: badgeId,
        badge: badge,
      ),
    );
  }
}
