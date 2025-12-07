import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../services/wallet_service.dart';
import '../../models/event_model.dart';
import '../../models/bet_model.dart';
import '../../utils/constants.dart';
import '../../utils/validators.dart';
import '../../utils/date_formatter.dart';

class BettingScreen extends StatefulWidget {
  final EventModel event;

  const BettingScreen({super.key, required this.event});

  @override
  State<BettingScreen> createState() => _BettingScreenState();
}

class _BettingScreenState extends State<BettingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();
  final WalletService _walletService = WalletService();

  int _betAmount = AppConstants.minBetAmount;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _amountController.text = _betAmount.toString();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  int get _potentialWinnings => (_betAmount * widget.event.odds).round();

  Future<void> _placeBet() async {
    if (!_formKey.currentState!.validate()) return;

    final userId = _authService.currentUser?.uid;
    if (userId == null) return;

    // Validate event has proper ID
    if (widget.event.id.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Error: Event data is invalid. Please check Firebase setup.'),
            backgroundColor: Color(AppConstants.errorColorValue),
          ),
        );
      }
      return;
    }

    // Check if user has enough credits
    final hasEnough = await _walletService.hasEnoughCredits(userId, _betAmount);
    if (!hasEnough) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Insufficient credits'),
            backgroundColor: Color(AppConstants.errorColorValue),
          ),
        );
      }
      return;
    }

    setState(() => _isLoading = true);

    try {
      final bet = BetModel(
        id: '',
        userId: userId,
        eventId: widget.event.id,
        eventTitle: widget.event.title,
        teamName: widget.event.teamName,
        stakeAmount: _betAmount,
        odds: widget.event.odds,
        potentialWinnings: _potentialWinnings,
        status: BetStatus.active,
        placedAt: DateTime.now(),
      );

      await _firestoreService.placeBet(bet);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('🎉 Bet placed! Potential winnings: $_potentialWinnings credits'),
            backgroundColor: Color(AppConstants.successColorValue),
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Color(AppConstants.errorColorValue),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Place Bet'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Event info
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(AppConstants.primaryColorValue),
                      Color(AppConstants.accentColorValue),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.event.teamName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.event.milestone,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildInfoChip('${widget.event.odds}x odds', Icons.trending_up),
                        const SizedBox(width: 12),
                        _buildInfoChip(
                          DateFormatter.formatCountdown(widget.event.endDate),
                          Icons.access_time,
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn().slideY(begin: 0.2, end: 0),

              const SizedBox(height: 32),

              // Bet amount
              const Text(
                'Bet Amount',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                validator: (value) => Validators.validateBetAmount(
                  value,
                  AppConstants.maxBetAmount,
                  AppConstants.minBetAmount,
                ),
                onChanged: (value) {
                  setState(() {
                    _betAmount = int.tryParse(value) ?? AppConstants.minBetAmount;
                  });
                },
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.monetization_on),
                  suffixText: 'credits',
                  hintText: 'Enter amount',
                ),
              ),

              const SizedBox(height: 16),

              // Slider
              Slider(
                value: _betAmount.toDouble(),
                min: AppConstants.minBetAmount.toDouble(),
                max: AppConstants.maxBetAmount.toDouble(),
                divisions: (AppConstants.maxBetAmount - AppConstants.minBetAmount) ~/ 10,
                label: _betAmount.toString(),
                onChanged: (value) {
                  setState(() {
                    _betAmount = value.round();
                    _amountController.text = _betAmount.toString();
                  });
                },
              ),

              const SizedBox(height: 32),

              // Potential winnings
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color(AppConstants.successColorValue).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                  border: Border.all(
                    color: Color(AppConstants.successColorValue),
                    width: 2,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Potential Winnings',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${DateFormatter.formatCredits(_potentialWinnings)} credits',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(AppConstants.successColorValue),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms).scale(),

              const SizedBox(height: 24),

              // No-loss reminder
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info, color: Colors.blue[700]),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Remember: You never lose your stake! You only win if the team succeeds.',
                        style: TextStyle(
                          color: Colors.blue[900],
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Place bet button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _placeBet,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'Place Bet',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.3, end: 0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
