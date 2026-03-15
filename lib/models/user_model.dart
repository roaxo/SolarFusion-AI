class UserModel {
  final int id;
  final String userName;
  final String email;
  final String? phoneNumber;
  final String? address;
  final String? profileImage;
  final String role;

  UserModel({
    required this.id,
    required this.userName,
    required this.email,
    this.phoneNumber,
    this.address,
    this.profileImage,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      userName: json['userName'] ?? "User",
      email: json['email'] ?? "",
      phoneNumber: json['phoneNumber'],
      address: json['address'],
      profileImage: json['profileImage'],
      role: json['role'] ?? "User",
    );
  }
}   