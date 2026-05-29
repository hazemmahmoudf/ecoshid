  
  
import 'package:ecoshid/core/routing/routes.dart';
import 'package:ecoshid/core/widgets/app_background.dart';
import 'package:ecoshid/feature/auth/presentation/ui/widgets/auth_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../widgets/auth_header.dart';
import '../widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.transparent,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Column(
                    children: [
                      AuthHeader(
                        title: "Welcome to ecoshid",
                        subtitle: "Smarter home. Better energy.",
                      ),
                      LoginForm(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar:  AuthFooter(
          isShow: true,
          subtext: "Don’t have an account?",
          text: "Sign up",
          onTap: () {
            HapticFeedback.heavyImpact();
            context.go(Routes.register);
            
          },
        ),
      ),
    );
  }
}

