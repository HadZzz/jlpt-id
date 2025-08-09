import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../providers/learning_provider.dart';
import '../providers/theme_provider.dart';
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
          color: Theme.of(context).brightness == Brightness.dark
              ? AppTheme.darkCard
              : AppTheme.paperWhite,
          border: Border(
            top: BorderSide(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white.withOpacity(0.1)
                  : AppTheme.inkBlack.withOpacity(0.08),
              width: 1,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, -8),
            ),
          ],
        ),
        child: SafeArea(
          child: Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildZenNavItem(
                  Icons.home_outlined,
                  Icons.home_rounded,
                  'ホーム',
                  0,
                  Theme.of(context).brightness == Brightness.dark
                      ? AppTheme.darkText
                      : AppTheme.inkBlack,
                ),
                _buildZenNavItem(
                  Icons.book_outlined,
                  Icons.book_rounded,
                  '単語',
                  1,
                  AppTheme.indigoBlue,
                ),
                _buildZenNavItem(
                  Icons.translate_outlined,
                  Icons.translate_rounded,
                  '漢字',
                  2,
                  AppTheme.sakuraPink,
                ),
                _buildZenNavItem(
                  Icons.text_fields_outlined,
                  Icons.text_fields_rounded,
                  'かな',
                  3,
                  AppTheme.bambooGreen,
                ),
                _buildZenNavItem(
                  Icons.person_outline_rounded,
                  Icons.person_rounded,
                  'プロフィール',
                  4,
                  Theme.of(context).brightness == Brightness.dark
                      ? AppTheme.darkMuted
                      : AppTheme.brushGray,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildZenNavItem(
    IconData outlinedIcon,
    IconData filledIcon,
    String label,
    int index,
    Color color,
  ) {
    final isSelected = _currentIndex == index;
    
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: isSelected
            ? Border.all(color: color.withOpacity(0.2), width: 1)
            : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                isSelected ? filledIcon : outlinedIcon,
                key: ValueKey(isSelected),
                color: isSelected ? color : AppTheme.fadeInk,
                size: 22,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: AppTheme.getBrushText(context).copyWith(
                fontSize: 9,
                color: isSelected ? color : (Theme.of(context).brightness == Brightness.dark
                    ? AppTheme.darkMuted
                    : AppTheme.fadeInk),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                letterSpacing: 0.1,
                height: 1.0,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: AppTheme.getCalligraphyCard(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'おはようございます',
                      style: AppTheme.getCalligraphyTitle(context).copyWith(
                        fontSize: 26,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '今日も一緒に日本語を学びましょう',
                      style: AppTheme.getBrushText(context).copyWith(
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              // Dark Mode Toggle
              Consumer<ThemeProvider>(
                builder: (context, themeProvider, child) {
                  return GestureDetector(
                    onTap: () => themeProvider.toggleTheme(),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withOpacity(0.1)
                            : AppTheme.inkBlack.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.2)
                              : AppTheme.inkBlack.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: Icon(
                          isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                          key: ValueKey(isDark),
                          color: isDark ? AppTheme.darkText : AppTheme.brushGray,
                          size: 28,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Zen divider with brush stroke effect
          Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark ? [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.3),
                  Colors.white.withOpacity(0.1),
                ] : [
                  AppTheme.inkBlack.withOpacity(0.1),
                  AppTheme.inkBlack.withOpacity(0.3),
                  AppTheme.inkBlack.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(1),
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
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: AppTheme.calligraphyCard,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.accentRed.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppTheme.accentRed.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.local_fire_department_outlined,
                    color: AppTheme.accentRed,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '${provider.dailyStreak}',
                  style: AppTheme.calligraphyTitle.copyWith(
                    fontSize: 28,
                    color: AppTheme.accentRed,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '連続日数',
                  style: AppTheme.brushText.copyWith(
                    fontSize: 12,
                    color: AppTheme.fadeInk,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: AppTheme.calligraphyCard,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 64,
                      height: 64,
                      child: CircularProgressIndicator(
                        value: provider.overallProgress,
                        strokeWidth: 3,
                        backgroundColor: AppTheme.inkBlack.withOpacity(0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(AppTheme.bambooGreen),
                      ),
                    ),
                    Text(
                      '${(provider.overallProgress * 100).toInt()}%',
                      style: AppTheme.brushText.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.bambooGreen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  '全体の進捗',
                  style: AppTheme.brushText.copyWith(
                    fontSize: 12,
                    color: AppTheme.fadeInk,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 20),
          child: Text(
            'クイックアクション',
            style: AppTheme.calligraphyTitle.copyWith(
              fontSize: 20,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                '復習',
                '間違えた問題を復習',
                Icons.refresh_outlined,
                AppTheme.accentRed,
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const QuizScreen(mode: 'review'),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _buildActionCard(
                context,
                'ランダム',
                'ランダムクイズ',
                Icons.shuffle_outlined,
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
        padding: const EdgeInsets.all(24),
        decoration: AppTheme.calligraphyCard,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: color.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: AppTheme.calligraphyTitle.copyWith(
                fontSize: 18,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: AppTheme.brushText.copyWith(
                fontSize: 12,
                color: AppTheme.fadeInk,
                height: 1.4,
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
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 20),
          child: Text(
            '学習カテゴリー',
            style: AppTheme.calligraphyTitle.copyWith(
              fontSize: 20,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildZenLearningCard(
                    context,
                    '単語',
                    'Vocabulary',
                    provider.categoryProgress['vocabulary']! /
                             (provider.categoryTotals['vocabulary']! > 0
                              ? provider.categoryTotals['vocabulary']! : 1),
                    Icons.book_outlined,
                    AppTheme.indigoBlue,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const VocabularyScreen(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildZenLearningCard(
                    context,
                    '漢字',
                    'Kanji',
                    provider.categoryProgress['kanji']! /
                             (provider.categoryTotals['kanji']! > 0
                              ? provider.categoryTotals['kanji']! : 1),
                    Icons.translate_outlined,
                    AppTheme.sakuraPink,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KanjiScreen(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildZenLearningCard(
                    context,
                    'ひらがな',
                    'Hiragana',
                    provider.categoryProgress['hiragana']! /
                             (provider.categoryTotals['hiragana']! > 0
                              ? provider.categoryTotals['hiragana']! : 1),
                    Icons.text_fields_outlined,
                    AppTheme.bambooGreen,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KanaScreen(initialTab: 0),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildZenLearningCard(
                    context,
                    'カタカナ',
                    'Katakana',
                    provider.categoryProgress['katakana']! /
                             (provider.categoryTotals['katakana']! > 0
                              ? provider.categoryTotals['katakana']! : 1),
                    Icons.text_fields_outlined,
                    AppTheme.sunsetOrange,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KanaScreen(initialTab: 1),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Radical card as full width with special calligraphy design
            _buildZenRadicalCard(
              context,
              provider.categoryProgress['radicals']! /
                       (provider.categoryTotals['radicals']! > 0
                        ? provider.categoryTotals['radicals']! : 1),
              () => Navigator.push(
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

  Widget _buildZenLearningCard(
    BuildContext context,
    String title,
    String subtitle,
    double progress,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: AppTheme.calligraphyCard,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: color.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const Spacer(),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: AppTheme.brushText.copyWith(
                    fontSize: 12,
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: AppTheme.calligraphyTitle.copyWith(
                fontSize: 18,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: AppTheme.brushText.copyWith(
                fontSize: 12,
                color: AppTheme.fadeInk,
              ),
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: AppTheme.inkBlack.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildZenRadicalCard(
    BuildContext context,
    double progress,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppTheme.paperWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppTheme.inkBlack.withOpacity(0.15),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppTheme.brushGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(2, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.auto_stories_outlined,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '部首',
                    style: AppTheme.kanjiCalligraphy.copyWith(
                      fontSize: 24,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Radicals - 漢字の基本要素',
                    style: AppTheme.brushText.copyWith(
                      fontSize: 13,
                      color: AppTheme.fadeInk,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: progress,
                          backgroundColor: AppTheme.inkBlack.withOpacity(0.1),
                          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.inkBlack),
                          minHeight: 4,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: AppTheme.brushText.copyWith(
                          fontSize: 12,
                          color: AppTheme.inkBlack,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity(BuildContext context, LearningProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 20),
          child: Text(
            '最近の活動',
            style: AppTheme.calligraphyTitle.copyWith(
              fontSize: 20,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(32),
          decoration: AppTheme.calligraphyCard,
          child: Column(
            children: [
              _buildActivityItem(
                '今日の学習時間',
                '${provider.totalStudyTime}分',
                Icons.access_time_outlined,
                AppTheme.indigoBlue,
              ),
              const SizedBox(height: 24),
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.inkBlack.withOpacity(0.05),
                      AppTheme.inkBlack.withOpacity(0.15),
                      AppTheme.inkBlack.withOpacity(0.05),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildActivityItem(
                '連続学習日数',
                '${provider.dailyStreak}日',
                Icons.local_fire_department_outlined,
                AppTheme.accentRed,
              ),
              const SizedBox(height: 24),
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.inkBlack.withOpacity(0.05),
                      AppTheme.inkBlack.withOpacity(0.15),
                      AppTheme.inkBlack.withOpacity(0.05),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildActivityItem(
                '現在のレベル',
                'N${provider.currentLevel}',
                Icons.star_outlined,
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
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: color.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Text(
            title,
            style: AppTheme.brushText.copyWith(
              fontSize: 15,
              color: AppTheme.brushGray,
            ),
          ),
        ),
        Text(
          value,
          style: AppTheme.calligraphyTitle.copyWith(
            fontSize: 16,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}