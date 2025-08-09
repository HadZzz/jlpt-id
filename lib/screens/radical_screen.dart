import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../utils/app_theme.dart';

class RadicalScreen extends StatelessWidget {
  const RadicalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: AppTheme.getBackgroundColor(context),
        foregroundColor: AppTheme.getTextColor(context),
        title: Consumer<LearningProvider>(
          builder: (context, provider, child) {
            final totalRadicals = provider.radicals.length;
            return Text(
              '部首学習 ($totalRadicals radicals)',
              style: AppTheme.getCalligraphyTitle(context),
            );
          },
        ),
      ),
      body: Consumer<LearningProvider>(
        builder: (context, provider, child) {
          print('🔍 RADICAL_SCREEN: Building content');
          final radicalItems = provider.radicals;
          print('🔍 RADICAL_SCREEN: Got ${radicalItems.length} radical items');
          
          if (radicalItems.isEmpty) {
            print('❌ RADICAL_SCREEN: No items found, showing empty state');
            return _buildEmptyState();
          }

          print('✅ RADICAL_SCREEN: Showing ${radicalItems.length} radical items');
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 1.0,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: radicalItems.length,
            itemBuilder: (context, index) {
              final item = radicalItems[index];
              return GestureDetector(
                onTap: () => _showRadicalDetail(context, item),
                child: Container(
                  decoration: AppTheme.getCalligraphyCard(context).copyWith(
                    borderRadius: BorderRadius.circular(16),
                    border: item.isLearned
                        ? Border.all(color: AppTheme.bambooGreen, width: 2)
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        item.japanese,
                        style: AppTheme.getCalligraphyTitle(context).copyWith(
                          fontSize: 36,
                          color: AppTheme.sunsetOrange,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.reading,
                        style: AppTheme.getBrushText(context).copyWith(
                          fontSize: 10,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppTheme.darkMuted
                              : Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                      if (item.isLearned)
                        Container(
                          margin: const EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.check_circle,
                            color: AppTheme.bambooGreen,
                            size: 12,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Builder(
      builder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.sunsetOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Icon(
                Icons.auto_stories_rounded,
                size: 64,
                color: AppTheme.sunsetOrange,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '部首',
              style: AppTheme.getCalligraphyTitle(context).copyWith(
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'まだ部首が追加されていません',
              style: AppTheme.getBrushText(context).copyWith(
                fontSize: 16,
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppTheme.darkMuted
                    : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showRadicalDetail(BuildContext context, item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: AppTheme.getCardColor(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppTheme.darkMuted
                      : Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Radical character
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppTheme.sunsetGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item.japanese,
                  style: const TextStyle(
                    fontSize: 80,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Reading
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.sunsetOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item.reading,
                  style: AppTheme.getBrushText(context).copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.sunsetOrange,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Meaning
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppTheme.darkCard.withOpacity(0.5)
                      : Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '意味・説明',
                        style: AppTheme.getCalligraphyTitle(context).copyWith(
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item.meaning,
                        style: AppTheme.getBrushText(context).copyWith(
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                    label: const Text('閉じる'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Provider.of<LearningProvider>(context, listen: false)
                          .markAsLearned(item);
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.check_rounded),
                    label: const Text('覚えた'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.sunsetOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}