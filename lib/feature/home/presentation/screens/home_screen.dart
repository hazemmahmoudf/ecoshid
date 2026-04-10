import 'package:ecoshid/feature/home/presentation/screens/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../profile/logic/profile_cubit/profile_cubit.dart';
import '../../logic/home/home_cubit.dart';

class HomeScreen extends StatefulWidget {
  final bool isNewUser;
  final bool fromLogin;

  const HomeScreen({
    super.key,
    this.isNewUser = false,
    this.fromLogin = false,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final profileCubit = context.read<ProfileCubit>();
    profileCubit.loadProfileFromCache();
    profileCubit.fetchAndCacheProfile();

    final homeCubit = context.read<HomeCubit>();
    homeCubit.getDashboard();
  }

  @override
  Widget build(BuildContext context) {
    return HomeBody(
      isNewUser: widget.isNewUser,
    );
  }
}