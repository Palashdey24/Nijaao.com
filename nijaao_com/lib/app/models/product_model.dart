class ProductVariant {
  final String id;
  final String weightOrVolume;
  final double price;
  final double? compareAtPrice;
  final int stockQuantity;

  const ProductVariant({
    required this.id,
    required this.weightOrVolume,
    required this.price,
    this.compareAtPrice,
    this.stockQuantity = 10,
  });

  factory ProductVariant.fromMap(Map<String, dynamic> map) {
    return ProductVariant(
      id: map['id'] ?? '',
      weightOrVolume: map['weightOrVolume'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      compareAtPrice: map['compareAtPrice'] != null
          ? (map['compareAtPrice'] as num).toDouble()
          : null,
      stockQuantity: map['stockQuantity'] ?? 10,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'weightOrVolume': weightOrVolume,
      'price': price,
      'compareAtPrice': compareAtPrice,
      'stockQuantity': stockQuantity,
    };
  }
}

class ProductModel {
  final String id;
  final String name;
  final String nameBengali;
  final String slug;
  final String description;
  final String descriptionBengali;
  final String categoryId;
  final String categoryName;
  final List<String> images;
  final double price;
  final double? compareAtPrice;
  final List<ProductVariant> variants;
  final int stockQuantity;
  final bool isActive;
  final bool isFeatured;
  final bool isCustomerFavourite;
  final double rating;
  final int reviewCount;
  final DateTime createdAt;

  const ProductModel({
    required this.id,
    required this.name,
    required this.nameBengali,
    required this.slug,
    required this.description,
    required this.descriptionBengali,
    required this.categoryId,
    required this.categoryName,
    required this.images,
    required this.price,
    this.compareAtPrice,
    required this.variants,
    this.stockQuantity = 50,
    this.isActive = true,
    this.isFeatured = false,
    this.isCustomerFavourite = false,
    this.rating = 4.8,
    this.reviewCount = 12,
    required this.createdAt,
  });

  bool get isOnSale => compareAtPrice != null && compareAtPrice! > price;

  int get discountPercentage {
    if (!isOnSale || compareAtPrice == 0) return 0;
    return (((compareAtPrice! - price) / compareAtPrice!) * 100).round();
  }

  factory ProductModel.fromMap(Map<String, dynamic> map, String docId) {
    return ProductModel(
      id: docId,
      name: map['name'] ?? '',
      nameBengali: map['nameBengali'] ?? '',
      slug: map['slug'] ?? '',
      description: map['description'] ?? '',
      descriptionBengali: map['descriptionBengali'] ?? '',
      categoryId: map['categoryId'] ?? '',
      categoryName: map['categoryName'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      price: (map['price'] ?? 0.0).toDouble(),
      compareAtPrice: map['compareAtPrice'] != null
          ? (map['compareAtPrice'] as num).toDouble()
          : null,
      variants: (map['variants'] as List<dynamic>?)
              ?.map((v) => ProductVariant.fromMap(v as Map<String, dynamic>))
              .toList() ??
          [],
      stockQuantity: map['stockQuantity'] ?? 50,
      isActive: map['isActive'] ?? true,
      isFeatured: map['isFeatured'] ?? false,
      isCustomerFavourite: map['isCustomerFavourite'] ?? false,
      rating: (map['rating'] ?? 4.8).toDouble(),
      reviewCount: map['reviewCount'] ?? 0,
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'nameBengali': nameBengali,
      'slug': slug,
      'description': description,
      'descriptionBengali': descriptionBengali,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'images': images,
      'price': price,
      'compareAtPrice': compareAtPrice,
      'variants': variants.map((v) => v.toMap()).toList(),
      'stockQuantity': stockQuantity,
      'isActive': isActive,
      'isFeatured': isFeatured,
      'isCustomerFavourite': isCustomerFavourite,
      'rating': rating,
      'reviewCount': reviewCount,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }
}
