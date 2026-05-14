class FareMatrix {
  final int id;
  final String origin;
  final String destination;
  final double regularFare;
  final double studentFare;
  final double seniorFare;
  final double pwdFare;
  final DateTime createdAt;
  final DateTime updatedAt;

  FareMatrix({
    required this.id,
    required this.origin,
    required this.destination,
    required this.regularFare,
    required this.studentFare,
    required this.seniorFare,
    required this.pwdFare,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FareMatrix.fromJson(Map<String, dynamic> json) {
    return FareMatrix(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      origin: json['origin']?.toString() ?? '',
      destination: json['destination']?.toString() ?? '',
      regularFare:
          double.tryParse(json['regular_fare']?.toString() ?? '0') ?? 0.0,
      studentFare:
          double.tryParse(json['student_fare']?.toString() ?? '0') ?? 0.0,
      seniorFare:
          double.tryParse(json['senior_fare']?.toString() ?? '0') ?? 0.0,
      pwdFare: double.tryParse(json['pwd_fare']?.toString() ?? '0') ?? 0.0,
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
      'origin': origin,
      'destination': destination,
      'regular_fare': regularFare,
      'student_fare': studentFare,
      'senior_fare': seniorFare,
      'pwd_fare': pwdFare,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  double getFareByType(String passengerType) {
    switch (passengerType) {
      case 'student':
        return studentFare;
      case 'senior_citizen':
        return seniorFare;
      case 'pwd':
        return pwdFare;
      default:
        return regularFare;
    }
  }

  String get routeName => '$origin → $destination';
}
