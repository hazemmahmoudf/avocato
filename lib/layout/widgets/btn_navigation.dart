import 'package:el_avocato/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../generated/l10n.dart';

class BtnNavigation extends StatelessWidget {
  final int isActive;
  final Function(int)? onTap;

  const BtnNavigation({
    super.key,
    required this.isActive,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
      margin: EdgeInsets.only(right: 10.w, left: 10.w,bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          /// ---------- HOME ----------
          GestureDetector(
            onTap: () { onTap?.call(0);
            HapticFeedback.lightImpact();},
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: isActive == 0 ? AppColors.primaryColor: Colors.white,
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(color: isActive == 0 ? AppColors.primaryColor : Colors.grey.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.home,
                    color: isActive == 0 ? Colors.white : Colors.black,
                    size: 20.sp,
                  ),
                  SizedBox(width: 3.h),
                  Text(
                    S.of(context).home,
                    style: TextStyle(
                      color: isActive == 0 ? Colors.white : Colors.black,
                      fontSize: 14.sp,
                      fontWeight: isActive == 0 ? FontWeight.bold : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// ---------- RESERVATIONS ----------
          GestureDetector(
            onTap: () { onTap?.call(1);
            HapticFeedback.lightImpact();},
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: isActive == 1 ? AppColors.primaryColor: Colors.white,
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(color: isActive == 1 ?  AppColors.primaryColor : Colors.grey.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.event_note,
                    color: isActive == 1 ? Colors.white : Colors.black,
                    size: 20.sp,
                  ),
                  SizedBox(width: 3.h),
                  Text(
                    S.of(context).myReservations,
                    style: TextStyle(
                      color: isActive == 1 ? Colors.white : Colors.black,
                      fontSize: 14.sp,
                      fontWeight: isActive == 1 ? FontWeight.bold : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// ---------- PROFILE ----------
          GestureDetector(
            onTap:  () { onTap?.call(2);
            HapticFeedback.lightImpact();},
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: isActive == 2 ? AppColors.primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(color: isActive == 2 ? AppColors.primaryColor : Colors.grey.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person,
                    color: isActive == 2 ? Colors.white : Colors.black,
                    size: 20.sp,
                  ),
                  SizedBox(width: 3.h),
                  Text(
                    S.of(context).profile,
                    style: TextStyle(
                      color: isActive == 2 ? Colors.white : Colors.black,
                      fontSize: 14.sp,
                      fontWeight: isActive == 2 ? FontWeight.bold : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
