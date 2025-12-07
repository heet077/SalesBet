import 'package:cloud_firestore/cloud_firestore.dart';

enum BetStatus { active, won, pending }

class BetModel {
  final String id;
  final String userId;
  final String eventId;
  final String eventTitle;
  final String teamName;
  final int stakeAmount;
  final double odds;
  final int potentialWinnings;
  final BetStatus status;
  final DateTime placedAt;
  final DateTime? settledAt;
  final int? actualWinnings;

  BetModel({
    required this.id,
    required this.userId,
    required this.eventId,
    required this.eventTitle,
    required this.teamName,
    required this.stakeAmount,
    required this.odds,
    required this.potentialWinnings,
    required this.status,
    required this.placedAt,
    this.settledAt,
    this.actualWinnings,
  });

  bool get isActive => status == BetStatus.active;
  bool get isWon => status == BetStatus.won;
  bool get isPending => status == BetStatus.pending;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'eventId': eventId,
      'eventTitle': eventTitle,
      'teamName': teamName,
      'stakeAmount': stakeAmount,
      'odds': odds,
      'potentialWinnings': potentialWinnings,
      'status': status.toString().split('.').last,
      'placedAt': Timestamp.fromDate(placedAt),
      'settledAt': settledAt != null ? Timestamp.fromDate(settledAt!) : null,
      'actualWinnings': actualWinnings,
    };
  }

  factory BetModel.fromMap(Map<String, dynamic> map) {
    return BetModel(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      eventId: map['eventId'] ?? '',
      eventTitle: map['eventTitle'] ?? '',
      teamName: map['teamName'] ?? '',
      stakeAmount: map['stakeAmount'] ?? 0,
      odds: (map['odds'] ?? 1.0).toDouble(),
      potentialWinnings: map['potentialWinnings'] ?? 0,
      status: BetStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
        orElse: () => BetStatus.pending,
      ),
      placedAt: (map['placedAt'] as Timestamp).toDate(),
      settledAt: map['settledAt'] != null 
          ? (map['settledAt'] as Timestamp).toDate() 
          : null,
      actualWinnings: map['actualWinnings'],
    );
  }

  BetModel copyWith({
    String? id,
    String? userId,
    String? eventId,
    String? eventTitle,
    String? teamName,
    int? stakeAmount,
    double? odds,
    int? potentialWinnings,
    BetStatus? status,
    DateTime? placedAt,
    DateTime? settledAt,
    int? actualWinnings,
  }) {
    return BetModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      eventId: eventId ?? this.eventId,
      eventTitle: eventTitle ?? this.eventTitle,
      teamName: teamName ?? this.teamName,
      stakeAmount: stakeAmount ?? this.stakeAmount,
      odds: odds ?? this.odds,
      potentialWinnings: potentialWinnings ?? this.potentialWinnings,
      status: status ?? this.status,
      placedAt: placedAt ?? this.placedAt,
      settledAt: settledAt ?? this.settledAt,
      actualWinnings: actualWinnings ?? this.actualWinnings,
    );
  }
}
