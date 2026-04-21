class UserModel {
  int? id;
  String fullName;
  String email;
  String phone;
  String username;
  String password;
  String role;

  UserModel({
    this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.username,
    required this.password,
    required this.role,
  });

  // لتحويل Map من قاعدة البيانات إلى كائن
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      fullName: map['fullName'] ?? "",
      email: map['email'] ?? "",
      phone: map['phone'] ?? "",
      username: map['username'] ?? "",
      password: map['password'] ?? "",
      role: map['role'] ??"User",
    );
  }

  // لتحويل الكائن إلى Map لإرساله للـ DB
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'username': username,
      'password': password,
      'role': role,
    };
  }
}
