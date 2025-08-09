import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/learning_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/flashcard_widget.dart';

class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen>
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
            final totalVocab = provider.vocabulary.length;
            return Text('単語学習 ($totalVocab items)');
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
              final count = provider.getItemsByDifficulty('vocabulary', level).length;
              return Tab(text: '$level ($count)');
            },
          )).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _levels.map((level) => _buildLevelContent(level)).toList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _startFlashcardSession(),
        backgroundColor: AppTheme.indigoBlue,
        icon: const Icon(Icons.play_arrow_rounded, color: Colors.white),
        label: const Text(
          'フラッシュカード開始',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildLevelContent(String level) {
    return Consumer<LearningProvider>(
      builder: (context, provider, child) {
        print('🔍 VOCABULARY_SCREEN: Building level content for $level');
        final vocabularyItems = provider.getItemsByDifficulty('vocabulary', level);
        print('🔍 VOCABULARY_SCREEN: Got ${vocabularyItems.length} items for level $level');
        
        if (vocabularyItems.isEmpty) {
          print('❌ VOCABULARY_SCREEN: No items found for level $level, showing empty state');
          return _buildEmptyState(level);
        }

        print('✅ VOCABULARY_SCREEN: Showing ${vocabularyItems.length} items for level $level');
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: vocabularyItems.length,
          itemBuilder: (context, index) {
            final item = vocabularyItems[index];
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
                    gradient: AppTheme.oceanGradient,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: Text(
                      item.japanese.substring(0, 1),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                title: Text(
                  item.japanese,
                  style: const TextStyle(
                    fontSize: 18,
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
                        fontSize: 14,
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
                onTap: () => _showVocabularyDetail(item),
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
              Icons.book_outlined,
              size: 64,
              color: AppTheme.softGray,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            '$level レベルの単語',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.charcoalGray,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'まだ単語が追加されていません',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _loadSampleData(level),
            icon: const Icon(Icons.download_rounded),
            label: const Text('サンプルデータを読み込む'),
          ),
        ],
      ),
    );
  }

  void _showVocabularyDetail(item) {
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
            
            // Japanese word
            Text(
              item.japanese,
              style: const TextStyle(
                fontSize: 32,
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
            const SizedBox(height: 24),
            
            // Examples
            if (item.examples.isNotEmpty) ...[
              const Text(
                '例文',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...item.examples.map((example) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  example,
                  style: const TextStyle(fontSize: 14),
                ),
              )),
            ],
            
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

  void _startFlashcardSession() {
    final provider = Provider.of<LearningProvider>(context, listen: false);
    final currentLevel = _levels[_tabController.index];
    final items = provider.getItemsByDifficulty('vocabulary', currentLevel);
    
    if (items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('このレベルには単語がありません'),
        ),
      );
      return;
    }
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FlashcardScreen(items: items),
      ),
    );
  }

  void _loadSampleData(String level) {
    // This would load sample vocabulary data
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$level レベルのサンプルデータを読み込み中...'),
      ),
    );
  }
}

// Placeholder for FlashcardScreen
class FlashcardScreen extends StatelessWidget {
  final List items;
  
  const FlashcardScreen({super.key, required this.items});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('フラッシュカード')),
      body: const Center(
        child: Text('フラッシュカード機能は開発中です'),
      ),
    );
  }
}