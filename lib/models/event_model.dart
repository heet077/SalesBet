import 'package:cloud_firestore/cloud_firestore.dart';

enum EventStatus { upcoming, live, completed, cancelled }

class EventModel {
  final String id;
  final String title;
  final String description;
  final String teamId;
  final String teamName;
  final String teamImageUrl;
  final String milestone; // e.g., "Close 100 deals in Q4"
  final int targetValue;
  final int currentValue;
  final DateTime startDate;
  final DateTime endDate;
  final EventStatus status;
  final double odds; // Multiplier for winnings (e.g., 1.5x, 2.0x)
  final int totalBets;
  final int totalStaked;
  final String? streamId; // Link to live stream if available

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.teamId,
    required this.teamName,
    required this.teamImageUrl,
    required this.milestone,
    required this.targetValue,
    this.currentValue = 0,
    required this.startDate,
    required this.endDate,
    required this.status,
    this.odds = 1.5,
    this.totalBets = 0,
    this.totalStaked = 0,
    this.streamId,
  });

  double get progress => currentValue / targetValue;
  bool get isLive => status == EventStatus.live;
  bool get isCompleted => status == EventStatus.completed;
  bool get isSuccessful => currentValue >= targetValue;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'teamId': teamId,
      'teamName': teamName,
      'teamImageUrl': teamImageUrl,
      'milestone': milestone,
      'targetValue': targetValue,
      'currentValue': currentValue,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'status': status.toString().split('.').last,
      'odds': odds,
      'totalBets': totalBets,
      'totalStaked': totalStaked,
      'streamId': streamId,
    };
  }

  factory EventModel.fromMap(Map<String, dynamic> map) {
    return EventModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      teamId: map['teamId'] ?? '',
      teamName: map['teamName'] ?? '',
      teamImageUrl: map['teamImageUrl'] ?? '',
      milestone: map['milestone'] ?? '',
      targetValue: map['targetValue'] ?? 0,
      currentValue: map['currentValue'] ?? 0,
      startDate: (map['startDate'] as Timestamp).toDate(),
      endDate: (map['endDate'] as Timestamp).toDate(),
      status: EventStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
        orElse: () => EventStatus.upcoming,
      ),
      odds: (map['odds'] ?? 1.5).toDouble(),
      totalBets: map['totalBets'] ?? 0,
      totalStaked: map['totalStaked'] ?? 0,
      streamId: map['streamId'],
    );
  }

  EventModel copyWith({
    String? id,
    String? title,
    String? description,
    String? teamId,
    String? teamName,
    String? teamImageUrl,
    String? milestone,
    int? targetValue,
    int? currentValue,
    DateTime? startDate,
    DateTime? endDate,
    EventStatus? status,
    double? odds,
    int? totalBets,
    int? totalStaked,
    String? streamId,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      teamId: teamId ?? this.teamId,
      teamName: teamName ?? this.teamName,
      teamImageUrl: teamImageUrl ?? this.teamImageUrl,
      milestone: milestone ?? this.milestone,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      odds: odds ?? this.odds,
      totalBets: totalBets ?? this.totalBets,
      totalStaked: totalStaked ?? this.totalStaked,
      streamId: streamId ?? this.streamId,
    );
  }
}
