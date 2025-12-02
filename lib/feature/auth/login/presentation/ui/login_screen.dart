import 'package:ecoshid/core/routing/app_routes.dart';
import 'package:ecoshid/core/utils/navigator_extentions.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/feature/auth/login/presentation/ui/widgets/login_form.dart';
import 'package:ecoshid/feature/auth/shared/widgets/auth_footer.dart';
import 'package:ecoshid/feature/auth/shared/widgets/auth_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset:false,
      body: AppBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child:
              Column(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        AuthHeader(
                          title: "Welcome to ecoshid",
                          subtitle: "Smarter home. Better energy.",
                        ),
                        LoginForm(),
                      ],
                    ),
                  ),
                   AuthFooter(
                        isShow: true,
                        subtext: "Don’t have an account?",
                        text: "Sign up",
                        onTap: () {
                          HapticFeedback.heavyImpact();
                          context.pushReplacementNamed(AppRoutes.register);
                        },
                      )

                ],
              ),


        ),
      ),
    );
  }
}
