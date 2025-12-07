import 'package:cloud_firestore/cloud_firestore.dart';

class TeamModel {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String category; // e.g., "Sales", "Marketing", "Engineering"
  final int totalWins;
  final int totalEvents;
  final int followerCount;
  final double winRate;
  final int totalEarnings;
  final List<String> recentAchievements;
  final DateTime createdAt;

  TeamModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.category,
    this.totalWins = 0,
    this.totalEvents = 0,
    this.followerCount = 0,
    this.winRate = 0.0,
    this.totalEarnings = 0,
    this.recentAchievements = const [],
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'category': category,
      'totalWins': totalWins,
      'totalEvents': totalEvents,
      'followerCount': followerCount,
      'winRate': winRate,
      'totalEarnings': totalEarnings,
      'recentAchievements': recentAchievements,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory TeamModel.fromMap(Map<String, dynamic> map) {
    return TeamModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      category: map['category'] ?? '',
      totalWins: map['totalWins'] ?? 0,
      totalEvents: map['totalEvents'] ?? 0,
      followerCount: map['followerCount'] ?? 0,
      winRate: (map['winRate'] ?? 0.0).toDouble(),
      totalEarnings: map['totalEarnings'] ?? 0,
      recentAchievements: List<String>.from(map['recentAchievements'] ?? []),
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  TeamModel copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    String? category,
    int? totalWins,
    int? totalEvents,
    int? followerCount,
    double? winRate,
    int? totalEarnings,
    List<String>? recentAchievements,
    DateTime? createdAt,
  }) {
    return TeamModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      totalWins: totalWins ?? this.totalWins,
      totalEvents: totalEvents ?? this.totalEvents,
      followerCount: followerCount ?? this.followerCount,
      winRate: winRate ?? this.winRate,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      recentAchievements: recentAchievements ?? this.recentAchievements,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
