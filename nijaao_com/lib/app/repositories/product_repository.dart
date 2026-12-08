import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/category_model.dart';
import '../models/product_model.dart';
import '../services/dummy_data.dart';
import '../services/firebase_service.dart';

class ProductRepository {
  final FirebaseFirestore? _firestore =
      FirebaseService.isInitialized ? FirebaseFirestore.instance : null;

  Future<List<CategoryModel>> getCategories() async {
    if (_firestore != null) {
      try {
        final snapshot = await _firestore!.collection('categories').get();
        if (snapshot.docs.isNotEmpty) {
          return snapshot.docs
              .map((doc) => CategoryModel.fromMap(doc.data(), doc.id))
              .toList();
        }
      } catch (_) {}
    }
    return DummyData.categories;
  }

  Future<List<ProductModel>> getProducts({
    String? categoryId,
    bool? isFeatured,
    bool? isCustomerFavourite,
    String? searchQuery,
    String? sortBy,
  }) async {
    List<ProductModel> list = [];

    if (_firestore != null) {
      try {
        Query query = _firestore!
            .collection('products')
            .where('isActive', isEqualTo: true);

        if (categoryId != null && categoryId.isNotEmpty) {
          query = query.where('categoryId', isEqualTo: categoryId);
        }
        if (isFeatured == true) {
          query = query.where('isFeatured', isEqualTo: true);
        }
        if (isCustomerFavourite == true) {
          query = query.where('isCustomerFavourite', isEqualTo: true);
        }

        final snapshot = await query.get();
        if (snapshot.docs.isNotEmpty) {
          list = snapshot.docs
              .map((doc) => ProductModel.fromMap(
                  doc.data() as Map<String, dynamic>, doc.id))
              .toList();
        }
      } catch (_) {}
    }

    if (list.isEmpty) {
      list = List.from(DummyData.products);
      if (categoryId != null && categoryId.isNotEmpty) {
        list = list.where((p) => p.categoryId == categoryId).toList();
      }
      if (isFeatured == true) {
        list = list.where((p) => p.isFeatured).toList();
      }
      if (isCustomerFavourite == true) {
        list = list.where((p) => p.isCustomerFavourite).toList();
      }
    }

    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final queryLower = searchQuery.trim().toLowerCase();
      list = list.where((p) {
        return p.name.toLowerCase().contains(queryLower) ||
            p.nameBengali.contains(queryLower) ||
            p.categoryName.toLowerCase().contains(queryLower) ||
            p.description.toLowerCase().contains(queryLower);
      }).toList();
    }

    if (sortBy != null) {
      switch (sortBy) {
        case 'price_asc':
          list.sort((a, b) => a.price.compareTo(b.price));
          break;
        case 'price_desc':
          list.sort((a, b) => b.price.compareTo(a.price));
          break;
        case 'rating':
          list.sort((a, b) => b.rating.compareTo(a.rating));
          break;
        case 'newest':
        default:
          list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          break;
      }
    }

    return list;
  }

  Future<ProductModel?> getProductById(String id) async {
    if (_firestore != null) {
      try {
        final doc = await _firestore!.collection('products').doc(id).get();
        if (doc.exists) {
          return ProductModel.fromMap(doc.data()!, doc.id);
        }
      } catch (_) {}
    }
    try {
      return DummyData.products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}
