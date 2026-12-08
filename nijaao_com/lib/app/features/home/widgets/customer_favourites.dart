import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/features/product/widgets/product_card.dart';
import 'package:nijaao_com/app/providers/product_provider.dart';

class CustomerFavouritesSection extends ConsumerStatefulWidget {
  const CustomerFavouritesSection({super.key});

  @override
  ConsumerState<CustomerFavouritesSection> createState() =>
      _CustomerFavouritesSectionState();
}

class _CustomerFavouritesSectionState
    extends ConsumerState<CustomerFavouritesSection> {
  String _selectedCatId = 'all';

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(customerFavouritesProvider);
    final categoriesAsync = ref.watch(categoriesProvider);

    return Container(
      color: AppColors.surfaceWhite,
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.contentPadding(context),
        vertical: 48,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 16,
            runSpacing: 12,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Customer Favourites',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDarkGreen,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'গ্রাহকদের সর্বাধিক পছন্দনীয় পণ্য',
                    style: TextStyle(
                      fontFamily: 'Hind Siliguri',
                      fontSize: 16,
                      color: AppColors.secondaryNaturalGreen,
                    ),
                  ),
                ],
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDarkGreen,
                  foregroundColor: AppColors.textWhite,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () => context.go('/shop'),
                icon: const Icon(Icons.storefront, size: 18),
                label: const Text('View All Shop Items'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          categoriesAsync.when(
            data: (categories) => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(
                    label: const Text('All Favourites'),
                    selected: _selectedCatId == 'all',
                    selectedColor: AppColors.primaryDarkGreen,
                    labelStyle: TextStyle(
                      color: _selectedCatId == 'all'
                          ? AppColors.textWhite
                          : AppColors.primaryDarkGreen,
                      fontWeight: FontWeight.bold,
                    ),
                    onSelected: (val) {
                      setState(() => _selectedCatId = 'all');
                    },
                  ),
                  const SizedBox(width: 8),
                  ...categories.map((cat) {
                    final isSelected = _selectedCatId == cat.id;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(cat.name),
                        selected: isSelected,
                        selectedColor: AppColors.primaryDarkGreen,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? AppColors.textWhite
                              : AppColors.primaryDarkGreen,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                        onSelected: (val) {
                          setState(() => _selectedCatId = cat.id);
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 32),
          productsAsync.when(
            data: (products) {
              var filtered = products;
              if (_selectedCatId != 'all') {
                filtered = products
                    .where((p) => p.categoryId == _selectedCatId)
                    .toList();
              }
              if (filtered.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('No favourite products in this category yet.'),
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
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  return ProductCard(product: filtered[index]);
                },
              );
            },
            loading: () => const Center(
              child:
                  CircularProgressIndicator(color: AppColors.primaryDarkGreen),
            ),
            error: (err, _) => Center(child: Text('Error: $err')),
          ),
        ],
      ),
    );
  }
}
