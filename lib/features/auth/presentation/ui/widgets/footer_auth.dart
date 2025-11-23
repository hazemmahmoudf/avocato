import 'package:el_avocato/core/utils/extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/routes/app_route.dart';
import '../../../../../generated/l10n.dart';
class FooterAuth extends StatelessWidget {
  const FooterAuth({super.key, required this.hasAccountQuestion, required this.actionButtonText, required this.authRoute});
  final String hasAccountQuestion;
  final String actionButtonText;
  final String authRoute;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: Colors.white,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(hasAccountQuestion),
            SizedBox(width: 5.w),
            GestureDetector(
              onTap: (){
                context.pushNamedAndRemoveUntil(authRoute);
              },
              child: Text(
                actionButtonText,
                style: TextStyle(color: Color(0xff1c207a), fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
