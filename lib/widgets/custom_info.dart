import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    this.post = '',
    required this.description,
    this.avatarImage,
    this.icon = Icons.person,
    this.iconColor = Colors.blue,
    this.backgroundColor = Colors.blue,
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;

  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  ImageProvider? _getAvatarImage() {
    if (avatarImage == null || avatarImage!.isEmpty) {
      return null;
    }

    if (avatarImage!.startsWith('assets/')) {
      return AssetImage(avatarImage!);
    }

    return NetworkImage(avatarImage!);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.w),
      child: InkWell(
        onTap: () {
          if (atProfiles) {
            debugPrint('Navigating to profile of $name');
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: post,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: avatarImage ?? '',
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: backgroundColor,
              backgroundImage: _getAvatarImage(),
              child: _getAvatarImage() == null
                  ? Icon(icon, color: iconColor, size: ScreenUtil().setSp(25))
                  : null,
            ),

            SizedBox(width: ScreenUtil().setSp(10)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.w800,
                  ),

                  if (post.isNotEmpty)
                    CustomText(
                      text: 'Posted: $post',
                      fontSize: ScreenUtil().setSp(13),
                      color: fbDarkPrimary,
                    ),

                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: fbDarkPrimary,
                  ),
                ],
              ),
            ),

            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
