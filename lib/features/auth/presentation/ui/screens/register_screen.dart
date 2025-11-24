import 'package:el_avocato/core/routes/app_route.dart';
import 'package:el_avocato/features/auth/presentation/ui/widgets/footer_auth.dart';
import 'package:el_avocato/features/auth/presentation/ui/widgets/header_auth.dart';
import 'package:el_avocato/features/auth/presentation/ui/widgets/register_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../generated/l10n.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 50.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderAuth(
                title: S.of(context).registerTitle,
                subtitle: S.of(context).registerSubtitle,
              ),
              RegisterForm(),
            ],
          ),
        ),
      ),

      bottomSheet: FooterAuth(
        hasAccountQuestion: S.of(context).alreadyHaveAccount,
        actionButtonText: S.of(context).login,
        authRoute: AppRoute.login,
      ),
    );
  }
}
