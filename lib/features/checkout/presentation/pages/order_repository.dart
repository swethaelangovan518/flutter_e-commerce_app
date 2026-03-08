 import 'package:supabase_flutter/supabase_flutter.dart';

class OrderRepository {
  final _client = Supabase.instance.client;

  Future<String> placeOrder({
    required String fullName,
    required String phone,
    required String address,
    required String city,
    required String pincode,
    required String paymentMethod,
    required double totalAmount,
    required List cartItems,
  }) async {
    // Save order to Supabase
    final orderResponse = await _client
        .from('orders')
        .insert({
          'full_name': fullName,
          'phone': phone,
          'address': address,
          'city': city,
          'pincode': pincode,
          'payment_method': paymentMethod,
          'total_amount': totalAmount,
          'status': 'pending',
        })
        .select('id')
        .single();

    final orderId = orderResponse['id'] as String;

    // Save each cart item
    final items = cartItems.map((item) => {
      'order_id': orderId,
      'product_name': item.product?.name ?? 'Unknown',
      'quantity': item.quantity,
      'price': item.product?.price ?? 0.0,
      'subtotal': item.subtotal,
    }).toList();

    await _client.from('order_items').insert(items);

    return orderId;
  }
}