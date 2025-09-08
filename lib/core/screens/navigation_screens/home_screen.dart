// ignore_for_file: deprecated_member_use, library_private_types_in_public_api

import 'package:airtag/consts/image_constants.dart';
import 'package:airtag/consts/responsive_constants.dart';
import 'package:airtag/core/screens/navigation_screens/widgets/cloud_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:developer' as developer;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    developer.log('HomeScreen initialized', name: 'HomeScreen');
  }

  @override
  void dispose() {
    developer.log('HomeScreen disposed', name: 'HomeScreen');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    developer.log('Building HomeScreen', name: 'HomeScreen');

    // Determine responsive sizes based on screen width
    final screenWidth = MediaQuery.of(context).size.width;
    final sizes = screenWidth < ResponsiveSizes.bigPhone['width']
        ? ResponsiveSizes.smallPhone
        : ResponsiveSizes.bigPhone;
    final iconSize = sizes['iconSize']['regular'] as double;
    final logoSize = sizes['iconSize']['large'] as double; // For airtagLogo
    final logoBackgroundSize = logoSize * 5;
    final cloudSize = sizes['cloudSize']['large'] as double;
    final cloudSizeHeight = sizes['cloudSize']['medium'] as double;

    // Access the icon theme for color
    final iconColor = Theme.of(context).iconTheme.color;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          SvgPicture.asset(
            ImageConstants.otherScreenBackground,
            fit: BoxFit.cover,
          ),

          // Scrollable content (logo and clouds)
          SingleChildScrollView(
            child: Column(
              children: [
                // Space for fixed icons at top
                SizedBox(height: 60.h), // Adjust based on icon size and padding
                // AirTag logo and background
                Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SvgPicture.asset(
                        ImageConstants.airTagLogobackground,
                        width: logoBackgroundSize,
                        height: logoBackgroundSize,
                      ),
                      SvgPicture.asset(
                        ImageConstants.airtagLogo,
                        width: logoSize,
                        height: logoSize,
                      ),
                    ],
                  ),
                ),
                // Clouds with animations and navigation
                CloudWidget(
                  assetPath: ImageConstants.cloud2,
                  width: cloudSize,
                  height: cloudSizeHeight,
                  fromLeft: true,
                  padding: 30.w,
                  routeName: '/gooffAir',
                  index: 0,
                ),
                CloudWidget(
                  assetPath: ImageConstants.cloud3,
                  width: cloudSize,
                  height: cloudSizeHeight,
                  fromLeft: false,
                  padding: 30.w,
                  routeName: '/tagNearby',
                  index: 1,
                ),
                CloudWidget(
                  assetPath: ImageConstants.cloud4,
                  width: cloudSize,
                  height: cloudSizeHeight,
                  fromLeft: true,
                  padding: 30.w,
                  routeName: '/tagAlong',
                  index: 2,
                ),
                CloudWidget(
                  assetPath: ImageConstants.cloud5,
                  width: cloudSize,
                  height: cloudSizeHeight,
                  fromLeft: false,
                  padding: 30.w,
                  routeName: '/tagFriend',
                  index: 3,
                ),
                CloudWidget(
                  assetPath: ImageConstants.cloud6,
                  width: cloudSize,
                  height: cloudSizeHeight,
                  fromLeft: true,
                  padding: 30.w,
                  routeName: '/leaderboard',
                  index: 4,
                ),
                CloudWidget(
                  assetPath: ImageConstants.cloud7,
                  width: cloudSize,
                  height: cloudSizeHeight,
                  fromLeft: false,
                  padding: 30.w,
                  routeName: '/settings',
                  index: 5,
                ),
                SizedBox(height: 50.h), // Extra space at the bottom
              ],
            ),
          ),

          // Fixed bell and person icons
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Bell icon (top left, no container)
                    SvgPicture.asset(
                      ImageConstants.bell,
                      width: iconSize,
                      height: iconSize,
                      color: iconColor,
                    ),
                    // Person icon (top right, in container)
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8.r),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4.0,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: SvgPicture.asset(
                        '',
                        width: iconSize,
                        height: iconSize,
                        color: iconColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
