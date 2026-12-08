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

  ImageProvider? _getImageProvider(String image) {
    if (image.trim().isEmpty) return null;

    if (image.startsWith('http://') || image.startsWith('https://')) {
      return NetworkImage(image);
    }

    return AssetImage(image);
  }

  Widget _buildAvatar(String image, double radius) {
    final imageProvider = _getImageProvider(image);

    if (imageProvider == null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey[300],
        child: Icon(Icons.person, color: Colors.grey[700]),
      );
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: Image(
          image: imageProvider,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.person, color: Colors.grey[700]);
          },
        ),
      ),
    );
  }

  Widget _buildPostImage(String image) {
    final imageProvider = _getImageProvider(image);

    if (imageProvider == null) {
      return _postImageFallback();
    }

    return Image(
      image: imageProvider,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _postImageFallback();
      },
    );
  }

  Widget _postImageFallback() {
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
  }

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
            Row(
              children: [
                _buildAvatar(avatarImage, 20.r),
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
            CustomText(text: postContent, fontSize: 12.sp, color: Colors.black),
            SizedBox(height: 8.h),

            if (hasImage == true)
              ClipRRect(
                borderRadius: BorderRadius.circular(5.r),
                child: _buildPostImage(postImage ?? ''),
              ),

            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: CustomText(
                text: '${numOfLikes ?? 0} Likes',
                fontSize: 12.sp,
                color: Colors.grey,
              ),
            ),
            const Divider(height: 1),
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
            Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: Row(
                children: [
                  _buildAvatar(avatarImage, 15.r),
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
