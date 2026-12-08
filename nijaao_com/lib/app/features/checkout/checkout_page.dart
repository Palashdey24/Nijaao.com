import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/currency_formatter.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/models/order_model.dart';
import 'package:nijaao_com/app/providers/cart_provider.dart';
import 'package:nijaao_com/app/providers/order_provider.dart';
import 'package:nijaao_com/app/providers/auth_provider.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';

class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({super.key});

  @override
  ConsumerState<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends ConsumerState<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedDistrict = 'Chattogram / পটিয়া';
  String _paymentMethod = 'Cash on Delivery';
  bool _isSubmitting = false;

  final List<String> _districts = [
    'Chattogram / পটিয়া',
    'Dhaka City',
    'Dhaka Suburbs',
    'Sylhet',
    'Rajshahi',
    'Khulna',
    'Barishal',
    'Rangpur',
    'Mymensingh',
    'Other District'
  ];

  @override
  void initState() {
    super.initState();
    final user = ref.read(authStateProvider).value;
    if (user != null) {
      _nameController.text = user.displayName;
      _emailController.text = user.email;
      _phoneController.text = user.phoneNumber;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _handlePlaceOrder() async {
    if (!_formKey.currentState!.validate()) return;
    if (_isSubmitting) return;

    setState(() => _isSubmitting = true);

    final cartItems = ref.read(cartNotifierProvider);
    final subtotal = ref.read(cartSubtotalProvider);
    final deliveryFee = ref.read(cartDeliveryFeeProvider);
    final grandTotal = ref.read(cartGrandTotalProvider);
    final user = ref.read(authStateProvider).value;

    final customerDetails = OrderCustomerDetails(
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      address: _addressController.text.trim(),
      district: _selectedDistrict,
      deliveryNotes: _notesController.text.trim(),
    );

    final orderItems = cartItems
        .map((item) => OrderItemModel(
              productId: item.product.id,
              productName: item.product.name,
              productImage: item.product.images.isNotEmpty
                  ? item.product.images.first
                  : '',
              variantName: item.selectedVariant?.weightOrVolume,
              unitPrice: item.unitPrice,
              quantity: item.quantity,
              totalPrice: item.totalPrice,
            ))
        .toList();

    final order = OrderModel(
      id: '',
      userId: user?.uid,
      customerDetails: customerDetails,
      items: orderItems,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      total: grandTotal,
      paymentMethod: _paymentMethod,
      paymentStatus: _paymentMethod == 'Cash on Delivery' ? 'Pending' : 'Paid',
      orderStatus: 'Pending',
      createdAt: DateTime.now(),
    );

    final orderRepo = ref.read(orderRepositoryProvider);
    final createdOrder = await orderRepo.createOrder(order);

    await ref.read(cartNotifierProvider.notifier).clearCart();

    setState(() => _isSubmitting = false);

    if (mounted) {
      context.go('/order-success/${createdOrder.id}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartItems = ref.watch(cartNotifierProvider);
    final subtotal = ref.watch(cartSubtotalProvider);
    final deliveryFee = ref.watch(cartDeliveryFeeProvider);
    final grandTotal = ref.watch(cartGrandTotalProvider);
    final isDesktop = ResponsiveHelper.isDesktop(context);

    if (cartItems.isEmpty && !_isSubmitting) {
      return Scaffold(
        drawer: const MobileNavigationDrawer(),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const AnnouncementBar(),
              const HeaderNavigation(),
              Container(
                padding: const EdgeInsets.all(64),
                child: Column(
                  children: [
                    const Icon(Icons.shopping_cart_outlined, size: 64, color: AppColors.textMutedGreyGreen),
                    const SizedBox(height: 16),
                    const Text('Your cart is empty. Please add items before checking out.'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.go('/shop'),
                      child: const Text('Return to Shop'),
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
                    'Checkout & Delivery Details',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'অর্ডার চূড়ান্তকরণ ও ডেলিভারি তথ্য',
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
              child: Form(
                key: _formKey,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (isDesktop) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 7,
                            child: _buildCustomerForm(context),
                          ),
                          const SizedBox(width: 32),
                          Expanded(
                            flex: 5,
                            child: _buildOrderReviewCard(
                              context,
                              cartItems,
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
                          _buildCustomerForm(context),
                          const SizedBox(height: 32),
                          _buildOrderReviewCard(
                            context,
                            cartItems,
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
            ),

            const FooterSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerForm(BuildContext context) {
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
          const Text(
            'Shipping Information',
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkGreen,
            ),
          ),
          const SizedBox(height: 20),

          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Full Name * (নাম)',
              prefixIcon: Icon(Icons.person_outline),
            ),
            validator: (v) => v == null || v.trim().isEmpty ? 'Full name is required' : null,
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number * (মোবাইল নম্বর)',
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                  validator: (v) =>
                      v == null || v.trim().length < 11 ? 'Valid 11-digit phone required' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email Address (ইমেইল)',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            value: _selectedDistrict,
            decoration: const InputDecoration(
              labelText: 'District / Area * (জেলা/এলাকা)',
              prefixIcon: Icon(Icons.location_city_outlined),
            ),
            items: _districts
                .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _selectedDistrict = val);
            },
          ),
          const SizedBox(height: 16),

          TextFormField(
            controller: _addressController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Full Delivery Address * (সম্পূর্ণ ঠিকানা)',
              prefixIcon: Icon(Icons.home_outlined),
            ),
            validator: (v) => v == null || v.trim().isEmpty ? 'Delivery address is required' : null,
          ),
          const SizedBox(height: 16),

          TextFormField(
            controller: _notesController,
            decoration: const InputDecoration(
              labelText: 'Delivery Instructions (Optional)',
              prefixIcon: Icon(Icons.note_alt_outlined),
            ),
          ),
          const SizedBox(height: 32),

          const Text(
            'Payment Method',
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkGreen,
            ),
          ),
          const SizedBox(height: 16),

          RadioListTile<String>(
            value: 'Cash on Delivery',
            groupValue: _paymentMethod,
            activeColor: AppColors.primaryDarkGreen,
            title: const Text('Cash on Delivery (ক্যাশ অন ডেলিভারি)', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Pay with cash when your parcel is delivered to your doorstep.'),
            onChanged: (val) => setState(() => _paymentMethod = val!),
          ),

          RadioListTile<String>(
            value: 'bKash / Online Payment',
            groupValue: _paymentMethod,
            activeColor: AppColors.primaryDarkGreen,
            title: const Text('bKash / Mobile Banking / Cards', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Secure payment authorization upon confirmation.'),
            onChanged: (val) => setState(() => _paymentMethod = val!),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderReviewCard(
    BuildContext context,
    List<dynamic> cartItems,
    double subtotal,
    double deliveryFee,
    double grandTotal,
  ) {
    return Container(
      padding: const EdgeInsets.all(28),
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
            'Order Items Summary',
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkGreen,
            ),
          ),
          const SizedBox(height: 16),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: cartItems.length,
            separatorBuilder: (_, __) => const Divider(height: 16),
            itemBuilder: (context, index) {
              final item = cartItems[index];
              return Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.product.name,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        if (item.selectedVariant != null)
                          Text(
                            item.selectedVariant!.weightOrVolume,
                            style: const TextStyle(fontSize: 12, color: AppColors.textMutedGreyGreen),
                          ),
                        Text(
                          'Qty: ${item.quantity} x ${CurrencyFormatter.formatWithSymbol(item.unitPrice)}',
                          style: const TextStyle(fontSize: 12, color: AppColors.textMutedGreyGreen),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    CurrencyFormatter.formatWithSymbol(item.totalPrice),
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDarkGreen),
                  ),
                ],
              );
            },
          ),
          const Divider(height: 32),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Subtotal:'),
              Text(CurrencyFormatter.formatWithSymbol(subtotal),
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Delivery Fee:'),
              Text(
                deliveryFee == 0 ? 'FREE' : CurrencyFormatter.formatWithSymbol(deliveryFee),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: deliveryFee == 0 ? AppColors.stockGreen : AppColors.textCharcoal,
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Payable:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
              onPressed: _isSubmitting ? null : _handlePlaceOrder,
              icon: _isSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(color: AppColors.textWhite, strokeWidth: 2),
                    )
                  : const Icon(Icons.check_circle_outline),
              label: Text(
                _isSubmitting ? 'Processing Order...' : 'CONFIRM & PLACE ORDER',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
