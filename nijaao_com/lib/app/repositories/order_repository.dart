import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'package:nijaao_com/app/models/order_model.dart';
import 'package:nijaao_com/app/services/firebase_service.dart';

class OrderRepository {
  final FirebaseFirestore? _firestore = FirebaseService.isInitialized
      ? FirebaseFirestore.instance
      : null;

  final List<OrderModel> _devOrders = [];

  Future<OrderModel> createOrder(OrderModel order) async {
    final String orderId = 'NJ-${const Uuid().v4().substring(0, 8).toUpperCase()}';
    final newOrder = OrderModel(
      id: orderId,
      userId: order.userId,
      customerDetails: order.customerDetails,
      items: order.items,
      subtotal: order.subtotal,
      deliveryFee: order.deliveryFee,
      discount: order.discount,
      total: order.total,
      paymentMethod: order.paymentMethod,
      paymentStatus: order.paymentMethod == 'Cash on Delivery' ? 'Pending' : 'Paid',
      orderStatus: 'Pending',
      createdAt: DateTime.now(),
    );

    if (_firestore != null) {
      try {
        await _firestore!.collection('orders').doc(orderId).set(newOrder.toMap());
        return newOrder;
      } catch (_) {}
    }

    _devOrders.insert(0, newOrder);
    return newOrder;
  }

  Future<List<OrderModel>> getUserOrders(String userId) async {
    if (_firestore != null) {
      try {
        final snapshot = await _firestore!
            .collection('orders')
            .where('userId', isEqualTo: userId)
            .orderBy('createdAt', descending: true)
            .get();
        if (snapshot.docs.isNotEmpty) {
          return snapshot.docs
              .map((doc) => OrderModel.fromMap(doc.data(), doc.id))
              .toList();
        }
      } catch (_) {}
    }
    return _devOrders.where((o) => o.userId == userId || userId.isEmpty).toList();
  }

  Future<OrderModel?> getOrderById(String orderId) async {
    if (_firestore != null) {
      try {
        final doc = await _firestore!.collection('orders').doc(orderId).get();
        if (doc.exists && doc.data() != null) {
          return OrderModel.fromMap(doc.data()!, doc.id);
        }
      } catch (_) {}
    }
    try {
      return _devOrders.firstWhere((o) => o.id == orderId);
    } catch (_) {
      return null;
    }
  }
}
