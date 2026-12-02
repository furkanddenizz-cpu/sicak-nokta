class SupportPoint {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String description;
  final String type;

  SupportPoint({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.type,
  });

  factory SupportPoint.fromMap(Map<dynamic, dynamic> map) {
    return SupportPoint(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      description: map['description'] ?? '',
      type: map['type'] ?? '',
    );
  }
}
