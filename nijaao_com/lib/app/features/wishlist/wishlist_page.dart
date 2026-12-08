import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/providers/wishlist_provider.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/product/widgets/product_card.dart';

class WishlistPage extends ConsumerWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlistedProductsAsync = ref.watch(wishlistedProductsProvider);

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
                    'My Wishlist',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'পছন্দের সংরক্ষিত পণ্যসমুহ',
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
              child: wishlistedProductsAsync.when(
                data: (products) {
                  if (products.isEmpty) {
                    return Container(
                      padding: const EdgeInsets.all(64),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.favorite_border,
                            size: 64,
                            color: AppColors.textMutedGreyGreen,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Your wishlist is empty.',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryDarkGreen,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text('Click the heart icon on any product to save it here.'),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryDarkGreen),
                            onPressed: () => context.go('/shop'),
                            child: const Text('Explore Products'),
                          ),
                        ],
                      ),
                    );
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: ResponsiveHelper.gridCrossAxisCount(context),
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.68,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return ProductCard(product: products[index]);
                    },
                  );
                },
                loading: () => const Center(
                  child: CircularProgressIndicator(color: AppColors.primaryDarkGreen),
                ),
                error: (err, _) => Center(child: Text('Error: $err')),
              ),
            ),

            const FooterSection(),
          ],
        ),
      ),
    );
  }
}
