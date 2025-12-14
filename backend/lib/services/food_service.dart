import 'package:postgres/postgres.dart';
import '../config/database.dart';
import '../models/food_model.dart';

class FoodService {

  Future<List<FoodModel>> getAllFoods() async {
    final conn = await DatabaseConfig.connect();
    final result = await conn.execute('SELECT * FROM foods');
    print("kết quả $result");
    print(result.map((row) => FoodModel.fromRow(row)));
    return result.map((row) => FoodModel.fromRow(row)).toList();
  }

  Future<List<FoodModel>> filterFood(String query) async {
    final conn = await DatabaseConfig.connect();

    final result = await conn.execute(
      Sql.named("SELECT * FROM foods WHERE name ILIKE @key OR ILIKE @key" ),
      parameters: {"key": "%$query%"}
    );

    return result.map((row) => FoodModel.fromRow(row)).toList();
  }

  Future<int> addFood(FoodModel food) async {
    final conn = await DatabaseConfig.connect();

    try {
      final result = await conn.execute(
        Sql.named('''
          INSERT INTO foods (name, description, price, image_url)
          VALUES (@name, @description, @price, @image_url)
          RETURNING id;
        '''),
        parameters: {
          "name": food.name,
          "description": food.description,
          "price": food.price,
          "image_url": food.imageUrl,
        },
      );
      return result.first[0] as int;
    } catch (e) {
      print('Error adding food: $e');
      return -1;
    } finally {
      await conn.close();
    }
  }

  Future<bool> deleteFood(int id) async {
    final conn = await DatabaseConfig.connect();

    try {
      await conn.execute(
        Sql.named('DELETE FROM foods WHERE id = @id'),
        parameters: {"id": id},
      );
      return true;
    } catch (e) {
      print('Error deleting food: $e');
      return false;
    } finally {
      await conn.close();
    }
  }

  Future<bool> updateFood(FoodModel food) async {
    final conn = await DatabaseConfig.connect();

    try {
      await conn.execute(
        Sql.named('''
          UPDATE foods
          SET name = @name,
              description = @description,
              price = @price,
              image_url = @image_url
          WHERE id = @id
        '''),
        parameters: {
          "id": food.id,
          "name": food.name,
          "description": food.description,
          "price": food.price,
          "image_url": food.imageUrl,
        },
      );
      return true;
    } catch (e) {
      print('Error updating food: $e');
      return false;
    } finally {
      await conn.close();
    }
  }

  Future<FoodModel?> getFoodById(int id) async {
    final conn = await DatabaseConfig.connect();

    try {
      final result = await conn.execute(
        Sql.named('SELECT * FROM foods WHERE id = @id'),
        parameters: {"id": id},
      );

      if (result.isEmpty) return null;
      return FoodModel.fromRow(result.first);
    } catch (e) {
      print('Error deleting food: $e');
      return null;
    } finally {
      await conn.close();
    }
  }
}