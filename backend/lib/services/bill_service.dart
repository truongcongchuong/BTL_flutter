import 'package:backend/config/database.dart';
import 'package:backend/models/bill_model.dart';
import 'package:postgres/postgres.dart';
import '../models/detail_bill_model.dart';


class BillService {

  Future<bool> createBill(BillModel bill, DetailBillModel dish) async {
    final conn = await DatabaseConfig.connect();

    try {
      // BẮT ĐẦU TRANSACTION
      await conn.execute("BEGIN");

      // Insert bill
      final insertBill = await conn.execute(
        Sql.named(
          'INSERT INTO bills (user_id, order_time, status, address) '
          'VALUES (@u_id, @order_time, @status, @address) RETURNING id',
        ),
        parameters: {
          'u_id': bill.userId,
          'order_time': bill.orderTime,
          'status': bill.status,
          'address': bill.address,
        },
      );

      final billId = insertBill.first[0] as int;

      // Insert detail
      await conn.execute(
        Sql.named(
          'INSERT INTO detail_bill (bill_id, food_id, quantity) '
          'VALUES (@b_id, @f_id, @qty)',
        ),
        parameters: {
          'b_id': billId,
          'f_id': dish.foodId,
          'qty': dish.quantity,
        },
      );

      // COMMIT nếu mọi thứ OK
      await conn.execute("COMMIT");

      return true;
    } catch (e) {
      // ROLLBACK nếu xảy ra lỗi
      try {
        await conn.execute("ROLLBACK");
      } catch (_) {return false;}

      print('Error creating bill: $e');
      return false;
    } finally {
      await conn.close();
    }
  }

  Future<List<BillModel>> getBill() async {
    final conn = await DatabaseConfig.connect();

    final results = await conn.execute(
      Sql.named('SELECT id, customer_name, item, quantity FROM orders'),
    );

    final orders = results.map((row) => BillModel.fromRow(row)).toList();

    await conn.close();
    return orders;
  }

  Future<bool> updateBillStatus(int billId, String status) async {
    final conn = await DatabaseConfig.connect();

    try {
      await conn.execute(
        Sql.named('UPDATE bills SET status = @status WHERE id = @id'),
        parameters: {
          'status': status,
          'id': billId,
        },
      );
      return true;
    } catch (e) {
      print('Error updating bill status: $e');
      return false;
    } finally {
      await conn.close();
    }
  }

  Future<bool> deleteBill(int billId) async {
    final conn = await DatabaseConfig.connect();

    try {
      await conn.execute(
        Sql.named('DELETE FROM bills WHERE id = @id'),
        parameters: {
          'id': billId,
        },
      );
      return true;
    } catch (e) {
      print('Error deleting bill: $e');
      return false;
    } finally {
      await conn.close();
    }
  }

  Future<dynamic> addDish(DetailBillModel detail) async {
    final conn = await DatabaseConfig.connect();

    try {
      await conn.execute(
        Sql.named('''
          INSERT INTO detail_bill (bill_id, food_id, quantity)
          VALUES (@b_id, @f_id, @qty)
        '''),
        parameters: {
          'b_id': detail.billId,
          'f_id': detail.foodId,
          'qty': detail.quantity,
        },
      );
      return true;

    } catch (e) {
      print('Unknown error: $e');
      return false;

    } finally {
      await conn.close();
    }
  }

  Future<bool> deleteDish(int billId, int foodId) async {
    final conn = await DatabaseConfig.connect();

    try {
      await conn.execute(
        Sql.named('DELETE FROM detail_bill WHERE bill_id = @b_id AND food_id = @f_id'),
        parameters: {
          'b_id': billId,
          'f_id': foodId,
        },
      );
      return true;
    } catch (e) {
      print('Error deleting dish from bill: $e');
      return false;
    } finally {
      await conn.close();
    }
  }
}
