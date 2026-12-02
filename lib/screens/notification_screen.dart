import 'package:flutter/material.dart';

import '../constant.dart';
import '../widgets/notification_widget.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fbTextColorWhite,
      body: ListView(
        padding: EdgeInsets.zero,
        children: const [
          // 1
          NotificationWidget(
            name: 'Tony Stark',
            post: 'Liked your post',
            description: '2 minutes ago',
          ),
          Divider(height: 1),

          // 2
          NotificationWidget(
            name: 'Steve Rogers',
            post: 'Commented on your post',
            description: '10 minutes ago',
          ),
          Divider(height: 1),

          // 3
          NotificationWidget(
            name: 'Peter Parker',
            post: 'Shared your post',
            description: '20 minutes ago',
          ),
          Divider(height: 1),

          // 4
          NotificationWidget(
            name: 'Natasha Romanoff',
            post: 'Mentioned you in a comment',
            description: '30 minutes ago',
          ),
          Divider(height: 1),

          // 5
          NotificationWidget(
            name: 'Lastikman',
            post: 'Liked your photo',
            description: '1 hour ago',
          ),
          Divider(height: 1),

          // 6
          NotificationWidget(
            name: 'Darna',
            post: 'Started following you',
            description: '2 hours ago',
          ),
          Divider(height: 1),

          // 7
          NotificationWidget(
            name: 'Captain Barbell',
            post: 'Commented: Amazing photo!',
            description: '3 hours ago',
          ),
          Divider(height: 1),

          // 8
          NotificationWidget(
            name: 'Panday',
            post: 'Liked your post',
            description: '4 hours ago',
          ),
          Divider(height: 1),

          // 9
          NotificationWidget(
            name: 'Pedro Penduko',
            post: 'Shared a memory with you',
            description: '5 hours ago',
          ),
          Divider(height: 1),

          // 10
          NotificationWidget(
            name: 'Gagamboy',
            post: 'Mentioned you in a post',
            description: '6 hours ago',
          ),
          Divider(height: 1),

          // 11
          NotificationWidget(
            name: 'Tony Stark',
            post: 'Commented on your photo',
            description: 'Yesterday',
          ),
          Divider(height: 1),

          // 12
          NotificationWidget(
            name: 'Darna',
            post: 'Liked your comment',
            description: 'Yesterday',
          ),
          Divider(height: 1),

          // 13
          NotificationWidget(
            name: 'Peter Parker',
            post: 'Started following you',
            description: 'Yesterday',
          ),
          Divider(height: 1),

          // 14
          NotificationWidget(
            name: 'Lastikman',
            post: 'Shared your post',
            description: 'Yesterday',
          ),
          Divider(height: 1),

          // 15
          NotificationWidget(
            name: 'Steve Rogers',
            post: 'Mentioned you in a comment',
            description: '2 days ago',
          ),
          Divider(height: 1),

          // 16
          NotificationWidget(
            name: 'Captain Barbell',
            post: 'Liked your post',
            description: '2 days ago',
          ),
          Divider(height: 1),

          // 17
          NotificationWidget(
            name: 'Natasha Romanoff',
            post: 'Commented on your post',
            description: '3 days ago',
          ),
          Divider(height: 1),

          // 18
          NotificationWidget(
            name: 'Panday',
            post: 'Shared your photo',
            description: '3 days ago',
          ),
          Divider(height: 1),

          // 19
          NotificationWidget(
            name: 'Pedro Penduko',
            post: 'Liked your photo',
            description: '4 days ago',
          ),
          Divider(height: 1),

          // 20
          NotificationWidget(
            name: 'Gagamboy',
            post: 'Started following you',
            description: '5 days ago',
          ),
          Divider(height: 1),
        ],
      ),
    );
  }
}
