import 'package:el_avocato/features/auth/presentation/ui/widgets/btn_Auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../generated/l10n.dart';
import '../../../../../core/assets/images.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Scaffold(
      body: 
          Padding(
            padding: EdgeInsets.symmetric(horizontal:
                15.w, vertical: 30.h),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).registerTitle, // "Create Account"
                    style: TextStyle(fontSize: 26.sp),
                  ),
                  Text(
                    S.of(context).registerSubtitle, // "Sign up to get start"
                    style: TextStyle(color: Color(0xff3c4641), fontSize: 13.sp),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    S.of(context).name, // "Name"
                    style: TextStyle(fontSize: 14.sp),
                  ),
                  SizedBox(height: 5.h),
                  TextFormField(
                    onTapOutside: (_) => FocusScope.of(context).unfocus(),
                    decoration: InputDecoration(
                      prefixIcon: Icon(CupertinoIcons.person, color: Colors.grey),
                      hintText: S.of(context).enterName, // "Enter First and Last name"
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff3c4641)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    S.of(context).emailAddress, // "Email Address"
                    style: TextStyle(fontSize: 14.sp),
                  ),
                  SizedBox(height: 5.h),
                  TextFormField(
                    onTapOutside: (_) => FocusScope.of(context).unfocus(),
                    decoration: InputDecoration(
                      prefixIcon: Icon(CupertinoIcons.mail, color: Colors.grey),
                      hintText: S.of(context).enterEmail, // "Enter Email"
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff3c4641)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    S.of(context).password, // "Password"
                    style: TextStyle(fontSize: 14.sp),
                  ),
                  SizedBox(height: 5.h),
                  TextFormField(
                    onTapOutside: (_) => FocusScope.of(context).unfocus(),
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: Icon(CupertinoIcons.padlock_solid, color: Colors.grey),
                      suffixIcon: Icon(CupertinoIcons.eye, color: Colors.grey),
                      hintText: S.of(context).enterPassword, // "Enter password"
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff3c4641)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade100),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                  BtnAuth(title: S.of(context).createAccount), // "Create Account"
                  SizedBox(height: 20.h),
                  Center(
                    child: Text(
                      S.of(context).or, // "OR"
                      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Center(
                    child: Text(
                      S.of(context).signUpWith, // "Sign up with"
                      style: TextStyle(color: Color(0xff3c4641), fontSize: 14.sp),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            children: [
                              Image.asset(Images.googleIcon, width: 30),
                              SizedBox(width: 3.w),
                              Text(S.of(context).google, style: TextStyle(fontSize: 14.sp)), // "Google"
                            ],
                          ),
                        ),
                        SizedBox(width: 20.w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.facebook, color: Colors.blue, size: 26.sp),
                              SizedBox(width: 3.w),
                              Text(S.of(context).facebook, style: TextStyle(fontSize: 14.sp)), // "Facebook"
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(S.of(context).alreadyHaveAccount), // "Already have an account?"
                        SizedBox(width: 5.w),
                        Text(
                          S.of(context).login, // "Login"
                          style: TextStyle(color: Color(0xff1c207a), fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        
    );
  }
}
