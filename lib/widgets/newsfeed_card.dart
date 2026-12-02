import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant.dart';
import 'custom_text.dart';

class NewsfeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String avatarImage;
  final String? postImage;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.avatarImage,
    this.numOfLikes,
    this.hasImage,
    this.postImage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.all(10.w),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Information
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundImage: AssetImage(avatarImage),
                ),

                SizedBox(width: 10.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),

                      Row(
                        children: [
                          CustomText(
                            text: date,
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),

                          SizedBox(width: 3.w),

                          Icon(Icons.public, color: Colors.grey, size: 15.sp),
                        ],
                      ),
                    ],
                  ),
                ),

                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: 8.h),

            // Post Content
            CustomText(text: postContent, fontSize: 12.sp, color: Colors.black),

            SizedBox(height: 8.h),

            // Optional Post Image
            if (hasImage == true && postImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(5.r),
                child: Image.asset(
                  postImage!,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 180.h,
                      color: Colors.grey[200],
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.broken_image_outlined,
                        size: 40,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),

            // Number of Likes
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: CustomText(
                text: '${numOfLikes ?? 0} Likes',
                fontSize: 12.sp,
                color: Colors.grey,
              ),
            ),

            const Divider(height: 1),

            // Like, Comment, Share
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.thumb_up_outlined,
                    color: fbDarkPrimary,
                  ),
                  label: CustomText(
                    text: 'Like',
                    fontSize: 12.sp,
                    color: fbDarkPrimary,
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.comment_outlined,
                    color: fbDarkPrimary,
                  ),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: 12.sp,
                    color: fbDarkPrimary,
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share_outlined, color: fbDarkPrimary),
                  label: CustomText(
                    text: 'Share',
                    fontSize: 12.sp,
                    color: fbDarkPrimary,
                  ),
                ),
              ],
            ),

            const Divider(height: 1),

            // Comment Input
            Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 15.r,
                    backgroundImage: AssetImage(avatarImage),
                  ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 10.w),
                      alignment: Alignment.centerLeft,
                      height: 30.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: 11.sp,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
