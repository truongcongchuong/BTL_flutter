import 'package:postgres/postgres.dart';

class DetailBillModel {
  final int billId;
  final int foodId;
  final int quantity;

  DetailBillModel({
    required this.billId,
    required this.foodId,
    required this.quantity,
  });

  // Dùng Row thay vì PostgreSQLResultRow
    factory DetailBillModel.fromRow(ResultRow row) {
      final data = row.toColumnMap(); // chuyển sang map theo tên cột

      return DetailBillModel(
        billId: data['order_id'] as int,
        foodId: data['food_id'] as int,
        quantity: data['quantity'] as int,
      );
  }
}