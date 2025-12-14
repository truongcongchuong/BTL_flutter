class UserModel {
  final int? id;
  final String username;
  final String? passwordHash;
  final String email;
  final String phoneNumber;
  final String defaultAddress;
  final String? role;

  UserModel({
    this.id,
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.defaultAddress,
    this.passwordHash,
    this.role
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username'],
      passwordHash: json['passwordHash'],
      email: json['email'],
      phoneNumber: json['phone'],
      defaultAddress: json['defaultAddress'],
      role: json['role']
    );
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      username: map['username'],
      email: map['email'],
      phoneNumber: map['phone'],
      defaultAddress: map['defaultAddress'],
      passwordHash: map['passwordHash'],
      role: map['role']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'passwordHash': passwordHash,
      'email': email,
      'phoneNumber': phoneNumber,
      'defaultAddress': defaultAddress,
      'role': role
    };
  }
}