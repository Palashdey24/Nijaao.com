class CategoryModel {
  final String id;
  final String name;
  final String nameBengali;
  final String slug;
  final String description;
  final String imageUrl;
  final int productCount;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.nameBengali,
    required this.slug,
    required this.description,
    required this.imageUrl,
    this.productCount = 0,
  });

  factory CategoryModel.fromMap(Map<String, dynamic> map, String docId) {
    return CategoryModel(
      id: docId,
      name: map['name'] ?? '',
      nameBengali: map['nameBengali'] ?? '',
      slug: map['slug'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      productCount: map['productCount'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'nameBengali': nameBengali,
      'slug': slug,
      'description': description,
      'imageUrl': imageUrl,
      'productCount': productCount,
    };
  }
}
