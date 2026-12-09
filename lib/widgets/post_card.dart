import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.avatarImage,
    this.imageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String avatarImage;
  final String imageUrl;

  ImageProvider? _getImageProvider() {
    final image = avatarImage.trim();

    if (image.isEmpty) return null;

    if (image.startsWith('http://') || image.startsWith('https://')) {
      return NetworkImage(image);
    }

    return AssetImage(image);
  }

  Widget _fallbackAvatar() {
    return CircleAvatar(
      radius: 20.r,
      backgroundColor: Colors.grey[300],
      child: Icon(Icons.person, size: 23.sp, color: fbDarkPrimary),
    );
  }

  Widget _buildAvatar() {
    final imageProvider = _getImageProvider();

    if (imageProvider == null) {
      return _fallbackAvatar();
    }

    return CircleAvatar(
      radius: 20.r,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: Image(
          image: imageProvider,
          width: 40.r,
          height: 40.r,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.person, size: 23.sp, color: fbDarkPrimary);
          },
        ),
      ),
    );
  }

  void _openDetailScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: userName,
          postContent: postContent,
          date: date,
          numOfLikes: numOfLikes,
          imageUrl: imageUrl,
          profileImageUrl: avatarImage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.all(10.w),
      child: InkWell(
        onTap: () => _openDetailScreen(context),
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Information
              Row(
                children: [
                  _buildAvatar(),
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

              SizedBox(height: 10.h),

              // Post Content
              CustomText(
                text: postContent,
                fontSize: 13.sp,
                color: Colors.black,
              ),

              SizedBox(height: 10.h),

              // Number of Likes
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: CustomText(
                  text: '$numOfLikes Likes',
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
                    icon: const Icon(
                      Icons.share_outlined,
                      color: fbDarkPrimary,
                    ),
                    label: CustomText(
                      text: 'Share',
                      fontSize: 12.sp,
                      color: fbDarkPrimary,
                    ),
                  ),
                ],
              ),

              const Divider(height: 1),
            ],
          ),
        ),
      ),
    );
  }
}
