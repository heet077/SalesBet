import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/team_model.dart';
import '../models/event_model.dart';
import '../models/bet_model.dart';
import '../models/stream_model.dart';
import '../utils/constants.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ========== USER OPERATIONS ==========

  Future<void> updateUserProfile(UserModel user) async {
    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(user.id)
        .update(user.toMap());
  }

  Stream<UserModel?> getUserStream(String userId) {
    return _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .snapshots()
        .map((doc) => doc.exists ? UserModel.fromMap(doc.data()!) : null);
  }

  Future<void> followTeam(String userId, String teamId) async {
    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .update({
      'followingTeams': FieldValue.arrayUnion([teamId]),
    });

    // Increment team follower count
    await _firestore
        .collection(AppConstants.teamsCollection)
        .doc(teamId)
        .update({
      'followerCount': FieldValue.increment(1),
    });
  }

  Future<void> unfollowTeam(String userId, String teamId) async {
    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .update({
      'followingTeams': FieldValue.arrayRemove([teamId]),
    });

    // Decrement team follower count
    await _firestore
        .collection(AppConstants.teamsCollection)
        .doc(teamId)
        .update({
      'followerCount': FieldValue.increment(-1),
    });
  }

  // ========== TEAM OPERATIONS ==========

  Stream<List<TeamModel>> getTeamsStream() {
    return _firestore
        .collection(AppConstants.teamsCollection)
        .orderBy('followerCount', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TeamModel.fromMap(doc.data()))
            .toList());
  }

  Stream<TeamModel?> getTeamStream(String teamId) {
    return _firestore
        .collection(AppConstants.teamsCollection)
        .doc(teamId)
        .snapshots()
        .map((doc) => doc.exists ? TeamModel.fromMap(doc.data()!) : null);
  }

  Future<List<TeamModel>> getTeamsByIds(List<String> teamIds) async {
    if (teamIds.isEmpty) return [];

    final snapshot = await _firestore
        .collection(AppConstants.teamsCollection)
        .where(FieldPath.documentId, whereIn: teamIds)
        .get();

    return snapshot.docs.map((doc) => TeamModel.fromMap(doc.data())).toList();
  }

  // ========== EVENT OPERATIONS ==========

  Stream<List<EventModel>> getEventsStream({EventStatus? status}) {
    Query query = _firestore.collection(AppConstants.eventsCollection);

    if (status != null) {
      query = query.where('status', isEqualTo: status.toString().split('.').last);
    }

    return query
        .orderBy('startDate', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => EventModel.fromMap(doc.data() as Map<String, dynamic>))
            .toList());
  }

  Stream<EventModel?> getEventStream(String eventId) {
    return _firestore
        .collection(AppConstants.eventsCollection)
        .doc(eventId)
        .snapshots()
        .map((doc) => doc.exists ? EventModel.fromMap(doc.data()!) : null);
  }

  Future<List<EventModel>> getEventsByTeam(String teamId) async {
    final snapshot = await _firestore
        .collection(AppConstants.eventsCollection)
        .where('teamId', isEqualTo: teamId)
        .orderBy('startDate', descending: true)
        .limit(10)
        .get();

    return snapshot.docs
        .map((doc) => EventModel.fromMap(doc.data()))
        .toList();
  }

  // ========== BET OPERATIONS ==========

  Future<String> placeBet(BetModel bet) async {
    // Create a new document reference to get the ID
    final docRef = _firestore.collection(AppConstants.betsCollection).doc();
    
    // Create bet with the generated ID
    final betWithId = BetModel(
      id: docRef.id,
      userId: bet.userId,
      eventId: bet.eventId,
      eventTitle: bet.eventTitle,
      teamName: bet.teamName,
      stakeAmount: bet.stakeAmount,
      odds: bet.odds,
      potentialWinnings: bet.potentialWinnings,
      status: bet.status,
      placedAt: bet.placedAt,
    );
    
    // Save the bet
    await docRef.set(betWithId.toMap());

    // Update event stats
    await _firestore
        .collection(AppConstants.eventsCollection)
        .doc(bet.eventId)
        .update({
      'totalBets': FieldValue.increment(1),
      'totalStaked': FieldValue.increment(bet.stakeAmount),
    });

    // Create transaction record for bet placement
    // NOTE: Credits are NOT deducted - this is just for tracking
    await addTransaction(
      userId: bet.userId,
      type: 'bet_placed',
      amount: 0, // No credits deducted (win but never lose!)
      description: 'Placed bet on ${bet.eventTitle} (${bet.stakeAmount} credits staked)',
    );

    return docRef.id;
  }

  Stream<List<BetModel>> getUserBetsStream(String userId) {
    return _firestore
        .collection(AppConstants.betsCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('placedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => BetModel.fromMap(doc.data()))
            .toList());
  }

  Future<void> updateBetStatus(String betId, BetStatus status, int? winnings) async {
    await _firestore
        .collection(AppConstants.betsCollection)
        .doc(betId)
        .update({
      'status': status.toString().split('.').last,
      'settledAt': Timestamp.now(),
      'actualWinnings': winnings,
    });
  }

  // ========== STREAM OPERATIONS ==========

  Stream<List<StreamModel>> getLiveStreamsStream() {
    return _firestore
        .collection(AppConstants.streamsCollection)
        .where('isLive', isEqualTo: true)
        .orderBy('viewerCount', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => StreamModel.fromMap(doc.data()))
            .toList());
  }

  Stream<StreamModel?> getStreamStream(String streamId) {
    return _firestore
        .collection(AppConstants.streamsCollection)
        .doc(streamId)
        .snapshots()
        .map((doc) => doc.exists ? StreamModel.fromMap(doc.data()!) : null);
  }

  // ========== CHAT OPERATIONS ==========

  Future<void> sendChatMessage(ChatMessage message) async {
    await _firestore
        .collection(AppConstants.chatCollection)
        .add(message.toMap());
  }

  Stream<List<ChatMessage>> getChatMessagesStream(String streamId) {
    return _firestore
        .collection(AppConstants.chatCollection)
        .where('streamId', isEqualTo: streamId)
        .orderBy('timestamp', descending: false)
        .limit(100)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ChatMessage.fromMap(doc.data()))
            .toList());
  }

  // ========== TRANSACTION OPERATIONS ==========

  Future<void> addTransaction({
    required String userId,
    required String type,
    required int amount,
    required String description,
  }) async {
    await _firestore
        .collection(AppConstants.transactionsCollection)
        .add({
      'userId': userId,
      'type': type,
      'amount': amount,
      'description': description,
      'timestamp': Timestamp.now(),
    });
  }

  Stream<List<Map<String, dynamic>>> getTransactionsStream(String userId) {
    return _firestore
        .collection(AppConstants.transactionsCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => doc.data())
            .toList());
  }
}
