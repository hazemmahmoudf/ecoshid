import 'package:ecoshid/feature/home/presentation/screens/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/app_snackbar.dart';
import '../../../profile/logic/profile_cubit/profile_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _snackBarShown = false;

  @override
  void initState() {
    super.initState();
    final profileCubit = context.read<ProfileCubit>();
    profileCubit.loadProfileFromCache();
    profileCubit.fetchAndCacheProfile();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final extra = GoRouterState.of(context).extra;

    if (!_snackBarShown &&
        extra is Map<String, dynamic> &&
        extra['message'] is String) {
      _snackBarShown = true;
      AppSnackBar.show(context, message: extra['message']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const HomeBody();
  }
}
