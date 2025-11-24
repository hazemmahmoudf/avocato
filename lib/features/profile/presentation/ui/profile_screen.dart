import 'package:el_avocato/core/assets/images.dart';
import 'package:el_avocato/core/theme/app_colors.dart';
import 'package:el_avocato/features/profile/presentation/ui/widgets/card_profile.dart';
import 'package:el_avocato/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: 150.h),
                height: MediaQuery.of(context).size.height - 150.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(30.r),
                    topLeft: Radius.circular(30.r),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 50.h),
                    Text(
                      "Hazem mahmoud",
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Hazem@gmail.com",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    SizedBox(height: 30.h),
                    CardProfile(icon: Icons.edit, title: S.of(context).editProfile),
                    CardProfile(icon: Icons.language, title: S.of(context).language,showToggle: true,),
                    CardProfile(icon: Icons.logout, title: S.of(context).logout),

                  ],
                ),
              ),
              Positioned(
                top: 100.h,
                right: (widthScreen / 2) - 50.w,
                child: CircleAvatar(
                  radius: 50.r,
                  backgroundColor: Colors.black,
                  backgroundImage: AssetImage(Images.profile),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
