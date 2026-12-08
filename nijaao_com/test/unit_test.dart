import 'package:flutter_test/flutter_test.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:nijaao_com/app/models/cart_item_model.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';

void main() {
  group('Nijaao Business Logic Unit Tests', () {
    final testProduct = ProductModel(
      id: 'test_oil',
      name: 'Wood-Pressed Mustard Oil',
      nameBengali: 'সরষের তেল',
      slug: 'mustard-oil',
      description: 'Test description',
      descriptionBengali: 'বর্ণনা',
      categoryId: 'cat_oils',
      categoryName: 'Wood-Pressed Oils',
      images: const ['assets/product/1000055475-removebg-preview.png'],
      price: 320.0,
      compareAtPrice: 360.0,
      variants: const [],
      createdAt: DateTime.now(),
    );

    test('Product discount calculation works correctly', () {
      expect(testProduct.isOnSale, isTrue);
      expect(testProduct.discountPercentage, equals(11));
    });

    test('Cart item total calculation', () {
      final item = CartItemModel(
        id: 'cart_1',
        product: testProduct,
        quantity: 3,
      );

      expect(item.unitPrice, equals(320.0));
      expect(item.totalPrice, equals(960.0));
    });

    test('Free shipping threshold logic', () {
      const subtotalAbove = 1200.0;
      const subtotalBelow = 800.0;

      final feeAbove = subtotalAbove >= AppConstants.freeDeliveryThreshold
          ? 0.0
          : AppConstants.standardDeliveryFee;
      final feeBelow = subtotalBelow >= AppConstants.freeDeliveryThreshold
          ? 0.0
          : AppConstants.standardDeliveryFee;

      expect(feeAbove, equals(0.0));
      expect(feeBelow, equals(60.0));
    });
  });
}
