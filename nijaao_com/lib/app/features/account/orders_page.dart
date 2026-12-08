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

class OrdersPage extends ConsumerWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(userOrdersProvider);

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
                    'Order History',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'আপনার পূর্বের সকল অর্ডারের তালিকা',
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
              child: Container(
                constraints: const BoxConstraints(maxWidth: 800),
                child: ordersAsync.when(
                  data: (orders) {
                    if (orders.isEmpty) {
                      return Container(
                        padding: const EdgeInsets.all(48),
                        child: Column(
                          children: [
                            const Icon(Icons.history,
                                size: 64, color: AppColors.textMutedGreyGreen),
                            const SizedBox(height: 16),
                            const Text('No previous orders found.'),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryDarkGreen),
                              onPressed: () => context.go('/shop'),
                              child: const Text('Shop Products Now'),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: orders.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final order = orders[index];
                        final dateStr = DateFormat('dd MMM yyyy, hh:mm a')
                            .format(order.createdAt);

                        return Card(
                          elevation: 1,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Order #${order.id}',
                                      style: const TextStyle(
                                        fontFamily: 'Playfair Display',
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primaryDarkGreen,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: AppColors.warmGoldAccent
                                            .withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(
                                            color: AppColors.warmGoldAccent),
                                      ),
                                      child: Text(
                                        order.orderStatus,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                          color: AppColors.primaryDarkGreen,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text('Date: $dateStr',
                                    style: const TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textMutedGreyGreen)),
                                Text(
                                    'Recipient: ${order.customerDetails.name} (${order.customerDetails.phone})',
                                    style: const TextStyle(fontSize: 13)),
                                Text('Items: ${order.items.length} product(s)'),
                                const Divider(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Total: ${CurrencyFormatter.formatWithSymbol(order.total)}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primaryDarkGreen,
                                      ),
                                    ),
                                    TextButton.icon(
                                      onPressed: () => context
                                          .push('/account/orders/${order.id}'),
                                      icon: const Icon(Icons.receipt_long,
                                          size: 16),
                                      label: const Text('View Details'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  loading: () => const Center(
                      child: CircularProgressIndicator(
                          color: AppColors.primaryDarkGreen)),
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
