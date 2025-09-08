import 'package:airtag/consts/app_routes.dart';
import 'package:airtag/consts/image_constants.dart';
import 'package:airtag/consts/responsive_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:logger/logger.dart';
// Import HomeScreen

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _backgroundController;
  final Logger _logger = Logger();

  @override
  void initState() {
    super.initState();
    _logger.i("SplashScreen initialized");

    // Airtag logo animation
    _logoController =
        AnimationController(vsync: this, duration: const Duration(seconds: 1))
          ..forward()
          ..addStatusListener((status) {
            _logger.d("Logo animation status: $status");
          });

    // Background logo animation (delayed start)
    _backgroundController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..addStatusListener((status) {
            _logger.d("Background animation status: $status");
          });

    Future.delayed(const Duration(seconds: 1), () {
      _logger.i("Starting background animation");
      _backgroundController.forward();
    });

    // Navigate to HomeScreen after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      _logger.i("Navigating to HomeScreen");
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    });
  }

  @override
  void dispose() {
    _logger.w("Disposing SplashScreen controllers");
    _logoController.dispose();
    _backgroundController.dispose();
    super.dispose();
  }

  double _getResponsiveImageSize(BuildContext context, String key) {
    final screenWidth = MediaQuery.of(context).size.width;
    _logger.d("Screen width: $screenWidth");

    final sizes = screenWidth < ResponsiveSizes.bigPhone['width']
        ? ResponsiveSizes.smallPhone['imageSize']
        : ResponsiveSizes.bigPhone['imageSize'];

    final size = (sizes[key] as double).w;
    _logger.d("Calculated responsive size for '$key': $size");
    return size;
  }

  @override
  Widget build(BuildContext context) {
    _logger.i("Building SplashScreen");

    final double logoSize = _getResponsiveImageSize(context, 'large');
    final double backgroundSize = logoSize * 5.5;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background
          SvgPicture.asset(ImageConstants.splashBackground, fit: BoxFit.cover),

          // Centered Logo + Logo background
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                FadeTransition(
                  opacity: _backgroundController,
                  child: SvgPicture.asset(
                    ImageConstants.airTagLogobackground,
                    width: backgroundSize,
                    height: backgroundSize,
                  ),
                ),
                FadeTransition(
                  opacity: _logoController,
                  child: SvgPicture.asset(
                    ImageConstants.airtagLogo,
                    width: logoSize,
                    height: logoSize,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
