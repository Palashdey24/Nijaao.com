import 'package:nijaao_com/app/models/category_model.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:nijaao_com/app/core/constants/asset_constants.dart';

class DummyData {
  static const List<CategoryModel> categories = [
    CategoryModel(
      id: 'cat_oils',
      name: 'Wood-Pressed Oils',
      nameBengali: 'কাঠের ঘানি ভাঙা তেল',
      slug: 'oils',
      description:
          'Cold & wood-pressed natural oils extracted with traditional care for pure aroma and nutrition.',
      imageUrl: AssetConstants.productSample1,
      productCount: 4,
    ),
    CategoryModel(
      id: 'cat_spices',
      name: 'Pure Spices',
      nameBengali: 'খাঁটি মসলা',
      slug: 'spices',
      description:
          'Authentic stone-ground and carefully sifted spices without chemical additives or food colors.',
      imageUrl: AssetConstants.productSample2,
      productCount: 5,
    ),
    CategoryModel(
      id: 'cat_honey',
      name: 'Pure Honey',
      nameBengali: 'প্রাকৃতিক মধু',
      slug: 'honey',
      description:
          'Raw, unheated, unfiltered natural honey sourced directly from trusted beekeepers and forests.',
      imageUrl: AssetConstants.productSample3,
      productCount: 2,
    ),
    CategoryModel(
      id: 'cat_essentials',
      name: 'Everyday Essentials',
      nameBengali: 'দৈনন্দিন নিত্যপণ্য',
      slug: 'essentials',
      description:
          'Thoughtfully selected kitchen staples and organic pantry items for a healthy household.',
      imageUrl: AssetConstants.productSample4,
      productCount: 3,
    ),
  ];

  static List<ProductModel> products = [
    ProductModel(
      id: 'prod_mustard_oil',
      name: 'Wood-Pressed Mustard Oil',
      nameBengali: 'কাঠের ঘানি ভাঙা খাঁটি সরষের তেল',
      slug: 'wood-pressed-mustard-oil',
      description:
          '100% pure cold wood-pressed mustard oil extracted from selected high-quality local mustard seeds.',
      descriptionBengali:
          'বাছাইকৃত খাঁটি দেশি সরষে থেকে কাঠঘানিতে কম তাপমাত্রায় ভাঙা স্বাস্থ্যকর সরষের তেল।',
      categoryId: 'cat_oils',
      categoryName: 'Wood-Pressed Oils',
      images: [
        AssetConstants.productSample1,
        AssetConstants.productSample2,
      ],
      price: 320.0,
      compareAtPrice: 360.0,
      variants: const [
        ProductVariant(
            id: 'v_mo_500ml',
            weightOrVolume: '500 ml',
            price: 170.0,
            compareAtPrice: 190.0,
            stockQuantity: 25),
        ProductVariant(
            id: 'v_mo_1L',
            weightOrVolume: '1 Litre',
            price: 320.0,
            compareAtPrice: 360.0,
            stockQuantity: 40),
        ProductVariant(
            id: 'v_mo_5L',
            weightOrVolume: '5 Litres',
            price: 1550.0,
            compareAtPrice: 1750.0,
            stockQuantity: 15),
      ],
      stockQuantity: 40,
      isFeatured: true,
      isCustomerFavourite: true,
      rating: 4.9,
      reviewCount: 48,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    ProductModel(
      id: 'prod_sunflower_oil',
      name: 'Pure Sunflower Oil',
      nameBengali: 'খাঁটি সূর্যমুখী তেল',
      slug: 'pure-sunflower-oil',
      description:
          'Light, healthy, and nutrient-dense cold-pressed sunflower oil ideal for low-cholesterol daily cooking.',
      descriptionBengali:
          'কোলেস্টেরল মুক্ত ও হৃদযন্ত্রের জন্য উপযোগী বিশুদ্ধ সূর্যমুখী তেল।',
      categoryId: 'cat_oils',
      categoryName: 'Wood-Pressed Oils',
      images: [
        AssetConstants.productSample2,
      ],
      price: 380.0,
      compareAtPrice: 420.0,
      variants: const [
        ProductVariant(
            id: 'v_so_1L',
            weightOrVolume: '1 Litre',
            price: 380.0,
            compareAtPrice: 420.0,
            stockQuantity: 20),
        ProductVariant(
            id: 'v_so_2L',
            weightOrVolume: '2 Litres',
            price: 740.0,
            compareAtPrice: 820.0,
            stockQuantity: 10),
      ],
      stockQuantity: 30,
      isFeatured: true,
      isCustomerFavourite: true,
      rating: 4.8,
      reviewCount: 32,
      createdAt: DateTime.now().subtract(const Duration(days: 25)),
    ),
    ProductModel(
      id: 'prod_black_seed_oil',
      name: 'Cold-Pressed Black Cumin Oil',
      nameBengali: 'খাঁটি কালোজিরা তেল',
      slug: 'black-cumin-oil',
      description:
          'Pure cold-pressed oil extracted from prime nigella sativa seeds.',
      descriptionBengali:
          'বাছাইকৃত উৎকৃষ্ট কালোজিরা থেকে বৈজ্ঞানিক নিয়মে সংগৃহীত প্রাকৃতিক কালোজিরা তেল।',
      categoryId: 'cat_oils',
      categoryName: 'Wood-Pressed Oils',
      images: [
        AssetConstants.productSample3,
      ],
      price: 450.0,
      compareAtPrice: 500.0,
      variants: const [
        ProductVariant(
            id: 'v_bso_100ml',
            weightOrVolume: '100 ml',
            price: 250.0,
            compareAtPrice: 280.0,
            stockQuantity: 30),
        ProductVariant(
            id: 'v_bso_250ml',
            weightOrVolume: '250 ml',
            price: 450.0,
            compareAtPrice: 500.0,
            stockQuantity: 20),
      ],
      stockQuantity: 25,
      isFeatured: true,
      isCustomerFavourite: true,
      rating: 5.0,
      reviewCount: 56,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
    ProductModel(
      id: 'prod_sesame_oil',
      name: 'Wood-Pressed Sesame Oil',
      nameBengali: 'কাঠের ঘানি ভাঙা তিল তেল',
      slug: 'sesame-oil',
      description: 'Rich and aromatic pure sesame oil pressed without heat.',
      descriptionBengali:
          'প্রাকৃতিক তিল বীজ থেকে ঐতিহ্যবাহী কাঠের ঘানিতে মাড়ায় করা পুষ্টিকর তিল তেল।',
      categoryId: 'cat_oils',
      categoryName: 'Wood-Pressed Oils',
      images: [
        AssetConstants.productSample4,
      ],
      price: 420.0,
      compareAtPrice: 460.0,
      variants: const [
        ProductVariant(
            id: 'v_se_500ml',
            weightOrVolume: '500 ml',
            price: 420.0,
            compareAtPrice: 460.0,
            stockQuantity: 18),
      ],
      stockQuantity: 18,
      isFeatured: false,
      isCustomerFavourite: false,
      rating: 4.7,
      reviewCount: 19,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
    ProductModel(
      id: 'prod_chilli_powder',
      name: 'Pure Chilli Powder',
      nameBengali: 'খাঁটি লাল মরিচ গুঁড়া',
      slug: 'pure-chilli-powder',
      description:
          'Sun-dried premium local red chillies, ground carefully without added dyes.',
      descriptionBengali:
          'রৌদ্রে শুকানো লাল মরিচ থেকে তৈরি শতভাগ ভেজালমুক্ত ও রঙমুক্ত ঝাল গুঁড়া মরিচ।',
      categoryId: 'cat_spices',
      categoryName: 'Pure Spices',
      images: [
        AssetConstants.productSample2,
      ],
      price: 180.0,
      compareAtPrice: 200.0,
      variants: const [
        ProductVariant(
            id: 'v_cp_250g',
            weightOrVolume: '250 gm',
            price: 180.0,
            compareAtPrice: 200.0,
            stockQuantity: 50),
        ProductVariant(
            id: 'v_cp_500g',
            weightOrVolume: '500 gm',
            price: 350.0,
            compareAtPrice: 390.0,
            stockQuantity: 30),
      ],
      stockQuantity: 50,
      isFeatured: true,
      isCustomerFavourite: true,
      rating: 4.8,
      reviewCount: 29,
      createdAt: DateTime.now().subtract(const Duration(days: 18)),
    ),
    ProductModel(
      id: 'prod_turmeric_powder',
      name: 'Pure Turmeric Powder',
      nameBengali: 'খাঁটি হলুদ গুঁড়া',
      slug: 'pure-turmeric-powder',
      description:
          'High-curcumin native turmeric roots, cleaned and ground cleanly.',
      descriptionBengali:
          'প্রাকৃতিক কারকিউমিন সমৃদ্ধ বাছাইকৃত খাঁটি হলুদ গুঁড়া।',
      categoryId: 'cat_spices',
      categoryName: 'Pure Spices',
      images: [
        AssetConstants.productSample3,
      ],
      price: 160.0,
      compareAtPrice: 180.0,
      variants: const [
        ProductVariant(
            id: 'v_tp_250g',
            weightOrVolume: '250 gm',
            price: 160.0,
            compareAtPrice: 180.0,
            stockQuantity: 60),
        ProductVariant(
            id: 'v_tp_500g',
            weightOrVolume: '500 gm',
            price: 300.0,
            compareAtPrice: 340.0,
            stockQuantity: 35),
      ],
      stockQuantity: 60,
      isFeatured: true,
      isCustomerFavourite: true,
      rating: 4.9,
      reviewCount: 42,
      createdAt: DateTime.now().subtract(const Duration(days: 18)),
    ),
    ProductModel(
      id: 'prod_cumin_powder',
      name: 'Pure Cumin Powder',
      nameBengali: 'খাঁটি জিরা গুঁড়া',
      slug: 'pure-cumin-powder',
      description: 'Freshly roasted and finely ground premium cumin seeds.',
      descriptionBengali:
          'হালকা ভাজা প্রিমিয়াম জিরা থেকে প্রস্তুত সুবাসিত জিরা গুঁড়া।',
      categoryId: 'cat_spices',
      categoryName: 'Pure Spices',
      images: [
        AssetConstants.productSample4,
      ],
      price: 240.0,
      compareAtPrice: 270.0,
      variants: const [
        ProductVariant(
            id: 'v_cum_250g',
            weightOrVolume: '250 gm',
            price: 240.0,
            compareAtPrice: 270.0,
            stockQuantity: 40),
      ],
      stockQuantity: 40,
      isFeatured: false,
      isCustomerFavourite: false,
      rating: 4.7,
      reviewCount: 22,
      createdAt: DateTime.now().subtract(const Duration(days: 14)),
    ),
    ProductModel(
      id: 'prod_coriander_powder',
      name: 'Pure Coriander Powder',
      nameBengali: 'খাঁটি ধনিয়া গুঁড়া',
      slug: 'pure-coriander-powder',
      description: 'Fragrant and pure ground coriander seeds.',
      descriptionBengali: 'সুন্দর সুবাস ও স্বাদের সতেজ খাঁটি ধনিয়া গুঁড়া।',
      categoryId: 'cat_spices',
      categoryName: 'Pure Spices',
      images: [
        AssetConstants.productSample1,
      ],
      price: 140.0,
      compareAtPrice: 160.0,
      variants: const [
        ProductVariant(
            id: 'v_cor_250g',
            weightOrVolume: '250 gm',
            price: 140.0,
            compareAtPrice: 160.0,
            stockQuantity: 45),
      ],
      stockQuantity: 45,
      isFeatured: false,
      isCustomerFavourite: false,
      rating: 4.6,
      reviewCount: 15,
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
    ),
    ProductModel(
      id: 'prod_sundarban_honey',
      name: 'Natural Sundarban Raw Honey',
      nameBengali: 'সুন্দরবনের খাঁটি প্রাকৃতিক মধু',
      slug: 'sundarban-raw-honey',
      description:
          '100% natural wild forest honey collected from the natural hives of the Sundarbans.',
      descriptionBengali:
          'সুন্দরবনের প্রাকৃতিক চাক থেকে সংগৃহীত খাঁটি ভেজালমুক্ত মধু।',
      categoryId: 'cat_honey',
      categoryName: 'Pure Honey',
      images: [
        AssetConstants.productSample3,
      ],
      price: 750.0,
      compareAtPrice: 850.0,
      variants: const [
        ProductVariant(
            id: 'v_sh_500g',
            weightOrVolume: '500 gm',
            price: 750.0,
            compareAtPrice: 850.0,
            stockQuantity: 20),
        ProductVariant(
            id: 'v_sh_1kg',
            weightOrVolume: '1 kg',
            price: 1400.0,
            compareAtPrice: 1600.0,
            stockQuantity: 10),
      ],
      stockQuantity: 20,
      isFeatured: true,
      isCustomerFavourite: true,
      rating: 4.9,
      reviewCount: 65,
      createdAt: DateTime.now().subtract(const Duration(days: 40)),
    ),
    ProductModel(
      id: 'prod_pure_ghee',
      name: 'Traditional Organic Cow Ghee',
      nameBengali: 'গাওয়া খাঁটি ঘি',
      slug: 'organic-cow-ghee',
      description:
          'Aromatic traditional cow milk ghee crafted slowly with ancient techniques.',
      descriptionBengali:
          'গাভীর দুধের সর থেকে খাঁটি উপায়ে তৈরি সুবাসিত গাওয়া ঘি।',
      categoryId: 'cat_essentials',
      categoryName: 'Everyday Essentials',
      images: [
        AssetConstants.productSample1,
      ],
      price: 950.0,
      compareAtPrice: 1050.0,
      variants: const [
        ProductVariant(
            id: 'v_ghee_500g',
            weightOrVolume: '500 gm',
            price: 950.0,
            compareAtPrice: 1050.0,
            stockQuantity: 15),
        ProductVariant(
            id: 'v_ghee_1kg',
            weightOrVolume: '1 kg',
            price: 1850.0,
            compareAtPrice: 2000.0,
            stockQuantity: 8),
      ],
      stockQuantity: 15,
      isFeatured: true,
      isCustomerFavourite: true,
      rating: 5.0,
      reviewCount: 38,
      createdAt: DateTime.now().subtract(const Duration(days: 35)),
    ),
  ];
}
