import 'package:el_avocato/core/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BtnAuth extends StatelessWidget {
  const BtnAuth({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 35.h,
      decoration: BoxDecoration(
        color:  AppColors.primaryColor,
        borderRadius: BorderRadius.circular(8.r)
      ),
      child: Center(
        child: Text(title,style: TextStyle(
          color: CupertinoColors.white,
          fontSize: 20.sp
        ),),
      ),
    );
  }
}
