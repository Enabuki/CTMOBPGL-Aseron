import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_button.dart';
import '../widgets/newsfeed_card.dart';
import '../widgets/custom_info.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const String profileImageUrl =
      'https://m.media-amazon.com/images/M/MV5BZTFhY2Q1NzctMWZmNC00Zjg4LTg3NzctMjBhMDZhOWRhZDE2XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg';

  static const String localProfileImage = 'assets/images/andrei_avatar.jpg';

  static const String coverImageUrl =
      'https://picsum.photos/seed/profile_cover/800/400';

  Widget _buildCoverPhoto() {
    return Image.network(
      coverImageUrl,
      width: double.infinity,
      height: 200,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: 200,
          color: Colors.grey[300],
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_not_supported_outlined,
            size: 40,
            color: Colors.grey,
          ),
        );
      },
    );
  }

  Widget _buildProfileAvatar() {
    return ClipOval(
      child: Image.network(
        profileImageUrl,
        width: ScreenUtil().setWidth(100),
        height: ScreenUtil().setWidth(100),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Image.asset(
            localProfileImage,
            width: ScreenUtil().setWidth(100),
            height: ScreenUtil().setWidth(100),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: ScreenUtil().setWidth(100),
                height: ScreenUtil().setWidth(100),
                color: Colors.grey[300],
                alignment: Alignment.center,
                child: const Icon(Icons.person, size: 50, color: Colors.grey),
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  _buildCoverPhoto(),

                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundColor: Colors.grey[300],
                          child: _buildProfileAvatar(),
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(55)),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Andrei Jefferson Aseron',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),

                    SizedBox(height: ScreenUtil().setHeight(10)),

                    Row(
                      children: [
                        CustomText(
                          text: '5k',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),

                        SizedBox(width: ScreenUtil().setWidth(10)),

                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),

                        SizedBox(width: ScreenUtil().setWidth(5)),

                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),

                        SizedBox(width: ScreenUtil().setWidth(5)),

                        CustomText(
                          text: '250',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),

                        SizedBox(width: ScreenUtil().setWidth(10)),

                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),

                    SizedBox(height: ScreenUtil().setHeight(10)),

                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),

                        SizedBox(width: ScreenUtil().setWidth(10)),

                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // POSTS TAB
  Widget _posts() {
    return Column(
      children: [
        NewsfeedCard(
          userName: 'Andrei Jefferson Aseron',
          postContent: 'Lf foodtrip around Makati.',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
          avatarImage: localProfileImage,
          hasImage: false,
        ),

        NewsfeedCard(
          userName: 'Andrei Jefferson Aseron',
          postContent: 'Gusto ko na mag bakasyon.',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
          avatarImage: localProfileImage,
          hasImage: false,
        ),

        NewsfeedCard(
          userName: 'Andrei Jefferson Aseron',
          postContent: 'Lf studio na quality yung sound system.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
          avatarImage: localProfileImage,
          hasImage: false,
        ),
      ],
    );
  }

  // ABOUT TAB
  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'Edi sa Puso mo',
          description: 'Works at Krusty Krab',
          icon: Icons.work,
          iconColor: Colors.blue[700]!,
          backgroundColor: Colors.blue[50]!,
        ),

        CustomInfo(
          name: 'Education',
          post: 'BSIT - Mobile and Web Applications',
          description: 'Studied at National University - Manila',
          icon: Icons.school,
          iconColor: Colors.orange[800]!,
          backgroundColor: Colors.orange[50]!,
        ),

        CustomInfo(
          name: 'Hobbies',
          post: 'Basketball and Music',
          description: 'Enjoys playing basketball and listening to music',
          icon: Icons.music_note,
          iconColor: Colors.purple[700]!,
          backgroundColor: Colors.purple[50]!,
        ),
      ],
    );
  }

  // PHOTOS TAB
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: EdgeInsets.all(15.w),
      crossAxisCount: 2,
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      childAspectRatio: 1,
      children: [
        _buildPhoto('assets/images/photo1.jpg'),
        _buildPhoto('assets/images/photo2.jpg'),
        _buildPhoto('assets/images/photo3.jpg'),
        _buildPhoto('assets/images/photo4.jpg'),
      ],
    );
  }

  // LOCAL PHOTO WIDGET
  Widget _buildPhoto(String imagePath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: Image.asset(
        imagePath,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[200],
            alignment: Alignment.center,
            child: const Icon(
              Icons.broken_image_outlined,
              size: 35,
              color: Colors.grey,
            ),
          );
        },
      ),
    );
  }
}
