import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  // دالة بناء عنصر التصنيفات
  Widget buildCategoryItem(String title, int index) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        margin: EdgeInsets.only(left: 10.w),
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.black : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        centerTitle: true,

        // أيقونة على الشمال
        leading: IconButton(
          icon: Icon(Icons.notifications_none_rounded, color: Colors.black, size: 28.sp),
          onPressed: () {
            print("ضغط على الإشعارات");
          },
        ),

        // عنوان في النص
        title: Text(
          "الصفحه الرئيسيه",
          style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: Colors.black),
        ),

        // أيقونة على اليمين
        actions: [
          IconButton(
            icon: Icon(Icons.menu, color: Colors.black, size: 28.sp),
            onPressed: () {
              print("ضغط على القائمة");
            },
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(height: 20.h),

            // العنوان
            Text(
              "ابحث عن مستشارك القانوني",
              style: TextStyle(
                fontSize: 27.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 20.h),

            // خانة البحث
            TextField(
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: "اكتب هنا للبحث عن محام او تخصص.",
                hintStyle: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[600],
                ),
                suffixIcon: Icon(Icons.search, color: Colors.yellow, size: 30),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 13.h),
              ),
            ),

            SizedBox(height: 20.h),

            // ===== Row / ListView للتخصصات =====
            SizedBox(
              height: 45.h,
              child: ListView(
                scrollDirection: Axis.horizontal,
                reverse: true, // <<< يخليها تبدأ من اليمين
                children: [
                  buildCategoryItem("الكل", 0),
                  buildCategoryItem("جنائي", 1),
                  buildCategoryItem("مدني", 2),
                  buildCategoryItem("أسرة", 3),
                  buildCategoryItem("شركات", 4),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
