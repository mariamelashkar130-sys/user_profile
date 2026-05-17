import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StatsCard extends StatelessWidget {
  final int followers;
  final int following;
  final int projects;
  final int likes;

  const StatsCard({
    super.key,
    required this.followers,
    required this.following,
    required this.projects,
    required this.likes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.divider),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      child: Row(
        children: [
          _buildStat('Followers', followers, AppTheme.accent),
          _buildDivider(),
          _buildStat('Following', following, AppTheme.success),
          _buildDivider(),
          _buildStat('Projects', projects, AppTheme.warning),
          _buildDivider(),
          _buildStat('Likes', likes, AppTheme.error),
        ],
      ),
    );
  }

  Widget _buildStat(String label, int value, Color color) {
    final String formatted = _formatNumber(value);
    return Expanded(
      child: Column(
        children: [
          Text(
            formatted,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 32,
      width: 1,
      color: AppTheme.divider,
    );
  }

  String _formatNumber(int n) {
    if (n >= 1000) {
      final double val = n / 1000;
      return '${val.toStringAsFixed(val.truncateToDouble() == val ? 0 : 1)}K';
    }
    return n.toString();
  }
}
