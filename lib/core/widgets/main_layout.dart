import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import '../../feature/reports/presentation/cubit/reports_cubit.dart';
import '../di/injection.dart';
import 'navigation_bar_widget.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final int currentIndex;

  const MainLayout({
    super.key,
    required this.child,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      
     providers: [
       BlocProvider(create:(context) => sl<ReportsCubit>(), )
     ],
      child: AppBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: false,
          body: Stack(
            children: [
              SingleChildScrollView(
                // physics: const AlwaysScrollableScrollPhysics(),
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: 24.h,
                        right: 16.w,
                        left: 16.w
                    ),
                    child: child,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: NavigationBarWidget(
                  currentIndex: currentIndex,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

