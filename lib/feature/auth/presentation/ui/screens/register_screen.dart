import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/feature/auth/presentation/ui/widgets/auth_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/utils/navigator_extentions.dart';
import '../../../../../core/widgets/custom_buttom.dart';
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
  GlobalKey<FormState> key = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.position.pixels;
      final cubit = context.read<RegisterCubit>();
      if (currentScroll >= maxScroll - 60.h) {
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
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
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
                            const AuthHeader(
                              title: "Create Account",
                              subtitle: "Sign up to get started with Ecoshid",
                            ),
                            RegisterForm(formKey: key),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Align(
              //   alignment: Alignment.bottomCenter,
              // child:   BlocBuilder<RegisterCubit, RegisterState>(
              //     builder: (context, state) {
              //       return AuthFooter(isShow: (state as RegisterInitial).showBottomLogin, subtext: "Already have an account?", text: "Sign in",onTap: (){
              //         HapticFeedback.heavyImpact();
              //         context.pushReplacementNamed(AppRoutes.login);
              //       },);
              //     },
              //   ),
              // )
            ],
          ),
        ),
        bottomNavigationBar:
            // BlocBuilder<RegisterCubit, RegisterState>(
            //   builder: (context, state) {
            //     // final show = (state as RegisterInitial).showBottomLogin;
            //
            //     return AnimatedSlide(
            //       duration: const Duration(milliseconds: 250),
            //       curve: Curves.easeOut,
            //       offset: true ? Offset.zero
            //           // : const Offset(0, 1),
            //       child: AnimatedOpacity(
            //         duration: const Duration(milliseconds: 200),
            //         opacity: true ? 1 : 0,
            //         child:
            Container(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomButton(
                    onPressed: () {
                      context.read<RegisterCubit>().showBottomLogin(false);
                      if (key.currentState!.validate()) {
                        HapticFeedback.heavyImpact();
                        context.pushNamedAndRemoveUntil(
                          AppRoutes.home,
                          (_) => false,
                        );
                      }
                    },
                    child: Text(
                      "Signup",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                  const Gap(20),

                  AuthFooter(
                    isShow: true,
                    subtext: "Already have an account?",
                    text: "Sign in",
                    onTap: () {
                      HapticFeedback.heavyImpact();
                      context.pushReplacementNamed(AppRoutes.login);
                    },
                  ),
                ],
              ),
            ),

        //         ),
        //       );
        //     },
        //   ),
      ),
    );
  }
}
