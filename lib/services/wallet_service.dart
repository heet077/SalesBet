import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../utils/constants.dart';
import 'firestore_service.dart';

class WalletService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirestoreService _firestoreService = FirestoreService();

  // Add credits (no-loss mechanic - credits can only increase)
  Future<void> addCredits({
    required String userId,
    required int amount,
    required String reason,
  }) async {
    if (amount <= 0) {
      throw 'Amount must be positive';
    }

    // Update user credits
    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .update({
      'credits': FieldValue.increment(amount),
    });

    // Record transaction
    await _firestoreService.addTransaction(
      userId: userId,
      type: 'credit',
      amount: amount,
      description: reason,
    );
  }

  // Process bet winnings
  Future<void> processWinnings({
    required String userId,
    required String betId,
    required int winnings,
    required String eventTitle,
  }) async {
    await addCredits(
      userId: userId,
      amount: winnings,
      reason: 'Won bet on $eventTitle',
    );
  }

  // Award achievement credits
  Future<void> awardAchievementCredits({
    required String userId,
    required String achievementId,
    required int credits,
  }) async {
    // Add achievement to user
    await _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .update({
      'achievements': FieldValue.arrayUnion([achievementId]),
    });

    // Award credits
    await addCredits(
      userId: userId,
      amount: credits,
      reason: 'Achievement unlocked',
    );
  }

  // Check if user has enough credits for a bet
  Future<bool> hasEnoughCredits(String userId, int amount) async {
    final doc = await _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .get();

    if (doc.exists) {
      final user = UserModel.fromMap(doc.data()!);
      return user.credits >= amount;
    }

    return false;
  }

  // Get user's current credit balance
  Future<int> getCreditBalance(String userId) async {
    final doc = await _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .get();

    if (doc.exists) {
      final user = UserModel.fromMap(doc.data()!);
      return user.credits;
    }

    return 0;
  }

  // Note: We intentionally do NOT have a deductCredits method
  // This enforces the "no-loss" mechanic - credits can only be added, never removed
}
