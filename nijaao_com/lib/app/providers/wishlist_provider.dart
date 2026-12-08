import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/app/repositories/wishlist_repository.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:nijaao_com/app/providers/product_provider.dart';

final wishlistRepositoryProvider =
    Provider<WishlistRepository>((ref) => WishlistRepository());

class WishlistNotifier extends StateNotifier<Set<String>> {
  final WishlistRepository _repository;

  WishlistNotifier(this._repository) : super({}) {
    _initWishlist();
  }

  Future<void> _initWishlist() async {
    state = await _repository.loadWishlistProductIds();
  }

  Future<void> toggleWishlist(String productId) async {
    final newState = Set<String>.from(state);
    if (newState.contains(productId)) {
      newState.remove(productId);
    } else {
      newState.add(productId);
    }
    state = newState;
    await _repository.saveWishlistProductIds(state);
  }

  bool isWishlisted(String productId) => state.contains(productId);
}

final wishlistNotifierProvider =
    StateNotifierProvider<WishlistNotifier, Set<String>>((ref) {
  return WishlistNotifier(ref.watch(wishlistRepositoryProvider));
});

final wishlistedProductsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final ids = ref.watch(wishlistNotifierProvider);
  final allProducts = await ref.watch(allProductsProvider.future);
  return allProducts.where((p) => ids.contains(p.id)).toList();
});
