import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/providers/auth_provider.dart';

class AccountPage extends ConsumerWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).value;

    return Scaffold(
      drawer: const MobileNavigationDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AnnouncementBar(),
            const HeaderNavigation(),
            Container(
              width: double.infinity,
              color: AppColors.primaryDarkGreen,
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.contentPadding(context),
                vertical: 32,
              ),
              child: const Column(
                children: [
                  Text(
                    'My Account',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'আপনার প্রোফাইল ও অর্ডার তথ্য',
                    style: TextStyle(
                      fontFamily: 'Hind Siliguri',
                      fontSize: 15,
                      color: AppColors.goldLight,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.contentPadding(context),
                vertical: 40,
              ),
              child: user == null
                  ? Container(
                      padding: const EdgeInsets.all(48),
                      child: Column(
                        children: [
                          const Text('Please sign in to view your account.'),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => context.push('/login'),
                            child: const Text('Sign In'),
                          ),
                        ],
                      ),
                    )
                  : Container(
                      constraints: const BoxConstraints(maxWidth: 800),
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceWhite,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 36,
                                backgroundColor: AppColors.primaryDarkGreen,
                                child: Icon(Icons.person,
                                    size: 40, color: AppColors.warmGoldAccent),
                              ),
                              const SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.displayName.isNotEmpty
                                        ? user.displayName
                                        : 'Valued Customer',
                                    style: const TextStyle(
                                      fontFamily: 'Playfair Display',
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryDarkGreen,
                                    ),
                                  ),
                                  Text(
                                    user.email,
                                    style: const TextStyle(
                                        color: AppColors.textMutedGreyGreen),
                                  ),
                                  if (user.phoneNumber.isNotEmpty)
                                    Text(
                                      'Phone: ${user.phoneNumber}',
                                      style: const TextStyle(
                                          color: AppColors.textMutedGreyGreen),
                                    ),
                                ],
                              ),
                            ],
                          ),
                          const Divider(height: 48),
                          ListTile(
                            leading: const Icon(Icons.shopping_basket,
                                color: AppColors.primaryDarkGreen),
                            title: const Text('My Orders',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle:
                                const Text('Track and view order history'),
                            trailing:
                                const Icon(Icons.arrow_forward_ios, size: 16),
                            onTap: () => context.push('/account/orders'),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.favorite,
                                color: AppColors.saleRed),
                            title: const Text('My Wishlist',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle:
                                const Text('Saved items for later purchase'),
                            trailing:
                                const Icon(Icons.arrow_forward_ios, size: 16),
                            onTap: () => context.push('/wishlist'),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.logout,
                                color: AppColors.errorRed),
                            title: const Text('Sign Out',
                                style: TextStyle(
                                    color: AppColors.errorRed,
                                    fontWeight: FontWeight.bold)),
                            onTap: () {
                              ref.read(authNotifierProvider.notifier).signOut();
                              context.go('/');
                            },
                          ),
                        ],
                      ),
                    ),
            ),
            const FooterSection(),
          ],
        ),
      ),
    );
  }
}
