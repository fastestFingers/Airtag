import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResponsiveSizes {
  // Small phones
  static Map<String, dynamic> smallPhone = {
    'width': 320.w,
    'fontSize': {
      'small': 12.sp,
      'regular': 14.sp,
      'large': 16.sp,
      'heading': 20.sp,
    },
    'iconSize': {'small': 16.w, 'regular': 26.w, 'large': 36.w},
    'imageSize': {
      'thumbnail': 40.w, // Smaller thumbnail
      'medium': 70.w, // Medium images
      'large': 100.w, // Reduced splash/logo
    },
    'cloudSize': {'small': 100.w, 'medium-small': 120.w, 'medium': 200.w, 'large': 300.w},
  };

  // Big phones
  static Map<String, dynamic> bigPhone = {
    'width': 414.w,
    'fontSize': {
      'small': 14.sp,
      'regular': 16.sp,
      'large': 18.sp,
      'heading': 24.sp,
    },
    'iconSize': {'small': 20.w, 'regular': 30.w, 'large': 38.w},
    'imageSize': {
      'thumbnail': 50.w,
      'medium': 90.w,
      'large': 70.w, // Reduced splash/logo
    },
    'cloudSize': {'small': 150.w, 'medium-small': 170.w, 'medium': 250.w, 'large': 350.w},
  };
}
