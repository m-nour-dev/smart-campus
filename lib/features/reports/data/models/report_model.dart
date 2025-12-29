import 'package:cloud_firestore/cloud_firestore.dart';

class ReportModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String department;
  final String userId;
  final String status;
  final Timestamp createdAt;
  final List<String> images;
  final double? lat;
  final double? lng;

  final bool isFromAdmin;
  final bool isEmergency;

  ReportModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.department,
    required this.userId,
    required this.status,
    required this.createdAt,
    required this.images,
    this.lat,
    this.lng,

    this.isFromAdmin = false,
    this.isEmergency = false,
  });
factory ReportModel.fromMap(Map<String, dynamic> map) {
  bool _asBool(dynamic v) {
    if (v is bool) return v;
    if (v is String) return v.toLowerCase() == 'true';
    if (v is num) return v != 0;
    return false;
  }

  return ReportModel(
    id: map['id'] ?? '',
    title: map['title'] ?? '',
    description: map['description'] ?? '',
    category: map['category'] ?? '',
    department: map['department'] ?? '',
    userId: map['userId'] ?? '',
    status: map['status'] ?? '',
    createdAt: (map['createdAt'] is Timestamp)
        ? map['createdAt'] as Timestamp
        : Timestamp.now(),
    images: List<String>.from(map['images'] ?? []),
    lat: (map['lat'] as num?)?.toDouble(),
    lng: (map['lng'] as num?)?.toDouble(),

    isFromAdmin: _asBool(map['isFromAdmin']),
    isEmergency: _asBool(map['isEmergency']),
  );
}

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'department': department,
      'userId': userId,
      'status': status,
      'createdAt': createdAt,
      'images': images,
      'lat': lat,
      'lng': lng,

      'isFromAdmin': isFromAdmin,
      'isEmergency': isEmergency,
    };
  }

  String get createdAtFormatted {
    final date = createdAt.toDate();
    return "${date.day.toString().padLeft(2, '0')} "
        "${_monthName(date.month)}, "
        "${date.hour.toString().padLeft(2, '0')}:"
        "${date.minute.toString().padLeft(2, '0')}";
  }

  String _monthName(int month) {
    const months = [
      "Ocak",
      "Şubat",
      "Mart",
      "Nisan",
      "Mayıs",
      "Haziran",
      "Temmuz",
      "Ağustos",
      "Eylül",
      "Ekim",
      "Kasım",
      "Aralık",
    ];
    return months[month - 1];
  }
}