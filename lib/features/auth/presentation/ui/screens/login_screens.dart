import 'package:el_avocato/core/routes/app_route.dart';
import 'package:el_avocato/core/utils/extensions/context_extension.dart';
import 'package:el_avocato/features/auth/presentation/ui/widgets/footer_auth.dart';
import 'package:el_avocato/features/auth/presentation/ui/widgets/header_auth.dart';
import 'package:el_avocato/features/auth/presentation/ui/widgets/login_form.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/assets/images.dart';
import '../../../../../generated/l10n.dart';
import '../widgets/btn_auth.dart';

class LoginScreens extends StatelessWidget {
  const LoginScreens({super.key});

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
                title: S.of(context).login,
                subtitle: S.of(context).loginSubtitle,
              ),
            LoginForm()

            ],
          ),
        ),
      ),
      bottomSheet: FooterAuth(
        hasAccountQuestion: S.of(context).dontHaveAccount,
        actionButtonText: S.of(context).createAccount,
        authRoute: AppRoute.register,
      ),
    );
  }
}
