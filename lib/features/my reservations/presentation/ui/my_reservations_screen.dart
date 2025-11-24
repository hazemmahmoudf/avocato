import 'package:el_avocato/core/theme/app_colors.dart';
import 'package:el_avocato/features/my%20reservations/presentation/ui/widgets/card_reservation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/assets/images.dart';

class MyReservationsScreen extends StatelessWidget {
  const MyReservationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return
            SafeArea(
              child: DefaultTabController(
                length: 2,
                child: Scaffold(
                  body: Column(
                    children: [
                      TabBar(
                        tabs: [
                          Tab(text: "Upcoming Reservations"),
                          Tab(text: "Previous Reservations"),
                        ],
                        labelColor: AppColors.primaryColor,
                        unselectedLabelColor: Colors.grey,
                        indicatorColor: AppColors.primaryColor,
                        indicatorWeight: 3,
                        labelStyle: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500
                        ),
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            Padding(
                              padding:  EdgeInsets.symmetric(horizontal: 15.w),
                              child: Column(
                                children: [
                                  SizedBox(height: 20.h,),
                              ReservationCard(
                                lawyerName: "Mohamed El Deap",
                                specialty: "Civil • Criminal • Commercial",
                                date: "11-2-2025",
                                status: "confirmed", // أو "pending"
                                lawyerImage: Images.lower,
                                onCancel: () {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: Text("إلغاء الحجز"),
                                      content: Text("هل أنت متأكد من إلغاء هذا الحجز؟"),
                                      actions: [
                                        TextButton(onPressed: () => Navigator.pop(ctx), child: Text("لا")),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(ctx);
                                            // هنا نفذ الإلغاء فعليًا
                                          },
                                          child: Text("نعم، إلغاء", style: TextStyle(color: Colors.red)),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),ReservationCard(
                                lawyerName: "Mohamed El Deap",
                                specialty: "Civil • Criminal • Commercial",
                                date: "11-2-2025",
                                status: "confirmed", // أو "pending"
                                lawyerImage: Images.lower,
                                onCancel: () {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: Text("إلغاء الحجز"),
                                      content: Text("هل أنت متأكد من إلغاء هذا الحجز؟"),
                                      actions: [
                                        TextButton(onPressed: () => Navigator.pop(ctx), child: Text("لا")),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(ctx);
                                            // هنا نفذ الإلغاء فعليًا
                                          },
                                          child: Text("نعم، إلغاء", style: TextStyle(color: Colors.red)),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                                ],
                              ),
                            ),
                            // محتوى الحجوزات السابقة
                            Padding(
                              padding:  EdgeInsets.symmetric(horizontal: 15.w),
                              child: Column(
                                children: [
                                  SizedBox(height: 20.h,),
                                  ReservationCard(
                                    lawyerName: "Ahmed Hassan",
                                    specialty: "Family Law • Real Estate",
                                    date: "5-1-2025",
                                    status: "done", // أو "cancelled"
                                    lawyerImage: Images.lower,
                                    // مفيش onCancel → مش هيظهر زر
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ;
  }
}
