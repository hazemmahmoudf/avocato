import 'package:el_avocato/core/bloc/shared_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';

class CardProfile extends StatelessWidget {
  const CardProfile({
    super.key,
    required this.icon,
    required this.title,
    this.showToggle,
  });
  final IconData icon;
  final String title;
  final bool? showToggle;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(18.r),
          onTap: () {
            HapticFeedback.lightImpact();
          },
          child: Card(
            elevation: 3,
            shadowColor: Colors.grey,
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            color: AppColors.cardColor,
            child: ListTile(
              leading: Icon(icon),
              title: Text(title, style: TextStyle(fontSize: 16.sp)),
              trailing: showToggle != null
                  ? BlocBuilder<SharedBloc, SharedState>(
                      builder: (context, state) {
                        final isArabic =
                            (state as SharedInitial).locale.languageCode ==
                            "ar";
                        final currentIndex = isArabic ? 1 : 0;
                        return ToggleSwitch(
                          minHeight: 30.h,
                          minWidth: 50.w,
                          activeBgColor: [AppColors.primaryColor],
                          inactiveBgColor: Colors.grey.shade300,
                          initialLabelIndex: currentIndex,
                          totalSwitches: 2,
                          labels: [S.of(context).english, S.of(context).arabic],
                          onToggle: (index) {
                            HapticFeedback.lightImpact();
                            if (index == 0) {
                              context.read<SharedBloc>().add(
                                ChangeLanguage("en"),
                              );
                            } else {
                              context.read<SharedBloc>().add(
                                ChangeLanguage("ar"),
                              );
                            }
                          },
                        );
                      },
                    )
                  : null,
            ),
          ),
        ),
        SizedBox(height: 30.h),
      ],
    );
  }
}
