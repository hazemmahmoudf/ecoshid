import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/dependency_injection.dart';
import '../logic/get_badge_cubit/get_badge_cubit.dart';
import '../logic/update_badge_cubit/update_badge_cubit.dart';
import 'widgets/edit_badges_body.dart';

class EditBadgesScreen extends StatelessWidget {
  final String badgeId;

  const EditBadgesScreen({
    super.key,
    required this.badgeId,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<GetBadgeCubit>()..getBadge(badgeId),
        ),
        BlocProvider(
          create: (_) => getIt<UpdateBadgeCubit>(),
        ),
      ],
      child: EditBadgesBody(
        badgeId: badgeId,
      ),
    );
  }
}
