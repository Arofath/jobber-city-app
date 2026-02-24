class AuthModel {
  final String id;
  final String email;
  final String? password;
  final String authType;

  AuthModel({
    required this.id,
    required this.email,
    this.password,
    required this.authType,
  });

  // Convert Object to Map for sqflite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'auth_type': authType,
    };
  }

  // Convert Map from sqflite to Object
  factory AuthModel.fromMap(Map<String, dynamic> map) {
    return AuthModel(
      id: map['id'],
      email: map['email'],
      password: map['password'],
      authType: map['auth_type'],
    );
  }
}
