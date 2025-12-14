import 'package:postgres/postgres.dart';

class FoodModel {
  final int? id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  FoodModel({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  // Dùng Row thay vì PostgreSQLResultRow
  factory FoodModel.fromRow(ResultRow row) {
    final data = row.toColumnMap(); // chuyển sang map theo tên cột
    print(data);
    return FoodModel(
      id: data['id'] as int,
      name: data['name'] as String,
      description: data['description'] as String,
      price: double.parse(data['price'].toString()),
      imageUrl: data['image_url'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "price": price,
      "image_url": imageUrl
    };
  }
}