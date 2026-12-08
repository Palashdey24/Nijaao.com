import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:nijaao_com/app/providers/product_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();
  final repo = ref.watch(productRepositoryProvider);

  if (query.isEmpty) {
    return [];
  }

  return await repo.getProducts(searchQuery: query);
});
