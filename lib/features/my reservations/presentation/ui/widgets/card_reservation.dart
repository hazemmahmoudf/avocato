import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_colors.dart';

class ReservationCard extends StatelessWidget {
  final String lawyerName;
  final String specialty;
  final String date;
  final String status; // "pending", "confirmed", "done", "cancelled"
  final String? lawyerImage; // اختياري
  final VoidCallback? onCancel; // موجود بس في Upcoming

  const ReservationCard({
    super.key,
    required this.lawyerName,
    required this.specialty,
    required this.date,
    required this.status,
    this.lawyerImage,
    this.onCancel,
  });

  // دالة تحدد لون ونص الحالة
  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange.shade100;
      case 'confirmed':
        return Colors.blue.shade100;
      case 'done':
        return Colors.green.shade100;
      case 'cancelled':
        return Colors.red.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  String _getStatusText() {
    switch (status.toLowerCase()) {
      case 'pending':
        return 'Pending';
      case 'confirmed':
        return 'Confirmed';
      case 'done':
        return 'Done';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }

  Color _getStatusTextColor() {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange.shade800;
      case 'confirmed':
        return Colors.blue.shade800;
      case 'done':
        return Colors.green.shade800;
      case 'cancelled':
        return Colors.red.shade800;
      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isUpcoming = onCancel != null; // لو فيه زر إلغاء = upcoming

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.primaryColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            offset: const Offset(3, 4),
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          // صورة المحامي
          CircleAvatar(
            radius: 32.r,
            backgroundColor: Colors.grey.shade300,
            backgroundImage:
            lawyerImage != null ? AssetImage(lawyerImage!) : null,
            child: lawyerImage == null
                ? Icon(Icons.person, size: 32.sp, color: Colors.white)
                : null,
          ),

          SizedBox(width: 12.w),

          // التفاصيل
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      lawyerName,
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Icon(Icons.verified, color: Colors.blue, size: 18.sp),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  specialty,
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    Icon(Icons.date_range,
                        size: 18.sp, color: AppColors.primaryColor),
                    SizedBox(width: 6.w),
                    Text(
                      date,
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),

                // حالة الحجز
                Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: _getStatusColor(),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    _getStatusText(),
                    style: TextStyle(
                      color: _getStatusTextColor(),
                      fontWeight: FontWeight.bold,
                      fontSize: 13.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // زر الإلغاء (فقط في Upcoming)
          if (isUpcoming)
            InkWell(
              onTap: () {
                HapticFeedback.selectionClick();
                onCancel?.call();
                // ممكن تفتح dialog تأكيد إلغاء هنا
              },
              child: Container(
                padding:
                EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Colors.red.shade600,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}