class OrderCustomerDetails {
  final String name;
  final String phone;
  final String email;
  final String address;
  final String district;
  final String? deliveryNotes;

  const OrderCustomerDetails({
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.district,
    this.deliveryNotes,
  });

  factory OrderCustomerDetails.fromMap(Map<String, dynamic> map) {
    return OrderCustomerDetails(
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      address: map['address'] ?? '',
      district: map['district'] ?? '',
      deliveryNotes: map['deliveryNotes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'district': district,
      'deliveryNotes': deliveryNotes,
    };
  }
}

class OrderItemModel {
  final String productId;
  final String productName;
  final String productImage;
  final String? variantName;
  final double unitPrice;
  final int quantity;
  final double totalPrice;

  const OrderItemModel({
    required this.productId,
    required this.productName,
    required this.productImage,
    this.variantName,
    required this.unitPrice,
    required this.quantity,
    required this.totalPrice,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      productId: map['productId'] ?? '',
      productName: map['productName'] ?? '',
      productImage: map['productImage'] ?? '',
      variantName: map['variantName'],
      unitPrice: (map['unitPrice'] ?? 0.0).toDouble(),
      quantity: map['quantity'] ?? 1,
      totalPrice: (map['totalPrice'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'variantName': variantName,
      'unitPrice': unitPrice,
      'quantity': quantity,
      'totalPrice': totalPrice,
    };
  }
}

class OrderModel {
  final String id;
  final String? userId;
  final OrderCustomerDetails customerDetails;
  final List<OrderItemModel> items;
  final double subtotal;
  final double deliveryFee;
  final double discount;
  final double total;
  final String paymentMethod;
  final String paymentStatus;
  final String orderStatus;
  final DateTime createdAt;

  const OrderModel({
    required this.id,
    this.userId,
    required this.customerDetails,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    this.discount = 0.0,
    required this.total,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.orderStatus,
    required this.createdAt,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map, String docId) {
    return OrderModel(
      id: docId,
      userId: map['userId'],
      customerDetails: OrderCustomerDetails.fromMap(map['customerDetails'] ?? {}),
      items: (map['items'] as List<dynamic>?)
              ?.map((item) => OrderItemModel.fromMap(item as Map<String, dynamic>))
              .toList() ??
          [],
      subtotal: (map['subtotal'] ?? 0.0).toDouble(),
      deliveryFee: (map['deliveryFee'] ?? 0.0).toDouble(),
      discount: (map['discount'] ?? 0.0).toDouble(),
      total: (map['total'] ?? 0.0).toDouble(),
      paymentMethod: map['paymentMethod'] ?? 'Cash on Delivery',
      paymentStatus: map['paymentStatus'] ?? 'Pending',
      orderStatus: map['orderStatus'] ?? 'Pending',
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'customerDetails': customerDetails.toMap(),
      'items': items.map((i) => i.toMap()).toList(),
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'discount': discount,
      'total': total,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'orderStatus': orderStatus,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }
}
