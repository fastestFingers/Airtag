// ignore_for_file: avoid_print

import 'package:airtag/consts/image_constants.dart';
import 'package:airtag/consts/responsive_constants.dart';
import 'package:airtag/core/screens/navigation_screens/widgets/settings_options_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final sizes = screenWidth <= 360
        ? ResponsiveSizes.smallPhone
        : ResponsiveSizes.bigPhone;

    // List of settings options
    final settingsOptions = [
      {'number': 1, 'title': 'Sound effects', 'subtitle': 'On'},
      {'number': 2, 'title': 'Music', 'subtitle': 'On'},
      {'number': 3, 'title': 'Notifications', 'subtitle': 'On'},
      {'number': 4, 'title': 'Difficulty', 'subtitle': 'Novice'},
      {'number': 5, 'title': 'Language', 'subtitle': 'English(UK)'},
      {'number': 6, 'title': 'Withdrawal', 'subtitle': 'On'},
    ];

    return Scaffold(
      body: Stack(
        children: [
          /// Background
          Positioned.fill(
            child: SvgPicture.asset(
              ImageConstants.otherScreenBackground,
              fit: BoxFit.cover,
            ),
          ),

          /// Scrollable content (title + settings options)
          Positioned.fill(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(top: 30.h, bottom: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// Settings title
                  Center(
                    child: SvgPicture.asset(
                      ImageConstants.settingTitle,
                      width: sizes['cloudSize']['large'],
                      height: sizes['cloudSize']['medium-small'],
                    ),
                  ),

                  /// Settings options
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: settingsOptions.length,
                    itemBuilder: (context, index) {
                      final option = settingsOptions[index];
                      return SettingsOptionsWidgets(
                        number: option['number'] as int,
                        title: option['title'] as String,
                        subtitle: option['subtitle'] as String,
                        onTap: () {
                          print('Tapped on ${option['title']}');
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          /// Back button (always fixed)
          Positioned(
            top: 40.h,
            left: 20.w,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(
                ImageConstants.backButton,
                width: sizes['iconSize']['large'],
              ),
            ),
          ),

          /// Person icon (top-right)
          Positioned(
            top: 40.h,
            right: 20.w,
            child: GestureDetector(
              onTap: () {
                print("Person icon tapped");
                Navigator.pushNamed(context, '/profile');
                },
              child: Container(
                height: 40.h,
                width: 60.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey
                ),
                child: Center(
                  child: SvgPicture.asset(
                    ImageConstants.user, 
                    color: Colors.white,
                    width: sizes['iconSize']['small'],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
