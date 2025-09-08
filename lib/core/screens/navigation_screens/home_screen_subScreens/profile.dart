import 'package:airtag/consts/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/cloud_title_widget.dart';
import '../widgets/player_icon_widget.dart';
import '../widgets/profile_grid_widget.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Background (same as settings)
          Positioned.fill(
            child: SvgPicture.asset(
              ImageConstants.otherScreenBackground,
              fit: BoxFit.cover,
            ),
          ),

          /// Scrollable content for profile
          Positioned.fill(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(top: 80.h, left: 20.w, right: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CloudTitleWidget(title: "Player"),

                  const PlayerIconWidget(),

                  ProfileGridWidget(
                    items: [
                      GridItem(title: "Point Total", subtitle: "Nil"),
                      GridItem(title: "Position", subtitle: "Nil"),
                      GridItem(title: "Earnings%", subtitle: "Nil"),
                      GridItem(title: "Credits", subtitle: "Nil"),
                    ],
                  ),
                ],
              ),
            ),
          ),

          /// Back arrow (same as settings)
          Positioned(
            top: 40.h,
            left: 20.w,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(ImageConstants.backButton, width: 30.w),
            ),
          ),

          /// User avatar icon (top-right, same as settings)
          Positioned(
            top: 40.h,
            right: 20.w,
            child: GestureDetector(
              onTap: () {
                print("User avatar tapped in Profile");
              },
              child: SvgPicture.asset(
                ImageConstants.user, // same as in Settings
                width: 30.w,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
