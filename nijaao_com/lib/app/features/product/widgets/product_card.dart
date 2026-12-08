import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/currency_formatter.dart';
import 'package:nijaao_com/app/features/product/widgets/quick_view_dialog.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:nijaao_com/app/providers/cart_provider.dart';
import 'package:nijaao_com/app/providers/wishlist_provider.dart';

class ProductCard extends ConsumerWidget {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isWishlisted =
        ref.watch(wishlistNotifierProvider).contains(product.id);
    final selectedVariant =
        product.variants.isNotEmpty ? product.variants.first : null;
    final displayPrice = selectedVariant?.price ?? product.price;
    final comparePrice =
        selectedVariant?.compareAtPrice ?? product.compareAtPrice;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDarkGreen.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => context.push('/product/${product.id}'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 180,
                      width: double.infinity,
                      color: AppColors.surfaceCard,
                      padding: const EdgeInsets.all(16),
                      child: Center(
                        child: Hero(
                          tag: 'product_img_${product.id}',
                          child: _buildProductImage(product),
                        ),
                      ),
                    ),
                    if (product.isOnSale)
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.saleRed,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '-${product.discountPercentage}% OFF',
                            style: const TextStyle(
                              color: AppColors.textWhite,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: CircleAvatar(
                        backgroundColor:
                            AppColors.surfaceWhite.withOpacity(0.9),
                        radius: 16,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          iconSize: 18,
                          icon: Icon(
                            isWishlisted
                                ? Icons.favorite
                                : Icons.favorite_border,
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
                      ),
                    ),
                    Positioned(
                      bottom: 6,
                      right: 6,
                      child: CircleAvatar(
                        backgroundColor:
                            AppColors.primaryDarkGreen.withOpacity(0.85),
                        radius: 16,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          iconSize: 16,
                          icon: const Icon(Icons.visibility_outlined,
                              color: AppColors.textWhite),
                          tooltip: 'Quick View',
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => QuickViewDialog(product: product),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.categoryName.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textMutedGreyGreen,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Playfair Display',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textCharcoal,
                          ),
                        ),
                        Text(
                          product.nameBengali,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Hind Siliguri',
                            fontSize: 12,
                            color: AppColors.secondaryNaturalGreen,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            const Icon(Icons.star,
                                size: 14, color: AppColors.warmGoldAccent),
                            const SizedBox(width: 4),
                            Text(
                              '${product.rating} (${product.reviewCount})',
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textMutedGreyGreen,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              product.stockQuantity > 0
                                  ? 'In Stock'
                                  : 'Out of Stock',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: product.stockQuantity > 0
                                    ? AppColors.stockGreen
                                    : AppColors.errorRed,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  CurrencyFormatter.formatWithSymbol(
                                      displayPrice),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryDarkGreen,
                                  ),
                                ),
                                if (comparePrice != null &&
                                    comparePrice > displayPrice)
                                  Text(
                                    CurrencyFormatter.formatWithSymbol(
                                        comparePrice),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textLight,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                              ],
                            ),
                            const Spacer(),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryDarkGreen,
                                foregroundColor: AppColors.textWhite,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              onPressed: () {
                                ref
                                    .read(cartNotifierProvider.notifier)
                                    .addToCart(
                                      product,
                                      variant: selectedVariant,
                                    );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:
                                        Text('Added ${product.name} to cart!'),
                                    duration: const Duration(seconds: 2),
                                    backgroundColor: AppColors.primaryDarkGreen,
                                    action: SnackBarAction(
                                      label: 'VIEW CART',
                                      textColor: AppColors.warmGoldAccent,
                                      onPressed: () => context.push('/cart'),
                                    ),
                                  ),
                                );
                              },
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.add_shopping_cart, size: 14),
                                  SizedBox(width: 4),
                                  Text('Add', style: TextStyle(fontSize: 12)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductImage(ProductModel product) {
    if (product.images.isNotEmpty) {
      final imgPath = product.images.first;
      if (imgPath.startsWith('http')) {
        return Image.network(
          imgPath,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(
            Icons.shopping_bag_outlined,
            size: 48,
            color: AppColors.secondaryNaturalGreen,
          ),
        );
      } else {
        return Image.asset(
          imgPath,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(
            Icons.shopping_bag_outlined,
            size: 48,
            color: AppColors.secondaryNaturalGreen,
          ),
        );
      }
    }
    return const Icon(
      Icons.shopping_bag_outlined,
      size: 48,
      color: AppColors.secondaryNaturalGreen,
    );
  }
}
