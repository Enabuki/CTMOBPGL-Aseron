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
          // 1. Tony Stark
          NotificationWidget(
            name: 'Tony Stark',
            post: 'Liked your post',
            description: '2 minutes ago',
            avatarImage: 'assets/images/tony_avatar.jpg',
          ),
          Divider(height: 1),

          // 2. Steve Rogers
          NotificationWidget(
            name: 'Steve Rogers',
            post: 'Commented on your post',
            description: '10 minutes ago',
            avatarImage: 'assets/images/steve_avatar.jpg',
          ),
          Divider(height: 1),

          // 3. Peter Parker
          NotificationWidget(
            name: 'Peter Parker',
            post: 'Shared your post',
            description: '20 minutes ago',
            avatarImage: 'assets/images/peter_avatar.jpg',
          ),
          Divider(height: 1),

          // 4. Natasha Romanoff
          NotificationWidget(
            name: 'Natasha Romanoff',
            post: 'Mentioned you in a comment',
            description: '30 minutes ago',
            avatarImage: 'assets/images/natasha_avatar.jpg',
          ),
          Divider(height: 1),

          // 5. Lastikman
          NotificationWidget(
            name: 'Lastikman',
            post: 'Liked your photo',
            description: '1 hour ago',
            avatarImage: 'assets/images/lastikman_avatar.jpg',
          ),
          Divider(height: 1),

          // 6. Darna
          NotificationWidget(
            name: 'Darna',
            post: 'Started following you',
            description: '2 hours ago',
            avatarImage: 'assets/images/darna_avatar.jpg',
          ),
          Divider(height: 1),

          // 7. Captain Barbell
          NotificationWidget(
            name: 'Captain Barbell',
            post: 'Commented: Amazing photo!',
            description: '3 hours ago',
            avatarImage: 'assets/images/captain_barbell_avatar.jpg',
          ),
          Divider(height: 1),

          // 8. Panday
          NotificationWidget(
            name: 'Panday',
            post: 'Liked your post',
            description: '4 hours ago',
            avatarImage: 'assets/images/panday_avatar.jpg',
          ),
          Divider(height: 1),

          // 9. Pedro Penduko
          NotificationWidget(
            name: 'Pedro Penduko',
            post: 'Shared a memory with you',
            description: '5 hours ago',
            avatarImage: 'assets/images/pedro_penduko_avatar.jpg',
          ),
          Divider(height: 1),

          // 10. Gagamboy
          NotificationWidget(
            name: 'Gagamboy',
            post: 'Mentioned you in a post',
            description: '6 hours ago',
            avatarImage: 'assets/images/gagamboy_avatar.jpg',
          ),
          Divider(height: 1),

          // 11. Tony Stark
          NotificationWidget(
            name: 'Tony Stark',
            post: 'Commented on your photo',
            description: 'Yesterday',
            avatarImage: 'assets/images/tony_avatar.jpg',
          ),
          Divider(height: 1),

          // 12. Darna
          NotificationWidget(
            name: 'Darna',
            post: 'Liked your comment',
            description: 'Yesterday',
            avatarImage: 'assets/images/darna_avatar.jpg',
          ),
          Divider(height: 1),

          // 13. Peter Parker
          NotificationWidget(
            name: 'Peter Parker',
            post: 'Started following you',
            description: 'Yesterday',
            avatarImage: 'assets/images/peter_avatar.jpg',
          ),
          Divider(height: 1),

          // 14. Lastikman
          NotificationWidget(
            name: 'Lastikman',
            post: 'Shared your post',
            description: 'Yesterday',
            avatarImage: 'assets/images/lastikman_avatar.jpg',
          ),
          Divider(height: 1),

          // 15. Steve Rogers
          NotificationWidget(
            name: 'Steve Rogers',
            post: 'Mentioned you in a comment',
            description: '2 days ago',
            avatarImage: 'assets/images/steve_avatar.jpg',
          ),
          Divider(height: 1),

          // 16. Captain Barbell
          NotificationWidget(
            name: 'Captain Barbell',
            post: 'Liked your post',
            description: '2 days ago',
            avatarImage: 'assets/images/captain_barbell_avatar.jpg',
          ),
          Divider(height: 1),

          // 17. Natasha Romanoff
          NotificationWidget(
            name: 'Natasha Romanoff',
            post: 'Commented on your post',
            description: '3 days ago',
            avatarImage: 'assets/images/natasha_avatar.jpg',
          ),
          Divider(height: 1),

          // 18. Panday
          NotificationWidget(
            name: 'Panday',
            post: 'Shared your photo',
            description: '3 days ago',
            avatarImage: 'assets/images/panday_avatar.jpg',
          ),
          Divider(height: 1),

          // 19. Pedro Penduko
          NotificationWidget(
            name: 'Pedro Penduko',
            post: 'Liked your photo',
            description: '4 days ago',
            avatarImage: 'assets/images/pedro_penduko_avatar.jpg',
          ),
          Divider(height: 1),

          // 20. Gagamboy
          NotificationWidget(
            name: 'Gagamboy',
            post: 'Started following you',
            description: '5 days ago',
            avatarImage: 'assets/images/gagamboy_avatar.jpg',
          ),
          Divider(height: 1),
        ],
      ),
    );
  }
}
