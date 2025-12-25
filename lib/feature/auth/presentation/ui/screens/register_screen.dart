import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/feature/auth/presentation/ui/widgets/auth_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/utils/navigator_extentions.dart';
import '../../cubit/register/register_cubit.dart';
import '../widgets/auth_header.dart';
import '../widgets/register_form.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final ScrollController _scrollController = ScrollController();
@override
  void initState() {
    super.initState();
    _scrollController.addListener((){
      final maxScroll=_scrollController.position.maxScrollExtent;
      final currentScroll =_scrollController.position.pixels;
      final cubit = context.read<RegisterCubit>();
      if (currentScroll >= maxScroll - 70.h) {
        cubit.showBottomLogin(true);
      } else {
        cubit.showBottomLogin(false);
      }
    });
  }
  @override
  void dispose() {
   _scrollController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
        resizeToAvoidBottomInset:true,
      body: AppBackground(
        child: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                          AuthHeader(title: "Create Account", subtitle: "Sign up to get started with Ecoshid"),
                          RegisterForm(),
                            Gap(40.h)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
              child:   BlocBuilder<RegisterCubit, RegisterState>(
                  builder: (context, state) {
                    return AuthFooter(isShow: (state as RegisterInitial).showBottomLogin, subtext: "Already have an account?", text: "Sign in",onTap: (){
                      HapticFeedback.heavyImpact();
                      context.pushReplacementNamed(AppRoutes.login);
                    },);
                  },
                ),
              )
            ],
          ),
        ),
      ),

    );
  }
}
