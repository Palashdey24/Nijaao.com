import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';
import 'package:nijaao_com/app/models/cart_item_model.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:nijaao_com/app/providers/product_provider.dart';
import 'package:nijaao_com/app/repositories/cart_repository.dart';

final cartRepositoryProvider =
    Provider<CartRepository>((ref) => CartRepository());

class CartNotifier extends StateNotifier<List<CartItemModel>> {
  final CartRepository _repository;
  final Ref _ref;

  CartNotifier(this._repository, this._ref) : super([]) {
    _initCart();
  }

  Future<void> _initCart() async {
    final products = await _ref.read(allProductsProvider.future);
    state = await _repository.loadCart(products);
  }

  Future<void> addToCart(ProductModel product,
      {ProductVariant? variant, int quantity = 1}) async {
    final existingIndex = state.indexWhere((item) =>
        item.product.id == product.id &&
        item.selectedVariant?.id == variant?.id);

    if (existingIndex >= 0) {
      final existingItem = state[existingIndex];
      final updatedItem = existingItem.copyWith(
        quantity: existingItem.quantity + quantity,
      );
      final newList = List<CartItemModel>.from(state);
      newList[existingIndex] = updatedItem;
      state = newList;
    } else {
      final newItem = CartItemModel(
        id: '${product.id}_${variant?.id ?? 'default'}_${DateTime.now().millisecondsSinceEpoch}',
        product: product,
        selectedVariant: variant ??
            (product.variants.isNotEmpty ? product.variants.first : null),
        quantity: quantity,
      );
      state = [...state, newItem];
    }
    await _repository.saveCart(state);
  }

  Future<void> updateQuantity(String itemId, int newQuantity) async {
    if (newQuantity <= 0) {
      await removeFromCart(itemId);
      return;
    }
    state = state.map((item) {
      if (item.id == itemId) {
        return item.copyWith(quantity: newQuantity);
      }
      return item;
    }).toList();
    await _repository.saveCart(state);
  }

  Future<void> removeFromCart(String itemId) async {
    state = state.where((item) => item.id != itemId).toList();
    await _repository.saveCart(state);
  }

  Future<void> clearCart() async {
    state = [];
    await _repository.saveCart(state);
  }

  double get subtotal => state.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get deliveryFee =>
      subtotal == 0 || subtotal >= AppConstants.freeDeliveryThreshold
          ? 0.0
          : AppConstants.standardDeliveryFee;

  double get grandTotal => subtotal + deliveryFee;

  int get totalItemCount => state.fold(0, (sum, item) => sum + item.quantity);
}

final cartNotifierProvider =
    StateNotifierProvider<CartNotifier, List<CartItemModel>>((ref) {
  return CartNotifier(ref.watch(cartRepositoryProvider), ref);
});

final cartSubtotalProvider = Provider<double>((ref) {
  final items = ref.watch(cartNotifierProvider);
  return items.fold(0.0, (sum, item) => sum + item.totalPrice);
});

final cartDeliveryFeeProvider = Provider<double>((ref) {
  final subtotal = ref.watch(cartSubtotalProvider);
  if (subtotal == 0 || subtotal >= AppConstants.freeDeliveryThreshold) {
    return 0.0;
  }
  return AppConstants.standardDeliveryFee;
});

final cartGrandTotalProvider = Provider<double>((ref) {
  final subtotal = ref.watch(cartSubtotalProvider);
  final fee = ref.watch(cartDeliveryFeeProvider);
  return subtotal + fee;
});

final cartItemCountProvider = Provider<int>((ref) {
  final items = ref.watch(cartNotifierProvider);
  return items.fold(0, (sum, item) => sum + item.quantity);
});
