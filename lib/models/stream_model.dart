import 'package:cloud_firestore/cloud_firestore.dart';

class StreamModel {
  final String id;
  final String title;
  final String description;
  final String teamId;
  final String teamName;
  final String thumbnailUrl;
  final bool isLive;
  final int viewerCount;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? eventId; // Associated event if any

  StreamModel({
    required this.id,
    required this.title,
    required this.description,
    required this.teamId,
    required this.teamName,
    required this.thumbnailUrl,
    this.isLive = false,
    this.viewerCount = 0,
    required this.startedAt,
    this.endedAt,
    this.eventId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'teamId': teamId,
      'teamName': teamName,
      'thumbnailUrl': thumbnailUrl,
      'isLive': isLive,
      'viewerCount': viewerCount,
      'startedAt': Timestamp.fromDate(startedAt),
      'endedAt': endedAt != null ? Timestamp.fromDate(endedAt!) : null,
      'eventId': eventId,
    };
  }

  factory StreamModel.fromMap(Map<String, dynamic> map) {
    return StreamModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      teamId: map['teamId'] ?? '',
      teamName: map['teamName'] ?? '',
      thumbnailUrl: map['thumbnailUrl'] ?? '',
      isLive: map['isLive'] ?? false,
      viewerCount: map['viewerCount'] ?? 0,
      startedAt: (map['startedAt'] as Timestamp).toDate(),
      endedAt: map['endedAt'] != null && map['endedAt'] is Timestamp
          ? (map['endedAt'] as Timestamp).toDate() 
          : null,
      eventId: map['eventId'],
    );
  }

  StreamModel copyWith({
    String? id,
    String? title,
    String? description,
    String? teamId,
    String? teamName,
    String? thumbnailUrl,
    bool? isLive,
    int? viewerCount,
    DateTime? startedAt,
    DateTime? endedAt,
    String? eventId,
  }) {
    return StreamModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      teamId: teamId ?? this.teamId,
      teamName: teamName ?? this.teamName,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      isLive: isLive ?? this.isLive,
      viewerCount: viewerCount ?? this.viewerCount,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      eventId: eventId ?? this.eventId,
    );
  }
}

class ChatMessage {
  final String id;
  final String streamId;
  final String userId;
  final String userName;
  final String? userPhotoUrl;
  final String message;
  final DateTime timestamp;

  ChatMessage({
    required this.id,
    required this.streamId,
    required this.userId,
    required this.userName,
    this.userPhotoUrl,
    required this.message,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'streamId': streamId,
      'userId': userId,
      'userName': userName,
      'userPhotoUrl': userPhotoUrl,
      'message': message,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] ?? '',
      streamId: map['streamId'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      userPhotoUrl: map['userPhotoUrl'],
      message: map['message'] ?? '',
      timestamp: (map['timestamp'] as Timestamp).toDate(),
    );
  }
}
