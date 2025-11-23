import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderAuth extends StatelessWidget {
  const HeaderAuth({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 26.sp)),
        Text(
          subtitle,
          style: TextStyle(color: Color(0xff3c4641), fontSize: 13.sp),
        ),
        SizedBox(height: 40.h),
      ],
    );
  }
}
