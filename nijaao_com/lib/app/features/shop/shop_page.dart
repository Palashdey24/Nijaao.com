import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/providers/product_provider.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/product/widgets/product_card.dart';

class ShopPage extends ConsumerWidget {
  final String? initialCategoryId;

  const ShopPage({super.key, this.initialCategoryId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (initialCategoryId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(selectedCategoryFilterProvider.notifier).state = initialCategoryId;
      });
    }

    final categoriesAsync = ref.watch(categoriesProvider);
    final productsAsync = ref.watch(filteredProductsProvider);
    final selectedCategory = ref.watch(selectedCategoryFilterProvider);
    final selectedSort = ref.watch(selectedSortProvider);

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
                vertical: 36,
              ),
              child: const Column(
                children: [
                  Text(
                    'Nijaao Products & Store',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'আমাদের সমস্ত খাঁটি ও প্রাকৃতিক পণ্যের ক্যাটালগ',
                    style: TextStyle(
                      fontFamily: 'Hind Siliguri',
                      fontSize: 16,
                      color: AppColors.goldLight,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.contentPadding(context),
                vertical: 32,
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        categoriesAsync.when(
                          data: (categories) => Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Category: ',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryDarkGreen,
                                ),
                              ),
                              DropdownButton<String?>(
                                value: selectedCategory,
                                hint: const Text('All Categories'),
                                items: [
                                  const DropdownMenuItem<String?>(
                                    value: null,
                                    child: Text('All Categories'),
                                  ),
                                  ...categories.map((c) => DropdownMenuItem<String?>(
                                        value: c.id,
                                        child: Text(c.name),
                                      )),
                                ],
                                onChanged: (val) {
                                  ref
                                      .read(selectedCategoryFilterProvider.notifier)
                                      .state = val;
                                },
                              ),
                            ],
                          ),
                          loading: () => const SizedBox.shrink(),
                          error: (_, __) => const SizedBox.shrink(),
                        ),

                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Sort By: ',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryDarkGreen,
                              ),
                            ),
                            DropdownButton<String>(
                              value: selectedSort,
                              items: const [
                                DropdownMenuItem(value: 'newest', child: Text('Newest First')),
                                DropdownMenuItem(value: 'price_asc', child: Text('Price: Low to High')),
                                DropdownMenuItem(value: 'price_desc', child: Text('Price: High to Low')),
                                DropdownMenuItem(value: 'rating', child: Text('Highest Rated')),
                              ],
                              onChanged: (val) {
                                if (val != null) {
                                  ref.read(selectedSortProvider.notifier).state = val;
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  productsAsync.when(
                    data: (products) {
                      if (products.isEmpty) {
                        return Container(
                          padding: const EdgeInsets.all(48),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.storefront_outlined,
                                size: 64,
                                color: AppColors.textMutedGreyGreen,
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'No products found in this selection.',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryDarkGreen,
                                ),
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryDarkGreen,
                                ),
                                onPressed: () {
                                  ref
                                      .read(selectedCategoryFilterProvider.notifier)
                                      .state = null;
                                },
                                child: const Text('Clear Category Filters'),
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
                      child: Padding(
                        padding: EdgeInsets.all(48),
                        child: CircularProgressIndicator(color: AppColors.primaryDarkGreen),
                      ),
                    ),
                    error: (err, _) => Center(child: Text('Error: $err')),
                  ),
                ],
              ),
            ),
            const FooterSection(),
          ],
        ),
      ),
    );
  }
}
