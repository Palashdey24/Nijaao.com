import 'package:shared_preferences/shared_preferences.dart';

class WishlistRepository {
  static const String _wishlistKey = 'nijaao_wishlist_ids';

  Future<Set<String>> loadWishlistProductIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String>? ids = prefs.getStringList(_wishlistKey);
      return ids?.toSet() ?? {};
    } catch (_) {
      return {};
    }
  }

  Future<void> saveWishlistProductIds(Set<String> productIds) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_wishlistKey, productIds.toList());
    } catch (_) {}
  }
}
