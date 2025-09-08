import 'package:airtag/consts/image_constants.dart';
import 'package:airtag/consts/textStyles_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileGridWidget extends StatelessWidget {
  final List<GridItem> items; // List of items (title + subtitle)

  const ProfileGridWidget({
    super.key,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.all(10.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2x2 grid
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 2, // wider than tall
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isFirst = index == 0;
        final isLast = index == items.length - 1;

        return _CloudItem(
          title: item.title,
          subtitle: item.subtitle,
          showPoints: isFirst,
          showCredits: isLast,
        );
      },
    );
  }
}

class _CloudItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool showPoints;
  final bool showCredits;

  const _CloudItem({
    required this.title,
    required this.subtitle,
    this.showPoints = false,
    this.showCredits = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final titleStyle = screenWidth <= 360
        ? AppTextStyles.smallPhoneLarge.copyWith(
            color: Theme.of(context).primaryColor,
          )
        : AppTextStyles.bigPhoneLarge.copyWith(
            color: Theme.of(context).primaryColor,
          );

    final subtitleStyle = screenWidth <= 360
        ? AppTextStyles.smallPhoneRegular.copyWith(
            color: Theme.of(context).primaryColor,
          )
        : AppTextStyles.bigPhoneRegular.copyWith(
            color: Theme.of(context).primaryColor,
          );

    return Center(
      child: SizedBox(
        width: 140.w,
        height: 90.h,
        child: Stack(
          alignment: Alignment.center,
          children: [
            /// Cloud background
            SvgPicture.asset(
              ImageConstants.settingLayer,
              fit: BoxFit.fill,
            ),

            /// Text content
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: titleStyle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4.h),

                /// Subtitle row (with optional icons)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (showPoints)
                      SvgPicture.asset(
                        ImageConstants.airtagPoints,
                        width: 16.w,
                        height: 16.w,
                      ),
                    if (showCredits)
                      SvgPicture.asset(
                        ImageConstants.airtagCredits,
                        width: 16.w,
                        height: 16.w,
                      ),
                    SizedBox(width: (showPoints || showCredits) ? 4.w : 0),
                    Flexible(
                      child: Text(
                        subtitle,
                        style: subtitleStyle,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Model for grid item
class GridItem {
  final String title;
  final String subtitle;

  GridItem({required this.title, required this.subtitle});
}
