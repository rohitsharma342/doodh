import 'cart_item.dart';

class Order {
  final String id;
  final String status;
  final DateTime orderDate;
  final DateTime expectedDelivery;
  final List<CartItem> items;
  final double totalAmount;
  final String deliveryAddress;

  Order({
    required this.id,
    required this.status,
    required this.orderDate,
    required this.expectedDelivery,
    required this.items,
    required this.totalAmount,
    required this.deliveryAddress,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      status: json['status'],
      orderDate: DateTime.parse(json['orderDate']),
      expectedDelivery: DateTime.parse(json['expectedDelivery']),
      items: (json['items'] as List)
          .map((e) => CartItem.fromJson(e))
          .toList(),
      totalAmount: json['totalAmount'].toDouble(),
      deliveryAddress: json['deliveryAddress'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status,
      'orderDate': orderDate.toIso8601String(),
      'expectedDelivery': expectedDelivery.toIso8601String(),
      'items': items.map((e) => e.toJson()).toList(),
      'totalAmount': totalAmount,
      'deliveryAddress': deliveryAddress,
    };
  }

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);
}