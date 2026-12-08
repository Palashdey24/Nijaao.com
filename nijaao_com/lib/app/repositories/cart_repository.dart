import 'dart:convert';

import 'package:nijaao_com/app/models/cart_item_model.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartRepository {
  static const String _cartKey = 'nijaao_cart_items';

  Future<List<CartItemModel>> loadCart(List<ProductModel> allProducts) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonString = prefs.getString(_cartKey);
      if (jsonString == null || jsonString.isEmpty) return [];

      final List<dynamic> decodedList = json.decode(jsonString);
      final List<CartItemModel> items = [];

      for (var itemMap in decodedList) {
        final productId = itemMap['productId'];
        final ProductModel? product =
            allProducts.cast<ProductModel?>().firstWhere(
                  (p) => p?.id == productId,
                  orElse: () => null,
                );
        if (product != null) {
          ProductVariant? selectedVariant;
          final variantId = itemMap['variantId'];
          if (variantId != null && product.variants.isNotEmpty) {
            selectedVariant = product.variants.firstWhere(
              (v) => v.id == variantId,
              orElse: () => product.variants.first,
            );
          }

          items.add(
            CartItemModel(
              id: itemMap['id'] ??
                  DateTime.now().millisecondsSinceEpoch.toString(),
              product: product,
              selectedVariant: selectedVariant,
              quantity: itemMap['quantity'] ?? 1,
            ),
          );
        }
      }
      return items;
    } catch (_) {
      return [];
    }
  }

  Future<void> saveCart(List<CartItemModel> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<Map<String, dynamic>> listMap =
          items.map((i) => i.toMap()).toList();
      await prefs.setString(_cartKey, json.encode(listMap));
    } catch (_) {}
  }
}
