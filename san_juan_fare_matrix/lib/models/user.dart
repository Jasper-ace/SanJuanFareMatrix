class User {
  final int id;
  final String fullName;
  final String lastName;
  final String email;
  final String passengerType;
  final bool isAdmin;
  final DateTime? emailVerifiedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.fullName,
    required this.lastName,
    required this.email,
    required this.passengerType,
    required this.isAdmin,
    this.emailVerifiedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      fullName: json['full_name']?.toString() ?? '',
      lastName: json['last_name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      passengerType: json['passenger_type']?.toString() ?? 'regular',
      isAdmin: json['is_admin'] == 1 || json['is_admin'] == true,
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.tryParse(json['email_verified_at'].toString())
          : null,
      createdAt:
          DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      updatedAt:
          DateTime.tryParse(json['updated_at']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'last_name': lastName,
      'email': email,
      'passenger_type': passengerType,
      'is_admin': isAdmin,
      'email_verified_at': emailVerifiedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  String get displayName => '$fullName $lastName';

  double get discountPercentage {
    switch (passengerType) {
      case 'student':
      case 'senior_citizen':
      case 'pwd':
        return 0.20;
      default:
        return 0.00;
    }
  }

  String get passengerTypeDisplay {
    switch (passengerType) {
      case 'student':
        return 'Student';
      case 'senior_citizen':
        return 'Senior Citizen';
      case 'pwd':
        return 'PWD';
      default:
        return 'Regular';
    }
  }
}
