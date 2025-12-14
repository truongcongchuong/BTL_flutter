import 'package:frontend/models/food_model.dart';

class Cart {
  final Food food;
  int quantity;

  Cart({
    required this.food,
    this.quantity = 1,
  });

  double get totalPrice => food.price * quantity;

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      food: Food.fromJson(json['food']),
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() => {
        'food': food.toJson(),
        'quantity': quantity,
      };
}
