import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/currency_formatter.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/providers/order_provider.dart';

class OrderDetailPage extends ConsumerWidget {
  final String orderId;

  const OrderDetailPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderAsync = ref.watch(orderDetailProvider(orderId));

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
              child: Column(
                children: [
                  Text(
                    'Order Details: #$orderId',
                    style: const TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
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
              child: Container(
                constraints: const BoxConstraints(maxWidth: 700),
                child: orderAsync.when(
                  data: (order) {
                    if (order == null) {
                      return const Center(child: Text('Order not found.'));
                    }
                    final dateStr = DateFormat('dd MMMM yyyy, hh:mm a')
                        .format(order.createdAt);

                    return Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceWhite,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Status: ${order.orderStatus}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16)),
                              Text('Placed on: $dateStr',
                                  style: const TextStyle(
                                      color: AppColors.textMutedGreyGreen,
                                      fontSize: 12)),
                            ],
                          ),
                          const Divider(height: 32),
                          const Text('Customer & Shipping Details',
                              style: TextStyle(
                                  fontFamily: 'Playfair Display',
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text('Name: ${order.customerDetails.name}'),
                          Text('Phone: ${order.customerDetails.phone}'),
                          Text('Email: ${order.customerDetails.email}'),
                          Text(
                              'Address: ${order.customerDetails.address}, ${order.customerDetails.district}'),
                          Text(
                              'Payment Method: ${order.paymentMethod} (${order.paymentStatus})'),
                          const Divider(height: 32),
                          const Text('Ordered Products',
                              style: TextStyle(
                                  fontFamily: 'Playfair Display',
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: order.items.length,
                            separatorBuilder: (_, __) => const Divider(),
                            itemBuilder: (context, index) {
                              final item = order.items[index];
                              return Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(item.productName,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold)),
                                        if (item.variantName != null)
                                          Text(item.variantName!,
                                              style: const TextStyle(
                                                  fontSize: 12,
                                                  color: AppColors
                                                      .textMutedGreyGreen)),
                                        Text(
                                            'Qty: ${item.quantity} x ${CurrencyFormatter.formatWithSymbol(item.unitPrice)}'),
                                      ],
                                    ),
                                  ),
                                  Text(
                                      CurrencyFormatter.formatWithSymbol(
                                          item.totalPrice),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              );
                            },
                          ),
                          const Divider(height: 32),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Subtotal:'),
                              Text(CurrencyFormatter.formatWithSymbol(
                                  order.subtotal)),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Delivery Fee:'),
                              Text(CurrencyFormatter.formatWithSymbol(
                                  order.deliveryFee)),
                            ],
                          ),
                          const Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Total:',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              Text(
                                CurrencyFormatter.formatWithSymbol(order.total),
                                style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryDarkGreen),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryDarkGreen),
                            onPressed: () => context.go('/account/orders'),
                            icon: const Icon(Icons.arrow_back),
                            label: const Text('Back to My Orders'),
                          ),
                        ],
                      ),
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, _) => Center(child: Text('Error: $err')),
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
