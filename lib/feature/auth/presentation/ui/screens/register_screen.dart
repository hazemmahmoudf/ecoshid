import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/core/widgets/custom_snackbar.dart';
import 'package:ecoshid/feature/auth/presentation/ui/widgets/auth_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../logic/register_cubit/register_cubit.dart';
import '../../../logic/register_cubit/register_state.dart';
import '../../cubit/register_form/register_form_cubit.dart';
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
  bool _showTermsError = false;
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.position.pixels;
      final cubit = context.read<RegisterFormCubit>();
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
        extendBody: false,
        resizeToAvoidBottomInset: false,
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
                            RegisterForm(
                              formKey: key,
                              showTermsError: _showTermsError,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BlocConsumer<RegisterCubit, RegisterState>(
          listener: (context, state) {
            state.whenOrNull(
              success: (_) {
                HapticFeedback.heavyImpact();
                CustomSnackBar.showSuccess(context, "Account created successfully 🎉");
                context.go(
                  Routes.mainLayout,
                  extra: {
                    'initialIndex': 0,
                    'fromLogin': true,
                  },
                );
              },
              error: (message) {},
            );
          },
          builder: (context, state) {
            final cubit = context.read<RegisterCubit>();
            final isLoading = state is Loading;
            final apiErrorMessage = state is Error ? state.message : null;

            return Container(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomButton(
                    isLoading: isLoading,
                    onPressed: () async {
                      cubit.resetState();
                      context.read<RegisterFormCubit>().showBottomLogin(false);
                      if (!cubit.isTermsAccepted) {
                        setState(() {
                          _showTermsError = true;
                        });
                      } else {
                        setState(() {
                          _showTermsError = false;
                        });
                      }

                      if (!key.currentState!.validate()) return;

                      if (!cubit.isTermsAccepted) {
                        return;
                      }
                      cubit.printScreenData();
                      await cubit.register();
                    },
                    child: Text(
                      "Signup",
                      style: Theme.of(context).textTheme.labelLarge
                    ),
                  ),
                  if (apiErrorMessage != null) ...[
                     SizedBox(height: 8.h),
                    Text(
                      apiErrorMessage,
                      style: const TextStyle(color:AppColors.errorColor),
                    ),
                  ],

                  const Gap(20),

                  AuthFooter(
                    isShow: true,
                    subtext: "Already have an account?",
                    text: "Sign in",
                    onTap: () {
                      HapticFeedback.heavyImpact();
                      context.go(Routes.login);
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
