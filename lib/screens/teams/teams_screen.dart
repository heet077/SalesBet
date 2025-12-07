import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../services/firestore_service.dart';
import '../../services/auth_service.dart';
import '../../models/team_model.dart';
import '../../models/user_model.dart';
import '../../utils/constants.dart';

class TeamsScreen extends StatefulWidget {
  const TeamsScreen({super.key});

  @override
  State<TeamsScreen> createState() => _TeamsScreenState();
}

class _TeamsScreenState extends State<TeamsScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    final userId = _authService.currentUser?.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Teams'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: StreamBuilder<List<TeamModel>>(
        stream: _firestoreService.getTeamsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('👥', style: TextStyle(fontSize: 64)),
                  const SizedBox(height: 16),
                  const Text(
                    'No Teams Yet',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Teams will appear here',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          return StreamBuilder<UserModel?>(
            stream: userId != null ? _firestoreService.getUserStream(userId) : null,
            builder: (context, userSnapshot) {
              final followingTeams = userSnapshot.data?.followingTeams ?? [];

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  final team = snapshot.data![index];
                  final isFollowing = followingTeams.contains(team.id);

                  return _buildTeamCard(team, isFollowing, userId);
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildTeamCard(TeamModel team, bool isFollowing, String? userId) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Team avatar
            CircleAvatar(
              radius: 32,
              backgroundImage: team.imageUrl.isNotEmpty
                  ? CachedNetworkImageProvider(team.imageUrl)
                  : null,
              child: team.imageUrl.isEmpty
                  ? const Icon(Icons.groups, size: 32)
                  : null,
            ),
            const SizedBox(width: 16),
            // Team info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    team.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    team.category,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildStat('${team.totalWins}W', Icons.emoji_events),
                      const SizedBox(width: 16),
                      _buildStat('${team.followerCount}', Icons.people),
                      const SizedBox(width: 16),
                      _buildStat('${(team.winRate * 100).toStringAsFixed(0)}%', Icons.trending_up),
                    ],
                  ),
                ],
              ),
            ),
            // Follow button
            if (userId != null)
              ElevatedButton(
                onPressed: () async {
                  if (isFollowing) {
                    await _firestoreService.unfollowTeam(userId, team.id);
                  } else {
                    await _firestoreService.followTeam(userId, team.id);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isFollowing
                      ? Colors.grey[300]
                      : Color(AppConstants.primaryColorValue),
                  foregroundColor: isFollowing ? Colors.black : Colors.white,
                ),
                child: Text(isFollowing ? 'Following' : 'Follow'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String value, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
