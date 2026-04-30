import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  static const List<Map<String, dynamic>> _players = [
    {'name': 'Alt+F4rqday', 'rating': 2500},
    {'name': 'BrainMaster', 'rating': 2340},
    {'name': 'QuizKing', 'rating': 2100},
    {'name': 'Smarty', 'rating': 1980},
    {'name': 'Genius', 'rating': 1870},
    {'name': 'Игрок', 'rating': 1250},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Text('Лидерборд', style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _players.length,
        itemBuilder: (context, i) {
          final p = _players[i];
          final isMe = p['name'] == 'Игрок';
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color:
                  isMe ? AppTheme.primary.withOpacity(0.2) : AppTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: isMe ? Border.all(color: AppTheme.primary) : null,
            ),
            child: Row(
              children: [
                Text(
                  '${i + 1}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: i == 0 ? AppTheme.warning : AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    p['name'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '${p['rating']} pts',
                  style: const TextStyle(
                    color: AppTheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
