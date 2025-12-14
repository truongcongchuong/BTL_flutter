import 'package:postgres/postgres.dart';
import 'package:backend/config/database.dart';

class BillModel {
  final int id;
  final int userId;
  final DateTime orderTime;
  final String status;
  final String address;

  BillModel({
    required this.id,
    required this.userId,
    required this.orderTime,
    required this.status,
    required this.address,
  });

  /// Factory async để tự động lấy default_address nếu address rỗng
  static Future<BillModel> create({
    required int id,
    required int userId,
    DateTime? orderTime,
    String? status,
    String? address,
  }) async {
    // Nếu address bị null hoặc rỗng -> lấy default address từ DB
    final finalAddress = (address == null || address.isEmpty)
        ? await getDefaultAddress(userId)
        : address;

    return BillModel(
      id: id,
      userId: userId,
      orderTime: orderTime ?? DateTime.now(),
      status: status ?? 'pending',
      address: finalAddress,
    );
  }

  /// Truy vấn PostgreSQL để lấy default_address
  static Future<String> getDefaultAddress(int userId) async {
    final conn = await DatabaseConfig.connect();
    final result = await conn.execute(
      Sql('SELECT default_address FROM users WHERE id = @id'),
      parameters: {"id": userId},
    );
    await conn.close();

    if (result.isEmpty) return "";
    return result.first[0] as String;
  }

  /// Parse từ PostgreSQL Row
  factory BillModel.fromRow(ResultRow row) {
    final data = row.toColumnMap();

    return BillModel(
      id: data['id'] as int,
      userId: data['user_id'] as int,
      orderTime: data['order_time'] as DateTime,
      status: data['status'] as String,
      address: data['address'] as String,
    );
  }

  /// Trả JSON về API
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "user_id": userId,
      "order_time": orderTime.toIso8601String(),
      "status": status,
      "address": address,
    };
  }
}
