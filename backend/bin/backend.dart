import 'package:backend/controllers/login_controller.dart';
import 'package:backend/controllers/food_controller.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart';
import 'package:backend/config/setup_database.dart';
import 'package:backend/config/app_conf.dart';
import 'package:backend/services/access_image.dart';

void main() async {
  try {
    print(await setupDatabase());
  } catch (e) {
    print('Failed to set up database: $e');
    return;
  }
  
  final loginController = LoginController();
  final foodController = FoodController();

  // Dùng Cascade để nối nhiều router
  final handler = Cascade()
      .add(staticImageHandler)
      .add(loginController.router.call)
      .add(foodController.router.call)
      .handler;

  final pipeline = Pipeline()
      .addMiddleware(logRequests())
      .addHandler(handler);

  final server = await serve(pipeline, host, port);
  print('Server running at http://${server.address}:${server.port}');
}
