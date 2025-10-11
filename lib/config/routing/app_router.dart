// import 'dart:typed_data';
import 'package:flutter/material.dart';

// import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/pages/login/login_page.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/pages/signup/signup_page.dart';
import 'package:laza_ecommerce_app/features/home/presentation/pages/home_page.dart';
import 'package:laza_ecommerce_app/features/products/presentation/pages/products_page.dart';
import 'package:laza_ecommerce_app/features/products/presentation/pages/product_details_page.dart';
import 'package:laza_ecommerce_app/features/categories/presentation/pages/categories_page.dart';
import 'package:laza_ecommerce_app/features/home/presentation/pages/product_show_more_page.dart';
import 'package:laza_ecommerce_app/features/cart/presentation/pages/cart_page.dart';
import 'package:laza_ecommerce_app/features/orders/presentation/pages/orders_page.dart';
import 'package:laza_ecommerce_app/features/profile/presentation/pages/profile_page.dart';
import 'package:laza_ecommerce_app/features/wallet/presentation/pages/wallet_page.dart';

import '../../features/splash/presentation/pages/splash_page.dart';

// import 'package:laza_ecommerce_app/core/di/dependency_injection.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

CustomTransitionPage<void> _buildPageWithSlideTransition({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  required TextDirection? textDirection,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 600),
    reverseTransitionDuration: const Duration(milliseconds: 600),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const slideBegin = Offset(1.0, 0.0);
      const slideEnd = Offset.zero;
      const slideCurve = Curves.easeOutCubic;
      var slideTween = Tween(
        begin: slideBegin,
        end: slideEnd,
      ).chain(CurveTween(curve: slideCurve));
      var slideAnimation = animation.drive(slideTween);

      const fadeBegin = 1.0;
      const fadeEnd = 0.0;
      var fadeOutTween = Tween(
        begin: fadeBegin,
        end: fadeEnd,
      ).chain(CurveTween(curve: Curves.easeOutCubic));
      var fadeOutAnimation = secondaryAnimation.drive(fadeOutTween);

      return AnimatedBuilder(
        animation: secondaryAnimation,
        builder: (context, child) {
          return FadeTransition(
            opacity: fadeOutAnimation,
            child: SlideTransition(
              textDirection: textDirection ?? TextDirection.ltr,
              position: slideAnimation,
              child: child!,
            ),
          );
        },
        child: child,
      );
    },
  );
}

final GoRouter router = GoRouter(
  navigatorKey: _rootNavigatorKey,

  initialLocation: () {
    return Routes.splash;
  }(),

  routes: [
    GoRoute(
      path: Routes.splash,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const SplashPage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.login,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const LoginPage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.signup,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const SignupPage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    //!============ END OF Notification ROUTES ======================================
    //!============ Start OF Home ROUTES ====================================
    GoRoute(
      path: Routes.home,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const HomePage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.products,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const ProductsPage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.productDetailsPage,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const ProductDetailsPage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.categories,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const CategoriesPage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.cart,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const CartPage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.orders,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const OrdersPage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.profile,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const ProfilePage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.wallet,
      pageBuilder: (context, state) => _buildPageWithSlideTransition(
        context: context,
        state: state,
        child: const WalletPage(),
        textDirection: TextDirection.rtl,
      ),
    ),
    GoRoute(
      path: Routes.productShowMore,
      pageBuilder: (context, state) {
        final extraMap = state.extra as Map<String, dynamic>?;
        final title = extraMap?['title'] as String? ?? 'المنتجات';
        final products = extraMap?['products'];
        return _buildPageWithSlideTransition(
          context: context,
          state: state,
          child: ProductShowMorePage(title: title, products: products),
          textDirection: TextDirection.rtl,
        );
      },
    ),
  ],
);
