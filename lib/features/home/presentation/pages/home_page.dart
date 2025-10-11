import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/core/constants/app_assets.dart';
import 'package:laza_ecommerce_app/core/helper/user_helper.dart';
import 'package:laza_ecommerce_app/features/cart/presentation/pages/cart_page.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/home_page_body.dart';
import 'package:laza_ecommerce_app/features/home/presentation/widgets/bottom_navigation_bar.dart';
import 'package:laza_ecommerce_app/features/orders/presentation/pages/orders_page.dart';
import 'package:laza_ecommerce_app/features/profile/presentation/pages/profile_page.dart';
import 'package:laza_ecommerce_app/features/wallet/presentation/pages/wallet_page.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _getCurrentPage() {
    if (UserHelper.isAgent()) {
      switch (_selectedIndex) {
        case 0:
          return const HomePageBody();
        case 1:
          return const WalletPage();
        case 2:
          return const CartPage();
        case 3:
          return const OrdersPage();
        case 4:
          return const ProfilePage();
        default:
          return const HomePageBody();
      }
    } else {
      switch (_selectedIndex) {
        case 0:
          return const HomePageBody();
        case 1:
          return const WalletPage();
        case 2:
          return const CartPage();

        case 3:
          return const ProfilePage();
        default:
          return const HomePageBody();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: (UserHelper.isAgent() ? _selectedIndex == 4 : _selectedIndex == 3)
          ? null
          : const CustomAppAppbar(),
      body: _selectedIndex == 4
          ? _getCurrentPage()
          : SafeArea(child: _getCurrentPage()),
      bottomNavigationBar: CustomBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}

class CustomAppAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leadingWidth: 110,
      leading: Padding(
        padding: const EdgeInsets.only(right: 16),

        child: SvgPicture.asset(
          AppAssets.logo,
          width: 80,
          height: 32,
          colorFilter: const ColorFilter.mode(
            AppColors.primary1,
            BlendMode.srcIn,
          ),
          fit: BoxFit.scaleDown,
        ),
      ),

      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: InkWell(
            borderRadius: BorderRadius.circular(50),
            overlayColor: WidgetStateProperty.all(Colors.transparent),
            onTap: () => context.push(Routes.notification),
            child: Stack(
              children: [
                Container(
                  height: 45,
                  width: 45,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary50,
                    shape: BoxShape.circle,
                  ),

                  child: SvgPicture.asset(
                    AppAssets.appbarNotificationIcon,
                    width: 28,
                    height: 28,
                    color: AppColors.primary1,
                  ),
                ),

                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
