import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../utils/app_theme.dart';

class KanaScreen extends StatelessWidget {
  final int initialTab;
  
  const KanaScreen({super.key, this.initialTab = 0});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: initialTab,
      child: Scaffold(
        appBar: AppBar(
          title: Consumer<LearningProvider>(
            builder: (context, provider, child) {
              final totalHiragana = provider.hiragana.length;
              final totalKatakana = provider.katakana.length;
              return Text('かな学習 (ひ:$totalHiragana カ:$totalKatakana)');
            },
          ),
          bottom: TabBar(
            labelColor: AppTheme.indigoBlue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppTheme.indigoBlue,
            tabs: [
              Consumer<LearningProvider>(
                builder: (context, provider, child) {
                  final count = provider.hiragana.length;
                  return Tab(text: 'ひらがな ($count)');
                },
              ),
              Consumer<LearningProvider>(
                builder: (context, provider, child) {
                  final count = provider.katakana.length;
                  return Tab(text: 'カタカナ ($count)');
                },
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _KanaContent(type: 'hiragana'),
            _KanaContent(type: 'katakana'),
          ],
        ),
      ),
    );
  }
}

class _KanaContent extends StatelessWidget {
  final String type;
  
  const _KanaContent({required this.type});

  @override
  Widget build(BuildContext context) {
    return Consumer<LearningProvider>(
      builder: (context, provider, child) {
        print('🔍 KANA_SCREEN: Building content for $type');
        final kanaItems = type == 'hiragana' ? provider.hiragana : provider.katakana;
        print('🔍 KANA_SCREEN: Got ${kanaItems.length} items for $type');
        
        if (kanaItems.isEmpty) {
          print('❌ KANA_SCREEN: No items found for $type, showing empty state');
          return _buildEmptyState(type);
        }

        print('✅ KANA_SCREEN: Showing ${kanaItems.length} items for $type');
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            childAspectRatio: 1.0,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: kanaItems.length,
          itemBuilder: (context, index) {
            final item = kanaItems[index];
            return GestureDetector(
              onTap: () => _showKanaDetail(context, item),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                  border: item.isLearned
                      ? Border.all(color: AppTheme.bambooGreen, width: 2)
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.japanese,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.indigoBlue,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.reading,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(String kanaType) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.text_fields_rounded,
            size: 64,
            color: kanaType == 'hiragana' ? AppTheme.bambooGreen : AppTheme.sunsetOrange,
          ),
          const SizedBox(height: 16),
          Text(
            kanaType == 'hiragana' ? 'ひらがな' : 'カタカナ',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'まだ文字が追加されていません',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  void _showKanaDetail(BuildContext context, item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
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
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Kana character
            Center(
              child: Text(
                item.japanese,
                style: const TextStyle(
                  fontSize: 120,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.indigoBlue,
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Reading
            Center(
              child: Text(
                item.reading,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.sakuraPink,
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Meaning
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.bambooGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                item.meaning,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            
            const Spacer(),
            
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                    label: const Text('閉じる'),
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