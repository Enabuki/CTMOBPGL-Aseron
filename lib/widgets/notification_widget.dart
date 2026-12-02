import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';
import '../constant.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: fbTextColorWhite,
      padding: EdgeInsets.all(15.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.person, size: 25.sp, color: fbDarkPrimary),

          SizedBox(width: 10.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 16.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),

                CustomText(
                  text: 'Post: $post',
                  fontSize: 12.sp,
                  color: Colors.black,
                ),

                CustomText(
                  text: description,
                  fontSize: 11.sp,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),

          Icon(Icons.more_horiz, color: fbDarkPrimary, size: 20.sp),
        ],
      ),
    );
  }
}
