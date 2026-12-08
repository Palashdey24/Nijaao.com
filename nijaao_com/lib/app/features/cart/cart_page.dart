import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/currency_formatter.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';
import 'package:nijaao_com/app/providers/cart_provider.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartNotifierProvider);
    final subtotal = ref.watch(cartSubtotalProvider);
    final deliveryFee = ref.watch(cartDeliveryFeeProvider);
    final grandTotal = ref.watch(cartGrandTotalProvider);
    final isDesktop = ResponsiveHelper.isDesktop(context);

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
                    'Shopping Cart',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'আপনার নির্বাচন করা পণ্যের তালিকা',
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
              child: cartItems.isEmpty
                  ? Container(
                      padding: const EdgeInsets.all(64),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.shopping_bag_outlined,
                            size: 80,
                            color: AppColors.textMutedGreyGreen,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Your shopping cart is currently empty.',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryDarkGreen,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Explore our pure wood-pressed oils, spices, and honey.',
                            style: TextStyle(color: AppColors.textMutedGreyGreen),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryDarkGreen,
                              foregroundColor: AppColors.textWhite,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 28, vertical: 16),
                            ),
                            onPressed: () => context.go('/shop'),
                            icon: const Icon(Icons.storefront),
                            label: const Text('Start Shopping'),
                          ),
                        ],
                      ),
                    )
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        if (isDesktop) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 7,
                                child: _buildCartItemsList(context, ref, cartItems),
                              ),
                              const SizedBox(width: 32),
                              Expanded(
                                flex: 4,
                                child: _buildOrderSummary(
                                  context,
                                  ref,
                                  subtotal,
                                  deliveryFee,
                                  grandTotal,
                                ),
                              ),
                            ],
                          );
                        } else {
                          return Column(
                            children: [
                              _buildCartItemsList(context, ref, cartItems),
                              const SizedBox(height: 32),
                              _buildOrderSummary(
                                context,
                                ref,
                                subtotal,
                                deliveryFee,
                                grandTotal,
                              ),
                            ],
                          );
                        }
                      },
                    ),
            ),

            const FooterSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildCartItemsList(
      BuildContext context, WidgetRef ref, List<dynamic> cartItems) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Selected Items (${cartItems.length})',
              style: const TextStyle(
                fontFamily: 'Playfair Display',
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDarkGreen,
              ),
            ),
            TextButton.icon(
              onPressed: () {
                ref.read(cartNotifierProvider.notifier).clearCart();
              },
              icon: const Icon(Icons.delete_sweep, color: AppColors.saleRed, size: 18),
              label: const Text('Clear Cart', style: TextStyle(color: AppColors.saleRed)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cartItems.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = cartItems[index];
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Center(
                      child: Image.asset(
                        item.product.images.isNotEmpty
                            ? item.product.images.first
                            : 'assets/product/1000055475-removebg-preview.png',
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.shopping_bag,
                          color: AppColors.secondaryNaturalGreen,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.product.name,
                          style: const TextStyle(
                            fontFamily: 'Playfair Display',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textCharcoal,
                          ),
                        ),
                        if (item.selectedVariant != null)
                          Text(
                            'Variant: ${item.selectedVariant!.weightOrVolume}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textMutedGreyGreen,
                            ),
                          ),
                        const SizedBox(height: 4),
                        Text(
                          CurrencyFormatter.formatWithSymbol(item.unitPrice),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDarkGreen,
                          ),
                        ),
                      ],
                    ),
                  ),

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
                              icon: const Icon(Icons.remove, size: 16),
                              onPressed: () {
                                ref
                                    .read(cartNotifierProvider.notifier)
                                    .updateQuantity(item.id, item.quantity - 1);
                              },
                            ),
                            Text(
                              '${item.quantity}',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add, size: 16),
                              onPressed: () {
                                ref
                                    .read(cartNotifierProvider.notifier)
                                    .updateQuantity(item.id, item.quantity + 1);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        icon: const Icon(Icons.close, color: AppColors.saleRed, size: 20),
                        onPressed: () {
                          ref
                              .read(cartNotifierProvider.notifier)
                              .removeFromCart(item.id);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: () => context.go('/shop'),
          icon: const Icon(Icons.arrow_back),
          label: const Text('Continue Shopping'),
        ),
      ],
    );
  }

  Widget _buildOrderSummary(
    BuildContext context,
    WidgetRef ref,
    double subtotal,
    double deliveryFee,
    double grandTotal,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDarkGreen.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Summary',
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkGreen,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Subtotal:', style: TextStyle(fontSize: 15)),
              Text(
                CurrencyFormatter.formatWithSymbol(subtotal),
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Delivery Fee:', style: TextStyle(fontSize: 15)),
              Text(
                deliveryFee == 0
                    ? 'FREE'
                    : CurrencyFormatter.formatWithSymbol(deliveryFee),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: deliveryFee == 0 ? AppColors.stockGreen : AppColors.textCharcoal,
                ),
              ),
            ],
          ),
          if (subtotal < AppConstants.freeDeliveryThreshold) ...[
            const SizedBox(height: 8),
            Text(
              'Add ${CurrencyFormatter.formatWithSymbol(AppConstants.freeDeliveryThreshold - subtotal)} more for FREE delivery!',
              style: const TextStyle(fontSize: 11, color: AppColors.warmGoldAccent, fontWeight: FontWeight.w600),
            ),
          ],
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Amount:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                CurrencyFormatter.formatWithSymbol(grandTotal),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDarkGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryDarkGreen,
                foregroundColor: AppColors.textWhite,
                padding: const EdgeInsets.symmetric(vertical: 18),
              ),
              onPressed: () => context.push('/checkout'),
              icon: const Icon(Icons.payment),
              label: const Text(
                'Proceed To Checkout',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
