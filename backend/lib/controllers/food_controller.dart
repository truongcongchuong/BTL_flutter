import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import '../services/food_service.dart';
import 'package:backend/config/app_conf.dart';
import '../models/food_model.dart';

class FoodController {
  final FoodService foodService = FoodService();

  Router get router {
    final router = Router();

    // Lấy danh sách tất cả món ăn
    router.get('/foods', (Request req) async {
      try {
        final foods = await foodService.getAllFoods();
        final result = foods.map((food) => food.toMap()).toList();

        return Response.ok(
          jsonEncode(result),
          headers: headers,
        );
      } catch (e) {
        print('Error fetching foods: $e');
        return Response.internalServerError(
          body: jsonEncode({'error': 'Server error'}),
          headers: headers,
        );
      }
    });

    // Lấy chi tiết một món ăn theo id
    router.get('/foods/<id>', (Request req, String id) async {
      try {
        final food = await foodService.getFoodById(int.parse(id));
        if (food == null) {
          return Response.notFound(
            jsonEncode({'error': 'Food not found'}),
            headers: headers,
          );
        }

        return Response.ok(
          jsonEncode(food.toMap()),
          headers: headers,
        );
      } catch (e) {
        print('Error fetching food by id: $e');
        return Response.internalServerError(
          body: jsonEncode({'error': 'Server error'}),
          headers: headers,
        );
      }
    });

    // Thêm món ăn mới
    router.post('/foods/create_food', (Request req) async {
      try {
        final body = await req.readAsString();
        final data = jsonDecode(body) as Map<String, dynamic>;

        final name = data['name'];
        final description = data['description'];
        final price = data['price'];
        final imageUrl = data['image_url'];

        if (name == null || price == null) {
          return Response(
            400,
            body: jsonEncode({'error': 'Tên món và giá là bắt buộc'}),
            headers: headers,
          );
        }

        final newFood = FoodModel(
          name: name,
          description: description ?? '',
          price: (price as num).toDouble(),
          imageUrl: imageUrl ?? '',
        );

        final foodId = await foodService.addFood(newFood);

        if (foodId == -1) {
          return Response(
            500,
            body: jsonEncode({'error': 'lỗi server'}),
            headers: headers,
          );
        }
        return Response.ok(
          jsonEncode({'success': true, 'foodId': foodId}),
          headers: headers,
        );
      } catch (e) {
        print('Error creating food: $e');
        return Response.internalServerError(
          body: jsonEncode({'error': 'Server error'}),
          headers: headers,
        );
      }
    });

    return router;
  }
}
