import 'package:flutter/material.dart';

import '../constant.dart';
import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fbTextColorWhite,
      body: ListView(
        children: const [
          // 1. Tony Stark
          NewsfeedCard(
            userName: 'Tony Stark',
            postContent: 'Hello everyone! Welcome to my Facebook page.',
            date: 'October 11',
            numOfLikes: 120,
            hasImage: true,
            avatarImage: 'assets/images/tony_avatar.jpg',
            postImage: 'assets/images/iron_man.jpg',
          ),

          // 2. Steve Rogers
          NewsfeedCard(
            userName: 'Steve Rogers',
            postContent: 'Have a great day, everyone! Stay strong!',
            date: 'October 12',
            numOfLikes: 85,
            hasImage: false,
            avatarImage: 'assets/images/steve_avatar.jpg',
          ),

          // 3. Peter Parker
          NewsfeedCard(
            userName: 'Peter Parker',
            postContent: 'Just another day in New York City!',
            date: 'October 13',
            numOfLikes: 450,
            hasImage: true,
            avatarImage: 'assets/images/peter_avatar.jpg',
            postImage: 'assets/images/peter_parker.jpg',
          ),

          // 4. Natasha Romanoff
          NewsfeedCard(
            userName: 'Natasha Romanoff',
            postContent: 'Stay positive and keep moving forward.',
            date: 'October 14',
            numOfLikes: 200,
            hasImage: false,
            avatarImage: 'assets/images/natasha_avatar.jpg',
          ),

          // 5. Lastikman
          NewsfeedCard(
            userName: 'Lastikman',
            postContent:
                'No matter how difficult life gets, always stay flexible!',
            date: 'October 15',
            numOfLikes: 350,
            hasImage: true,
            avatarImage: 'assets/images/lastikman_avatar.jpg',
            postImage: 'assets/images/lastikman.jpg',
          ),

          // 6. Darna
          NewsfeedCard(
            userName: 'Darna',
            postContent:
                'A true hero always stands up for those who need help!',
            date: 'October 16',
            numOfLikes: 520,
            hasImage: false,
            avatarImage: 'assets/images/darna_avatar.jpg',
          ),

          // 7. Captain Barbell
          NewsfeedCard(
            userName: 'Captain Barbell',
            postContent:
                'Strength is not just about muscles. It is also about courage!',
            date: 'October 17',
            numOfLikes: 275,
            hasImage: false,
            avatarImage: 'assets/images/captain_barbell_avatar.jpg',
          ),

          // 8. Panday
          NewsfeedCard(
            userName: 'Panday',
            postContent:
                'Protecting the innocent is my greatest responsibility.',
            date: 'October 18',
            numOfLikes: 390,
            hasImage: false,
            avatarImage: 'assets/images/panday_avatar.jpg',
          ),

          // 9. Pedro Penduko
          NewsfeedCard(
            userName: 'Pedro Penduko',
            postContent:
                'Courage and faith can help us overcome even the darkest challenges!',
            date: 'October 19',
            numOfLikes: 180,
            hasImage: false,
            avatarImage: 'assets/images/pedro_penduko_avatar.jpg',
          ),

          // 10. Gagamboy
          NewsfeedCard(
            userName: 'Gagamboy',
            postContent:
                'Ready to save the day! Never underestimate an ordinary hero!',
            date: 'October 20',
            numOfLikes: 150,
            hasImage: true,
            avatarImage: 'assets/images/gagamboy_avatar.jpg',
            postImage: 'assets/images/gagamboy.jpg',
          ),
        ],
      ),
    );
  }
}
