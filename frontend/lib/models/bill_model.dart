import 'dart:convert';

class BillItem {
  final int foodId;
  final int quantity;

  BillItem({
    required this.foodId,
    required this.quantity,
  });

  Map<String, dynamic> toJson() => {
        'food_id': foodId,
        'quantity': quantity,
      };

  factory BillItem.fromJson(Map<String, dynamic> json) => BillItem(
        foodId: json['food_id'],
        quantity: json['quantity'],
      );
}

class Bill {
  final int userId;
  final String? customerAddress;
  final List<BillItem> items;
  final String phoneNumber;


  Bill({
    required this.userId,
    this.customerAddress,
    required this.items,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() => {
    'user_id': userId,
    'phone_number': phoneNumber,
    'customer_address': customerAddress,
    'items': items.map((e) => e.toJson()).toList(),
    };

  factory Bill.fromJson(Map<String, dynamic> json) => Bill(
    userId: json["user_id"],
    phoneNumber: json['phoneNumber'],
    customerAddress: json['customer_address'],
    items: (json['items'] as List)
        .map((e) => BillItem.fromJson(e))
        .toList(),
    );

  String toJsonString() => jsonEncode(toJson());
}
