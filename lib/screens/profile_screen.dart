import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/progress_ring.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: AppTheme.getBackgroundColor(context),
        foregroundColor: AppTheme.getTextColor(context),
        title: Text(
          'プロフィール',
          style: AppTheme.getCalligraphyTitle(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => _showSettings(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Consumer<LearningProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                // Profile header
                _buildProfileHeader(context, provider),
                const SizedBox(height: 30),
                
                // Statistics
                _buildStatistics(context, provider),
                const SizedBox(height: 30),
                
                // Achievements
                _buildAchievements(context, provider),
                const SizedBox(height: 30),
                
                // Settings
                _buildSettingsSection(context),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, LearningProvider provider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.oceanGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // Avatar
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(40),
            ),
            child: const Icon(
              Icons.person_rounded,
              size: 40,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          
          // Name
          const Text(
            '日本語学習者',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          
          // Level
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'N${provider.currentLevel} レベル',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics(BuildContext context, LearningProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '学習統計',
          style: AppTheme.getCalligraphyTitle(context).copyWith(
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: ProgressRing(
                progress: provider.overallProgress,
                title: '全体進捗',
                subtitle: '${(provider.overallProgress * 100).toInt()}%',
                color: AppTheme.indigoBlue,
                size: 80,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                '連続日数',
                '${provider.dailyStreak}日',
                Icons.local_fire_department_rounded,
                AppTheme.accentRed,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                '学習時間',
                '${provider.totalStudyTime}分',
                Icons.access_time_rounded,
                AppTheme.bambooGreen,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                '覚えた単語',
                '${provider.categoryProgress['vocabulary']}個',
                Icons.book_rounded,
                AppTheme.sunsetOrange,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Builder(
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.getCalligraphyCard(context),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: AppTheme.getCalligraphyTitle(context).copyWith(
                fontSize: 18,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: AppTheme.getBrushText(context).copyWith(
                fontSize: 12,
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppTheme.darkMuted
                    : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievements(BuildContext context, LearningProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '実績',
          style: AppTheme.getCalligraphyTitle(context).copyWith(
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 16),
        
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppTheme.getCalligraphyCard(context),
          child: Column(
            children: [
              _buildAchievementItem(
                '初心者',
                '最初の単語を覚えました',
                Icons.star_rounded,
                provider.categoryProgress['vocabulary']! > 0,
              ),
              const Divider(height: 24),
              _buildAchievementItem(
                '継続は力なり',
                '7日連続で学習しました',
                Icons.local_fire_department_rounded,
                provider.dailyStreak >= 7,
              ),
              const Divider(height: 24),
              _buildAchievementItem(
                '単語マスター',
                '100個の単語を覚えました',
                Icons.book_rounded,
                provider.categoryProgress['vocabulary']! >= 100,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementItem(String title, String description, IconData icon, bool isAchieved) {
    return Builder(
      builder: (context) => Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isAchieved ? AppTheme.bambooGreen : (Theme.of(context).brightness == Brightness.dark
                  ? AppTheme.darkMuted
                  : Colors.grey[300]),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isAchieved ? Icons.check_rounded : icon,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.getCalligraphyTitle(context).copyWith(
                    fontSize: 16,
                    color: isAchieved ? AppTheme.bambooGreen : (Theme.of(context).brightness == Brightness.dark
                        ? AppTheme.darkMuted
                        : Colors.grey[600]),
                  ),
                ),
                Text(
                  description,
                  style: AppTheme.getBrushText(context).copyWith(
                    fontSize: 12,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppTheme.darkMuted
                        : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          if (isAchieved)
            const Icon(
              Icons.verified_rounded,
              color: AppTheme.bambooGreen,
              size: 20,
            ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '設定',
          style: AppTheme.getCalligraphyTitle(context).copyWith(
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 16),
        
        Container(
          decoration: AppTheme.getCalligraphyCard(context),
          child: Column(
            children: [
              _buildSettingItem(
                '通知設定',
                '学習リマインダーを設定',
                Icons.notifications_rounded,
                () {},
              ),
              const Divider(height: 1),
              _buildSettingItem(
                'データのエクスポート',
                '学習データをバックアップ',
                Icons.download_rounded,
                () {},
              ),
              const Divider(height: 1),
              _buildSettingItem(
                'アプリについて',
                'バージョン情報とライセンス',
                Icons.info_rounded,
                () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return Builder(
      builder: (context) => ListTile(
        leading: Icon(icon, color: AppTheme.indigoBlue),
        title: Text(
          title,
          style: AppTheme.getBrushText(context).copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: AppTheme.getBrushText(context).copyWith(
            fontSize: 12,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppTheme.darkMuted
                : Colors.grey[600],
          ),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: Theme.of(context).brightness == Brightness.dark
              ? AppTheme.darkMuted
              : Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.getCardColor(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '設定',
              style: AppTheme.getCalligraphyTitle(context).copyWith(
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '設定機能は開発中です',
              style: AppTheme.getBrushText(context),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('閉じる'),
            ),
          ],
        ),
      ),
    );
  }
}