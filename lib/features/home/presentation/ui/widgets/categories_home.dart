import 'package:el_avocato/features/home/presentation/bloc/category/bloc/category_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';

class CategoriesHome extends StatelessWidget {
  const CategoriesHome({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      S.of(context).categoriesAll,
      S.of(context).categoriesFamily,
      S.of(context).categoriesCriminal,
      S.of(context).categoriesCorporate,
      S.of(context).categoriesCivil,
      S.of(context).categoriesCompensation,
      S.of(context).categoriesLabor,
    ];
    return BlocBuilder<CategoryBloc, CategoryState>(
      builder: (context, state) {
        int currentIndex=0;
        if(state is UpdateCategory){
           currentIndex=state.index;
        }
        return Column(
          children: [
            SizedBox(
              height: 35.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => SizedBox(width: 10.w),
                itemBuilder: (context, index) {
                  final bool isSelected = index == currentIndex;
                  return GestureDetector(
                    onTap: () {
                      context.read<CategoryBloc>().add(ChangeCategory(index));
                      HapticFeedback.lightImpact();
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryColor
                            : Colors.white,
                        borderRadius: BorderRadius.circular(25.r),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryColor
                              : Colors.grey.shade300,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: AppColors.primaryColor.withValues(
                                    alpha: 0.3,
                                  ),
                                  blurRadius: 8,
                                ),
                              ]
                            : null,
                      ),
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 15.h),
          ],
        );
      },
    );
  }
}
