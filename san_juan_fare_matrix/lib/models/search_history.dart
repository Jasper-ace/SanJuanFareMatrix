class SearchHistory {
  final int id;
  final int userId;
  final String origin;
  final String destination;
  final double fareAmount;
  final String passengerType;
  final DateTime createdAt;
  final DateTime updatedAt;

  SearchHistory({
    required this.id,
    required this.userId,
    required this.origin,
    required this.destination,
    required this.fareAmount,
    required this.passengerType,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SearchHistory.fromJson(Map<String, dynamic> json) {
    return SearchHistory(
      id: json['id'],
      userId: json['user_id'],
      origin: json['origin'],
      destination: json['destination'],
      fareAmount: double.parse(json['fare_amount'].toString()),
      passengerType: json['passenger_type'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'origin': origin,
      'destination': destination,
      'fare_amount': fareAmount,
      'passenger_type': passengerType,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  String get routeName => '$origin → $destination';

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
