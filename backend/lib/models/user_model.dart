import 'package:postgres/postgres.dart';

class User {
  final int? id;
  final String username;
  final String email;
  final String passwordHash;
  final String role;
  final String? defaultAddress;
  final String phoneNumber;

  User({
    this.id,
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.passwordHash,
    String? role,
    this.defaultAddress,
  }) : role = role ?? 'user';

  // Lấy từ DB → Model
  factory User.fromRow(ResultRow row) {
    Map<String, Object?> data = row.toColumnMap();
    return User(
      id: data['id'] as int,
      username: data['username'] as String,
      email: data['email'] as String,
      passwordHash: data['password_hash'] as String,
      role: data['role'] as String?,
      defaultAddress: data['default_address'] as String?,
      phoneNumber: data['phonenumber'] as String,
    );
  }

  // Trả ra JSON → client (Flutter)
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "username": username,
      "email": email,
      "password_hash": passwordHash,
      "role": role,
      "default_address": defaultAddress,
      "phoneNumber": phoneNumber,
    };
  }
}
