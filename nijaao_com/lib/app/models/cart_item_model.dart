import 'product_model.dart';

class CartItemModel {
  final String id;
  final ProductModel product;
  final ProductVariant? selectedVariant;
  final int quantity;

  const CartItemModel({
    required this.id,
    required this.product,
    this.selectedVariant,
    required this.quantity,
  });

  double get unitPrice => selectedVariant?.price ?? product.price;

  double get totalPrice => unitPrice * quantity;

  CartItemModel copyWith({
    int? quantity,
    ProductVariant? selectedVariant,
  }) {
    return CartItemModel(
      id: id,
      product: product,
      selectedVariant: selectedVariant ?? this.selectedVariant,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': product.id,
      'productName': product.name,
      'productImage': product.images.isNotEmpty ? product.images.first : '',
      'variantId': selectedVariant?.id,
      'variantName': selectedVariant?.weightOrVolume,
      'price': unitPrice,
      'quantity': quantity,
    };
  }
}
