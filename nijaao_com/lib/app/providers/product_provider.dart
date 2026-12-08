import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:nijaao_com/app/models/category_model.dart';
import 'package:nijaao_com/app/repositories/product_repository.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) => ProductRepository());

final categoriesProvider = FutureProvider<List<CategoryModel>>((ref) async {
  final repo = ref.watch(productRepositoryProvider);
  return await repo.getCategories();
});

final allProductsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final repo = ref.watch(productRepositoryProvider);
  return await repo.getProducts();
});

final featuredProductsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final repo = ref.watch(productRepositoryProvider);
  return await repo.getProducts(isFeatured: true);
});

final customerFavouritesProvider = FutureProvider<List<ProductModel>>((ref) async {
  final repo = ref.watch(productRepositoryProvider);
  return await repo.getProducts(isCustomerFavourite: true);
});

final productDetailProvider =
    FutureProvider.family<ProductModel?, String>((ref, id) async {
  final repo = ref.watch(productRepositoryProvider);
  return await repo.getProductById(id);
});

final selectedCategoryFilterProvider = StateProvider<String?>((ref) => null);
final selectedSortProvider = StateProvider<String>((ref) => 'newest');

final filteredProductsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final repo = ref.watch(productRepositoryProvider);
  final categoryId = ref.watch(selectedCategoryFilterProvider);
  final sortBy = ref.watch(selectedSortProvider);

  return await repo.getProducts(
    categoryId: categoryId,
    sortBy: sortBy,
  );
});
