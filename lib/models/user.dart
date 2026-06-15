// lib/models/user.dart
class User {
  final String id;
  final String email;
  final String fullName;
  final String phoneNumber;
  final UserType userType;
  final DateTime createdAt;

  User({
    required this.id,
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.userType,
    required this.createdAt,
  });

  factory User.fromMap(Map<String, dynamic> map, String id) {
    return User(
      id: id,
      email: map['email'] ?? '',
      fullName: map['fullName'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      userType: map['userType'] == 'merchant' 
          ? UserType.merchant 
          : UserType.customer,
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'userType': userType == UserType.merchant ? 'merchant' : 'customer',
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

enum UserType {
  customer,
  merchant,
}