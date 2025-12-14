import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import '../services/user_service.dart';
import 'package:backend/config/app_conf.dart';
import 'package:backend/models/user_model.dart';

class LoginController {
  final UserService userService = UserService();

  Router get router {
    final router = Router();

    router.post('/Login', (Request req) async {
      try {
        final body = await req.readAsString();
        final data = jsonDecode(body) as Map<String, dynamic>;

        final account = data['account'];
        final password = data['password'];

        if (account == null || password == null) {
          return Response(
            400,
            body: jsonEncode({'error': 'Account và password là bắt buộc'}),
            headers: headers,
          );
        }

        final user = await userService.checkLogin(account, password);
        if (user == null) {
          return Response(
            401,
            body: jsonEncode({'error': 'Sai tài khoản hoặc mật khẩu'}),
            headers: headers,
          );
        }

        return Response.ok(
          jsonEncode({
            'success': true,
            'data': user.toMap(),
          }),
          headers: headers,
        );
      } catch (e) {
        return Response.internalServerError(
          body: jsonEncode({'error': 'Server error'}),
          headers: headers,
        );
      }
    });

    router.post("/Register", (Request req) async {
      try {
        final body = await req.readAsString();
        final data = jsonDecode(body) as Map<String, dynamic>;

        final username = data['username'];
        final email = data['email'];
        final phoneNumber = data['phoneNumber'];
        final passwordHash = data['passwordHash'];
        final defaultAddress = data['defaultAddress'];

        if (username == null ||
            email == null ||
            phoneNumber == null ||
            passwordHash == null ||
            defaultAddress == null) {
          return Response(
            400,
            body: jsonEncode({'error': 'Thiếu thông tin đăng ký'}),
            headers: headers,
          );
        }

        // Tạo user mới
        final newUser = User(
          username: username,
          email: email,
          phoneNumber: phoneNumber,
          passwordHash: passwordHash,
          defaultAddress: defaultAddress,
        );
        final userId = await userService.createUser(newUser);

        return Response.ok(
          jsonEncode({'success': true, 'userId': userId}),
          headers: headers,
        );
      } catch (e) {
        return Response.internalServerError(
          body: jsonEncode({'error': 'Server error'}),
          headers: headers,
        );
      }
    });

    return router;
  }
}
