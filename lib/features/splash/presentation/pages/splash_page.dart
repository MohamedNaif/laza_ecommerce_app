import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/constants/app_strings.dart';
import 'package:laza_ecommerce_app/core/storage/cache_helper.dart'
    show AppSharedPreferences;

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  /// Navigates to the login screen after a delay.
  void _navigateToNextScreen() {
    Timer(const Duration(seconds: 3), () {
      if (AppSharedPreferences.getString(
            key: AppStrings.accessToken,
          )?.isNotEmpty ??
          false) {
        return context.go(Routes.home);
      }

      context.go(Routes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Set the background color to the primary app color.
      backgroundColor: AppColors.primary1,
      body: Center(
        // Display the logo in the center of the screen.
        child: SvgPicture.asset(
          AppAssets.logo,
          // Optional: If the logo asset is not white, you can color it.
          // For a white logo on a purple background, this is a good choice.
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          width: 220, // Adjust width as needed
        ),
      ),
    );
  }
}
