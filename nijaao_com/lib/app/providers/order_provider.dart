import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/app/models/order_model.dart';
import 'package:nijaao_com/app/repositories/order_repository.dart';
import 'package:nijaao_com/app/providers/auth_provider.dart';

final orderRepositoryProvider = Provider<OrderRepository>((ref) => OrderRepository());

final userOrdersProvider = FutureProvider<List<OrderModel>>((ref) async {
  final user = ref.watch(authStateProvider).value;
  final repo = ref.watch(orderRepositoryProvider);
  return await repo.getUserOrders(user?.uid ?? '');
});

final orderDetailProvider =
    FutureProvider.family<OrderModel?, String>((ref, id) async {
  final repo = ref.watch(orderRepositoryProvider);
  return await repo.getOrderById(id);
});
