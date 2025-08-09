import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../providers/learning_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/learning_card.dart';
import '../widgets/progress_ring.dart';
import '../widgets/daily_streak_widget.dart';
import 'vocabulary_screen.dart';
import 'kanji_screen.dart';
import 'kana_screen.dart';
import 'radical_screen.dart';
import 'quiz_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    const HomeContent(),
    const VocabularyScreen(),
    const KanjiScreen(),
    const KanaScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppTheme.indigoBlue,
          unselectedItemColor: AppTheme.softGray,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'ホーム',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book_rounded),
              label: '単語',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.translate_rounded),
              label: '漢字',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.text_fields_rounded),
              label: 'かな',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'プロフィール',
            ),
          ],
        ),
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Consumer<LearningProvider>(
            builder: (context, provider, child) {
              return AnimationLimiter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: AnimationConfiguration.toStaggeredList(
                    duration: const Duration(milliseconds: 375),
                    childAnimationBuilder: (widget) => SlideAnimation(
                      horizontalOffset: 50.0,
                      child: FadeInAnimation(child: widget),
                    ),
                    children: [
                      // Header with greeting
                      _buildHeader(context),
                      const SizedBox(height: 30),
                      
                      // Daily streak and progress
                      _buildProgressSection(context, provider),
                      const SizedBox(height: 30),
                      
                      // Quick actions
                      _buildQuickActions(context),
                      const SizedBox(height: 30),
                      
                      // Learning categories
                      _buildLearningCategories(context, provider),
                      const SizedBox(height: 30),
                      
                      // Recent activity
                      _buildRecentActivity(context, provider),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppTheme.sakuraGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'おはようございます！',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '今日も一緒に日本語を学びましょう',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.wb_sunny_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection(BuildContext context, LearningProvider provider) {
    return Row(
      children: [
        Expanded(
          child: DailyStreakWidget(streak: provider.dailyStreak),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ProgressRing(
            progress: provider.overallProgress,
            title: '全体の進捗',
            subtitle: '${(provider.overallProgress * 100).toInt()}%',
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'クイックアクション',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                '復習',
                '間違えた問題を復習',
                Icons.refresh_rounded,
                AppTheme.accentRed,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const QuizScreen(mode: 'review'),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(
                context,
                'ランダム',
                'ランダムクイズ',
                Icons.shuffle_rounded,
                AppTheme.bambooGreen,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const QuizScreen(mode: 'random'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLearningCategories(BuildContext context, LearningProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '学習カテゴリー',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: LearningCard(
                    title: '単語',
                    subtitle: 'Vocabulary',
                    progress: provider.categoryProgress['vocabulary']! / 
                             (provider.categoryTotals['vocabulary']! > 0 
                              ? provider.categoryTotals['vocabulary']! : 1),
                    gradient: AppTheme.oceanGradient,
                    icon: Icons.book_rounded,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const VocabularyScreen(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: LearningCard(
                    title: '漢字',
                    subtitle: 'Kanji',
                    progress: provider.categoryProgress['kanji']! / 
                             (provider.categoryTotals['kanji']! > 0 
                              ? provider.categoryTotals['kanji']! : 1),
                    gradient: AppTheme.sakuraGradient,
                    icon: Icons.translate_rounded,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KanjiScreen(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: LearningCard(
                    title: 'ひらがな',
                    subtitle: 'Hiragana',
                    progress: provider.categoryProgress['hiragana']! / 
                             (provider.categoryTotals['hiragana']! > 0 
                              ? provider.categoryTotals['hiragana']! : 1),
                    gradient: AppTheme.bambooGradient,
                    icon: Icons.text_fields_rounded,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KanaScreen(initialTab: 0),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: LearningCard(
                    title: 'カタカナ',
                    subtitle: 'Katakana',
                    progress: provider.categoryProgress['katakana']! / 
                             (provider.categoryTotals['katakana']! > 0 
                              ? provider.categoryTotals['katakana']! : 1),
                    gradient: const LinearGradient(
                      colors: [AppTheme.sunsetOrange, Color(0xFFFED7AA)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    icon: Icons.text_fields_rounded,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KanaScreen(initialTab: 1),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Add radical card as a single card in the third row
            LearningCard(
              title: '部首',
              subtitle: 'Radicals',
              progress: provider.categoryProgress['radicals']! /
                       (provider.categoryTotals['radicals']! > 0
                        ? provider.categoryTotals['radicals']! : 1),
              gradient: AppTheme.sunsetGradient,
              icon: Icons.auto_stories_rounded,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RadicalScreen(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRecentActivity(BuildContext context, LearningProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '最近の活動',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildActivityItem(
                '今日の学習時間',
                '${provider.totalStudyTime}分',
                Icons.access_time_rounded,
                AppTheme.indigoBlue,
              ),
              const Divider(height: 24),
              _buildActivityItem(
                '連続学習日数',
                '${provider.dailyStreak}日',
                Icons.local_fire_department_rounded,
                AppTheme.accentRed,
              ),
              const Divider(height: 24),
              _buildActivityItem(
                '現在のレベル',
                'N${provider.currentLevel}',
                Icons.star_rounded,
                AppTheme.sunsetOrange,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivityItem(String title, String value, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}