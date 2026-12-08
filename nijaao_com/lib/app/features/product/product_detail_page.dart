import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/currency_formatter.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/product/widgets/product_card.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:nijaao_com/app/providers/cart_provider.dart';
import 'package:nijaao_com/app/providers/product_provider.dart';
import 'package:nijaao_com/app/providers/wishlist_provider.dart';

class ProductDetailPage extends ConsumerStatefulWidget {
  final String productId;

  const ProductDetailPage({super.key, required this.productId});

  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends ConsumerState<ProductDetailPage> {
  int _selectedImageIndex = 0;
  ProductVariant? _selectedVariant;
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final productAsync = ref.watch(productDetailProvider(widget.productId));
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Scaffold(
      drawer: const MobileNavigationDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AnnouncementBar(),
            const HeaderNavigation(),
            productAsync.when(
              data: (product) {
                if (product == null) {
                  return Container(
                    padding: const EdgeInsets.all(64),
                    child: Column(
                      children: [
                        const Icon(Icons.error_outline,
                            size: 64, color: AppColors.errorRed),
                        const SizedBox(height: 16),
                        const Text('Product not found'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => context.go('/shop'),
                          child: const Text('Back to Shop'),
                        ),
                      ],
                    ),
                  );
                }

                _selectedVariant ??=
                    product.variants.isNotEmpty ? product.variants.first : null;

                final currentPrice = _selectedVariant?.price ?? product.price;
                final comparePrice =
                    _selectedVariant?.compareAtPrice ?? product.compareAtPrice;
                final isWishlisted =
                    ref.watch(wishlistNotifierProvider).contains(product.id);

                return Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveHelper.contentPadding(context),
                    vertical: 36,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () => context.go('/'),
                            child: const Text('Home',
                                style: TextStyle(color: AppColors.textLight)),
                          ),
                          const Text(' / ',
                              style: TextStyle(color: AppColors.textLight)),
                          InkWell(
                            onTap: () => context.go('/shop'),
                            child: const Text('Shop',
                                style: TextStyle(color: AppColors.textLight)),
                          ),
                          const Text(' / ',
                              style: TextStyle(color: AppColors.textLight)),
                          Text(
                            product.name,
                            style: const TextStyle(
                              color: AppColors.primaryDarkGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          if (isDesktop) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: _buildGallery(product),
                                ),
                                const SizedBox(width: 48),
                                Expanded(
                                  flex: 6,
                                  child: _buildProductInfo(
                                    context,
                                    product,
                                    currentPrice,
                                    comparePrice,
                                    isWishlisted,
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return Column(
                              children: [
                                _buildGallery(product),
                                const SizedBox(height: 32),
                                _buildProductInfo(
                                  context,
                                  product,
                                  currentPrice,
                                  comparePrice,
                                  isWishlisted,
                                ),
                              ],
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 64),
                      _buildRelatedProducts(context, product),
                    ],
                  ),
                );
              },
              loading: () => Container(
                padding: EdgeInsets.all(64),
                child: Center(
                  child: CircularProgressIndicator(
                      color: AppColors.primaryDarkGreen),
                ),
              ),
              error: (err, _) => Center(child: Text('Error: $err')),
            ),
            const FooterSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildGallery(ProductModel product) {
    final images = product.images.isNotEmpty
        ? product.images
        : ['assets/product/1000055475-removebg-preview.png'];

    return Column(
      children: [
        Container(
          height: 380,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderLight),
          ),
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Image.asset(
              images[_selectedImageIndex],
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.shopping_bag_outlined,
                size: 80,
                color: AppColors.secondaryNaturalGreen,
              ),
            ),
          ),
        ),
        if (images.length > 1) ...[
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(images.length, (index) {
              final isSelected = index == _selectedImageIndex;
              return GestureDetector(
                onTap: () => setState(() => _selectedImageIndex = index),
                child: Container(
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primaryDarkGreen
                          : AppColors.borderLight,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  height: 64,
                  width: 64,
                  child: Image.asset(images[index], fit: BoxFit.contain),
                ),
              );
            }),
          ),
        ],
      ],
    );
  }

  Widget _buildProductInfo(
    BuildContext context,
    ProductModel product,
    double currentPrice,
    double? comparePrice,
    bool isWishlisted,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.categoryName.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.secondaryNaturalGreen,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          product.name,
          style: const TextStyle(
            fontFamily: 'Playfair Display',
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.textCharcoal,
          ),
        ),
        Text(
          product.nameBengali,
          style: const TextStyle(
            fontFamily: 'Hind Siliguri',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.secondaryNaturalGreen,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Row(
              children: List.generate(
                5,
                (i) => Icon(
                  i < product.rating.floor() ? Icons.star : Icons.star_half,
                  color: AppColors.warmGoldAccent,
                  size: 18,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${product.rating} (${product.reviewCount} customer reviews)',
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textMutedGreyGreen,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: (product.stockQuantity > 0
                        ? AppColors.stockGreen
                        : AppColors.errorRed)
                    .withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                product.stockQuantity > 0 ? 'In Stock' : 'Out of Stock',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: product.stockQuantity > 0
                      ? AppColors.stockGreen
                      : AppColors.errorRed,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              CurrencyFormatter.formatWithSymbol(currentPrice),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDarkGreen,
              ),
            ),
            if (comparePrice != null && comparePrice > currentPrice) ...[
              const SizedBox(width: 16),
              Text(
                CurrencyFormatter.formatWithSymbol(comparePrice),
                style: const TextStyle(
                  fontSize: 20,
                  color: AppColors.textLight,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.saleRed,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '-${product.discountPercentage}% OFF',
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 20),
        Text(
          product.description,
          style: const TextStyle(
            fontSize: 15,
            height: 1.6,
            color: AppColors.textCharcoal,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          product.descriptionBengali,
          style: const TextStyle(
            fontFamily: 'Hind Siliguri',
            fontSize: 15,
            height: 1.6,
            color: AppColors.textMutedGreyGreen,
          ),
        ),
        const SizedBox(height: 24),
        if (product.variants.isNotEmpty) ...[
          const Text(
            'Select Size / Variant:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkGreen,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            children: product.variants.map((v) {
              final isSelected = _selectedVariant?.id == v.id;
              return ChoiceChip(
                label: Text(
                    '${v.weightOrVolume} (${CurrencyFormatter.formatWithSymbol(v.price)})'),
                selected: isSelected,
                selectedColor: AppColors.primaryDarkGreen,
                labelStyle: TextStyle(
                  color: isSelected
                      ? AppColors.textWhite
                      : AppColors.primaryDarkGreen,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                onSelected: (selected) {
                  if (selected) {
                    setState(() => _selectedVariant = v);
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
        ],
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderLight),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove, size: 18),
                    onPressed: _quantity > 1
                        ? () => setState(() => _quantity--)
                        : null,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      '$_quantity',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, size: 18),
                    onPressed: () => setState(() => _quantity++),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDarkGreen,
                  foregroundColor: AppColors.textWhite,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text(
                  'Add To Cart',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  ref.read(cartNotifierProvider.notifier).addToCart(
                        product,
                        variant: _selectedVariant,
                        quantity: _quantity,
                      );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          'Added $_quantity x ${product.name} to your shopping cart!'),
                      backgroundColor: AppColors.primaryDarkGreen,
                      action: SnackBarAction(
                        label: 'VIEW CART',
                        textColor: AppColors.warmGoldAccent,
                        onPressed: () => context.push('/cart'),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            IconButton.outlined(
              style: IconButton.styleFrom(
                side: const BorderSide(color: AppColors.primaryDarkGreen),
                padding: const EdgeInsets.all(16),
              ),
              icon: Icon(
                isWishlisted ? Icons.favorite : Icons.favorite_border,
                color: isWishlisted
                    ? AppColors.saleRed
                    : AppColors.primaryDarkGreen,
              ),
              onPressed: () {
                ref
                    .read(wishlistNotifierProvider.notifier)
                    .toggleWishlist(product.id);
              },
            ),
          ],
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: const Column(
            children: [
              Row(
                children: [
                  Icon(Icons.local_shipping_outlined,
                      color: AppColors.secondaryNaturalGreen),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Fast Home Delivery across Bangladesh (2-4 working days)',
                      style:
                          TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              Divider(height: 24),
              Row(
                children: [
                  Icon(Icons.verified_outlined,
                      color: AppColors.secondaryNaturalGreen),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '100% Quality & Satisfaction Guarantee on All Products',
                      style:
                          TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRelatedProducts(BuildContext context, ProductModel product) {
    final allProductsAsync = ref.watch(allProductsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'You May Also Like',
          style: TextStyle(
            fontFamily: 'Playfair Display',
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDarkGreen,
          ),
        ),
        const SizedBox(height: 20),
        allProductsAsync.when(
          data: (products) {
            final related = products
                .where((p) =>
                    p.id != product.id && p.categoryId == product.categoryId)
                .take(4)
                .toList();

            if (related.isEmpty) {
              return const SizedBox.shrink();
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
              itemCount: related.length,
              itemBuilder: (context, index) {
                return ProductCard(product: related[index]);
              },
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
        ),
      ],
    );
  }
}
