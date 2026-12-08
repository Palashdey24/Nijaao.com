import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';
import 'package:nijaao_com/app/core/constants/asset_constants.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/providers/auth_provider.dart';
import 'package:nijaao_com/app/providers/cart_provider.dart';
import 'package:nijaao_com/app/providers/wishlist_provider.dart';

class HeaderNavigation extends ConsumerWidget implements PreferredSizeWidget {
  const HeaderNavigation({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartCount = ref.watch(cartItemCountProvider);
    final wishlistCount = ref.watch(wishlistNotifierProvider).length;
    final user = ref.watch(authStateProvider).value;
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDarkGreen.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: const Border(
          bottom: BorderSide(color: AppColors.borderLight, width: 1),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveHelper.contentPadding(context),
            vertical: 12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (!isDesktop)
                IconButton(
                  icon: const Icon(Icons.menu,
                      color: AppColors.primaryDarkGreen, size: 28),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
              InkWell(
                onTap: () => context.go('/'),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AssetConstants.logoPng,
                      height: 48,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Image.asset(
                        AssetConstants.logoJpg,
                        height: 48,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppConstants.appName,
                          style: TextStyle(
                            fontFamily: 'Playfair Display',
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDarkGreen,
                            letterSpacing: 1.0,
                          ),
                        ),
                        Text(
                          AppConstants.appNameBengali,
                          style: TextStyle(
                            fontFamily: 'Hind Siliguri',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.secondaryNaturalGreen,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (isDesktop)
                Row(
                  children: const [
                    _NavButton(title: 'Home', path: '/'),
                    _NavButton(title: 'Shop', path: '/shop'),
                    _NavButton(title: 'Categories', path: '/categories'),
                    _NavButton(title: 'Our Story', path: '/our-story'),
                    _NavButton(title: 'Contact', path: '/contact'),
                  ],
                ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.search,
                        color: AppColors.primaryDarkGreen, size: 24),
                    tooltip: 'Search',
                    onPressed: () => context.push('/search'),
                  ),
                  const SizedBox(width: 4),
                  Stack(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.favorite_border,
                            color: AppColors.primaryDarkGreen, size: 24),
                        tooltip: 'Wishlist',
                        onPressed: () => context.push('/wishlist'),
                      ),
                      if (wishlistCount > 0)
                        Positioned(
                          right: 4,
                          top: 4,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: AppColors.warmGoldAccent,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              '$wishlistCount',
                              style: const TextStyle(
                                color: AppColors.textCharcoal,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 4),
                  Stack(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.shopping_bag_outlined,
                            color: AppColors.primaryDarkGreen, size: 24),
                        tooltip: 'Shopping Cart',
                        onPressed: () => context.push('/cart'),
                      ),
                      if (cartCount > 0)
                        Positioned(
                          right: 4,
                          top: 4,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: AppColors.saleRed,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 18,
                              minHeight: 18,
                            ),
                            child: Text(
                              '$cartCount',
                              style: const TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  if (user == null)
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryDarkGreen,
                        foregroundColor: AppColors.textWhite,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                      ),
                      onPressed: () => context.push('/login'),
                      icon: const Icon(Icons.person_outline, size: 18),
                      label: Text(isDesktop ? 'Sign In' : ''),
                    )
                  else
                    PopupMenuButton<String>(
                      tooltip: 'Account',
                      offset: const Offset(0, 48),
                      icon: const CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.warmGoldAccent,
                        child: Icon(Icons.person,
                            color: AppColors.primaryDarkGreen, size: 20),
                      ),
                      onSelected: (value) {
                        if (value == 'account') context.push('/account');
                        if (value == 'orders') context.push('/account/orders');
                        if (value == 'signout') {
                          ref.read(authNotifierProvider.notifier).signOut();
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'account',
                          child: Row(
                            children: [
                              const Icon(Icons.person,
                                  size: 18, color: AppColors.primaryDarkGreen),
                              const SizedBox(width: 8),
                              Text(user.displayName.isNotEmpty
                                  ? user.displayName
                                  : 'My Profile'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'orders',
                          child: Row(
                            children: [
                              Icon(Icons.shopping_basket,
                                  size: 18, color: AppColors.primaryDarkGreen),
                              SizedBox(width: 8),
                              Text('My Orders'),
                            ],
                          ),
                        ),
                        const PopupMenuDivider(),
                        const PopupMenuItem(
                          value: 'signout',
                          child: Row(
                            children: [
                              Icon(Icons.logout,
                                  size: 18, color: AppColors.errorRed),
                              SizedBox(width: 8),
                              Text('Sign Out',
                                  style: TextStyle(color: AppColors.errorRed)),
                            ],
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String title;
  final String path;

  const _NavButton({required this.title, required this.path});

  @override
  Widget build(BuildContext context) {
    final String currentRoute = GoRouterState.of(context).uri.toString();
    final bool isSelected =
        currentRoute == path || (path != '/' && currentRoute.startsWith(path));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextButton(
        onPressed: () => context.go(path),
        style: TextButton.styleFrom(
          foregroundColor: isSelected
              ? AppColors.warmGoldAccent
              : AppColors.primaryDarkGreen,
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}

class MobileNavigationDrawer extends StatelessWidget {
  const MobileNavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.backgroundIvory,
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: AppColors.primaryDarkGreen,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Image.asset(
                      AssetConstants.logoPng,
                      height: 42,
                      errorBuilder: (_, __, ___) => Image.asset(
                        AssetConstants.logoJpg,
                        height: 42,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      AppConstants.appName,
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textWhite,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  AppConstants.tagline,
                  style: TextStyle(
                    color: AppColors.goldLight,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: const [
                _DrawerItem(
                    icon: Icons.home_outlined, title: 'Home', path: '/'),
                _DrawerItem(
                    icon: Icons.storefront_outlined,
                    title: 'Shop Products',
                    path: '/shop'),
                _DrawerItem(
                    icon: Icons.grid_view,
                    title: 'Categories',
                    path: '/categories'),
                _DrawerItem(
                    icon: Icons.menu_book,
                    title: 'Our Story',
                    path: '/our-story'),
                _DrawerItem(
                    icon: Icons.contact_support_outlined,
                    title: 'Contact Us',
                    path: '/contact'),
                _DrawerItem(
                    icon: Icons.quiz_outlined, title: 'FAQ', path: '/faq'),
                Divider(),
                _DrawerItem(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy',
                    path: '/privacy-policy'),
                _DrawerItem(
                    icon: Icons.gavel_outlined,
                    title: 'Terms & Conditions',
                    path: '/terms'),
                _DrawerItem(
                    icon: Icons.local_shipping_outlined,
                    title: 'Shipping Policy',
                    path: '/shipping-policy'),
                _DrawerItem(
                    icon: Icons.replay,
                    title: 'Return & Refund Policy',
                    path: '/return-policy'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String path;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.path,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryDarkGreen),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.textCharcoal,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        context.go(path);
      },
    );
  }
}
