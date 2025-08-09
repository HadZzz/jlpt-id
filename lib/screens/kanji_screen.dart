import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../utils/app_theme.dart';

class KanjiScreen extends StatefulWidget {
  const KanjiScreen({super.key});

  @override
  State<KanjiScreen> createState() => _KanjiScreenState();
}

class _KanjiScreenState extends State<KanjiScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  final List<String> _levels = ['N5', 'N4', 'N3', 'N2', 'N1'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _levels.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<LearningProvider>(
          builder: (context, provider, child) {
            final totalKanji = provider.kanji.length;
            return Text('漢字学習 ($totalKanji items)');
          },
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: AppTheme.indigoBlue,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppTheme.indigoBlue,
          tabs: _levels.map((level) => Consumer<LearningProvider>(
            builder: (context, provider, child) {
              final count = provider.getItemsByDifficulty('kanji', level).length;
              return Tab(text: '$level ($count)');
            },
          )).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _levels.map((level) => _buildLevelContent(level)).toList(),
      ),
    );
  }

  Widget _buildLevelContent(String level) {
    return Consumer<LearningProvider>(
      builder: (context, provider, child) {
        print('🔍 KANJI_SCREEN: Building level content for $level');
        final kanjiItems = provider.getItemsByDifficulty('kanji', level);
        print('🔍 KANJI_SCREEN: Got ${kanjiItems.length} items for level $level');
        
        if (kanjiItems.isEmpty) {
          print('❌ KANJI_SCREEN: No items found for level $level, showing empty state');
          return _buildEmptyState(level);
        }

        print('✅ KANJI_SCREEN: Showing ${kanjiItems.length} items for level $level');
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: kanjiItems.length,
          itemBuilder: (context, index) {
            final item = kanjiItems[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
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
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: AppTheme.sakuraGradient,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: Text(
                      item.japanese,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  item.japanese,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.reading,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.meaning,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.indigoBlue,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                trailing: item.isLearned
                    ? const Icon(
                        Icons.check_circle_rounded,
                        color: AppTheme.bambooGreen,
                      )
                    : Icon(
                        Icons.circle_outlined,
                        color: Colors.grey[400],
                      ),
                onTap: () => _showKanjiDetail(item),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(String level) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.softGray.withOpacity(0.3),
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Icon(
              Icons.translate_rounded,
              size: 64,
              color: AppTheme.softGray,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            '$level レベルの漢字',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.charcoalGray,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'まだ漢字が追加されていません',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  void _showKanjiDetail(item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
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
            
            // Kanji character
            Text(
              item.japanese,
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: AppTheme.indigoBlue,
              ),
            ),
            const SizedBox(height: 8),
            
            // Reading
            Text(
              item.reading,
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            
            // Meaning
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.sakuraPink.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                item.meaning,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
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