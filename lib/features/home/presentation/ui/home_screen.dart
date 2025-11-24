import 'package:el_avocato/features/home/presentation/ui/widgets/categories_home.dart';
import 'package:el_avocato/features/home/presentation/ui/widgets/header_home.dart';
import 'package:el_avocato/features/home/presentation/ui/widgets/lowers_cards.dart';
import 'package:el_avocato/features/home/presentation/ui/widgets/search_bar_home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});




  @override
  Widget build(BuildContext context) {

    return Scaffold(
      resizeToAvoidBottomInset: true,
      extendBody: true,
      body: Padding(
        padding: EdgeInsets.only(top: 20.h),
        child: Column(
          children: [
            // ==================== Header ====================
           HeaderHome(),
            // ==================== Search Bar ====================
           SearchBarHome(),

            // ==================== Categories ====================
          CategoriesHome(),
            // ==================== Lawyers List ====================
            LowersCards()
          ],
        ),
      ),
    );
  }
}
