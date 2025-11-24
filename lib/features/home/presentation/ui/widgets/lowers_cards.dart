import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/assets/images.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';

class LowersCards extends StatelessWidget {
  const LowersCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.only(right: 15.w, left: 15.w, bottom: 50.h),
        itemCount: 12,
        separatorBuilder: (_, __) => SizedBox(height: 5.h),
        itemBuilder: (context, index) {
          return Card(
            color: AppColors.cardColor,
            elevation: 10,
            shadowColor: Colors.grey.shade50,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.r)),
            child: InkWell(
              borderRadius: BorderRadius.circular(18.r),
              onTap: () {
                HapticFeedback.lightImpact();
              },
              child: Padding(
                padding: EdgeInsets.all(14.w),
                child: Row(
                  children: [
                    // Lawyer Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14.r),
                      child: Image.asset(
                        Images.lower,
                        width: 90.w,
                        height: 110.h,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: Colors.grey.shade200,
                          child: Icon(Icons.person, size: 50.sp, color: Colors.grey),
                        ),
                      ),
                    ),
                    SizedBox(width: 14.w),
                    // Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "LW. Mohamed El Deeb",
                                style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 6.w),
                              Icon(Icons.verified, color: Colors.blue, size: 20.sp),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            S.of(context).civilCriminalCommercial,
                            style: TextStyle(
                              fontSize: 13.sp,
                              color:  AppColors.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            S.of(context).lawyerDescription,
                            style: TextStyle(fontSize: 13.sp, color: Colors.black54, height: 1.4),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
                                child: Text(
                                  S.of(context).viewProfile,
                                  style: TextStyle(color:AppColors.primaryColor, fontWeight: FontWeight.w600,fontSize: 12),
                                ),
                              ),
                              Row(
                                children: [
                                  ...List.generate(5, (i) => Icon(Icons.star, color: Colors.amber, size: 16.sp)),
                                  SizedBox(width: 4.w),
                                  Text("4.9", style: TextStyle(fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
