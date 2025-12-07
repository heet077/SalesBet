import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;
  final int credits;
  final List<String> followingTeams;
  final List<String> achievements;
  final DateTime createdAt;
  final bool isDarkMode;
  final bool notificationsEnabled;

  UserModel({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    required this.credits,
    required this.followingTeams,
    required this.achievements,
    required this.createdAt,
    this.isDarkMode = true,
    this.notificationsEnabled = true,
  });

  // Convert to Firestore document
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'credits': credits,
      'followingTeams': followingTeams,
      'achievements': achievements,
      'createdAt': Timestamp.fromDate(createdAt),
      'isDarkMode': isDarkMode,
      'notificationsEnabled': notificationsEnabled,
    };
  }

  // Create from Firestore document
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      displayName: map['displayName'] ?? '',
      photoUrl: map['photoUrl'],
      credits: map['credits'] ?? 0,
      followingTeams: List<String>.from(map['followingTeams'] ?? []),
      achievements: List<String>.from(map['achievements'] ?? []),
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      isDarkMode: map['isDarkMode'] ?? true,
      notificationsEnabled: map['notificationsEnabled'] ?? true,
    );
  }

  // Copy with method for updates
  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    int? credits,
    List<String>? followingTeams,
    List<String>? achievements,
    DateTime? createdAt,
    bool? isDarkMode,
    bool? notificationsEnabled,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      credits: credits ?? this.credits,
      followingTeams: followingTeams ?? this.followingTeams,
      achievements: achievements ?? this.achievements,
      createdAt: createdAt ?? this.createdAt,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}
