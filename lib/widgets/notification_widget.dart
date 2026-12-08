import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant.dart';
import 'custom_text.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage = '',
  });

  final String name;
  final String post;
  final String description;
  final String avatarImage;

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
      radius: 22.r,
      backgroundColor: Colors.grey[300],
      child: Icon(Icons.person, size: 25.sp, color: fbDarkPrimary),
    );
  }

  Widget _buildAvatar() {
    final imageProvider = _getImageProvider();

    if (imageProvider == null) {
      return _fallbackAvatar();
    }

    return CircleAvatar(
      radius: 22.r,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: Image(
          image: imageProvider,
          width: 44.r,
          height: 44.r,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.person, size: 25.sp, color: fbDarkPrimary);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: fbTextColorWhite,
      padding: EdgeInsets.all(15.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildAvatar(),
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
