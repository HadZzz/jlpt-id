import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'providers/learning_provider.dart';
import 'providers/theme_provider.dart';
import 'services/data_service.dart';
import 'utils/app_theme.dart';
import 'models/jlpt_item.dart';

void main() {
  runApp(const NihongoMasterApp());
}

class NihongoMasterApp extends StatelessWidget {
  const NihongoMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LearningProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Nihongo Master',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            home: const AppInitializer(),
          );
        },
      ),
    );
  }
}

class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  bool _isLoading = true;
  String _loadingMessage = 'アプリを初期化中...';

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      setState(() {
        _loadingMessage = 'データを読み込み中...';
      });

      final dataService = DataService();
      final provider = Provider.of<LearningProvider>(context, listen: false);

      // Load all data with detailed debugging
      print('🚀 MAIN: Starting to load data...');
      
      print('📚 MAIN: Loading vocabulary for all levels...');
      final allVocabulary = <JLPTItem>[];
      
      // Load vocabulary for all JLPT levels
      for (final level in ['N5', 'N4', 'N3', 'N2', 'N1']) {
        print('📚 MAIN: Loading vocabulary for level $level...');
        final levelVocab = await dataService.loadVocabulary(level: level);
        print('📚 MAIN: Level $level vocabulary loaded: ${levelVocab.length} items');
        allVocabulary.addAll(levelVocab);
      }
      
      print('📚 MAIN: Total vocabulary loaded: ${allVocabulary.length} items');
      if (allVocabulary.isNotEmpty) {
        print('📚 MAIN: First vocabulary item: ${allVocabulary.first.japanese} (${allVocabulary.first.reading}) - ${allVocabulary.first.meaning}');
        print('📚 MAIN: Last vocabulary item: ${allVocabulary.last.japanese} (${allVocabulary.last.reading}) - ${allVocabulary.last.meaning}');
      }
      final vocabulary = allVocabulary;
      
      print('🈳 MAIN: Loading kanji for all levels...');
      final allKanji = <JLPTItem>[];
      
      // Load kanji for all JLPT levels
      for (final level in ['N5', 'N4', 'N3', 'N2', 'N1']) {
        print('🈳 MAIN: Loading kanji for level $level...');
        final levelKanji = await dataService.loadKanji(level: level);
        print('🈳 MAIN: Level $level kanji loaded: ${levelKanji.length} items');
        allKanji.addAll(levelKanji);
      }
      
      print('🈳 MAIN: Total kanji loaded: ${allKanji.length} items');
      if (allKanji.isNotEmpty) {
        print('🈳 MAIN: First kanji item: ${allKanji.first.japanese} (${allKanji.first.reading}) - ${allKanji.first.meaning}');
        print('🈳 MAIN: Last kanji item: ${allKanji.last.japanese} (${allKanji.last.reading}) - ${allKanji.last.meaning}');
      }
      final kanji = allKanji;
      
      print('🔤 MAIN: Loading hiragana...');
      final hiragana = await dataService.loadHiragana();
      print('🔤 MAIN: Hiragana loaded: ${hiragana.length} items');
      if (hiragana.isNotEmpty) {
        print('🔤 MAIN: First hiragana item: ${hiragana.first.japanese} (${hiragana.first.reading}) - ${hiragana.first.meaning}');
      }
      
      print('🔤 MAIN: Loading katakana...');
      final katakana = await dataService.loadKatakana();
      print('🔤 MAIN: Katakana loaded: ${katakana.length} items');
      if (katakana.isNotEmpty) {
        print('🔤 MAIN: First katakana item: ${katakana.first.japanese} (${katakana.first.reading}) - ${katakana.first.meaning}');
      }
      
      print('📚 MAIN: Loading radicals...');
      final radicals = await dataService.loadRadicals();
      print('📚 MAIN: Radicals loaded: ${radicals.length} items');
      if (radicals.isNotEmpty) {
        print('📚 MAIN: First radical item: ${radicals.first.japanese} (${radicals.first.reading}) - ${radicals.first.meaning}');
      }

      // Initialize provider with data
      print('🔄 MAIN: Loading data into provider...');
      provider.loadVocabulary(vocabulary);
      print('✅ MAIN: Vocabulary loaded into provider: ${provider.vocabulary.length} items');
      
      provider.loadKanji(kanji);
      print('✅ MAIN: Kanji loaded into provider: ${provider.kanji.length} items');
      
      provider.loadHiragana(hiragana);
      print('✅ MAIN: Hiragana loaded into provider: ${provider.hiragana.length} items');
      
      provider.loadKatakana(katakana);
      print('✅ MAIN: Katakana loaded into provider: ${provider.katakana.length} items');
      
      provider.loadRadicals(radicals);
      print('✅ MAIN: Radicals loaded into provider: ${provider.radicals.length} items');
      
      // Test provider data access
      print('🧪 MAIN: Testing provider data access...');
      final n5Vocab = provider.getItemsByDifficulty('vocabulary', 'N5');
      print('🧪 MAIN: N5 vocabulary items from provider: ${n5Vocab.length}');
      if (n5Vocab.isNotEmpty) {
        print('🧪 MAIN: First N5 vocab from provider: ${n5Vocab.first.japanese} (${n5Vocab.first.reading}) - ${n5Vocab.first.meaning}');
      }
      
      print('✅ MAIN: All data loaded into provider successfully!');

      setState(() {
        _loadingMessage = '完了！';
      });

      // Small delay to show completion message
      await Future.delayed(const Duration(milliseconds: 500));

      setState(() {
        _isLoading = false;
      });
    } catch (e, stackTrace) {
      print('❌ MAIN: Error during initialization: $e');
      print('❌ MAIN: Stack trace: $stackTrace');
      setState(() {
        _loadingMessage = 'エラーが発生しました: $e';
      });
      
      // Still proceed to home screen after error
      await Future.delayed(const Duration(seconds: 3));
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppTheme.paperWhite,
                AppTheme.brushGray.withOpacity(0.1),
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Zen app logo with calligraphy style
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: AppTheme.paperWhite,
                    borderRadius: BorderRadius.circular(70),
                    border: Border.all(
                      color: AppTheme.inkBlack.withOpacity(0.15),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.auto_stories_outlined,
                    size: 70,
                    color: AppTheme.inkBlack.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 40),
                
                // App name with calligraphy style
                Text(
                  'Nihongo Master',
                  style: AppTheme.calligraphyTitle.copyWith(
                    fontSize: 36,
                    letterSpacing: 2.0,
                    color: AppTheme.inkBlack,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '日本語学習アプリ',
                  style: AppTheme.kanjiCalligraphy.copyWith(
                    fontSize: 18,
                    letterSpacing: 3.0,
                    color: AppTheme.brushGray,
                  ),
                ),
                const SizedBox(height: 60),
                
                // Zen loading indicator
                SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppTheme.inkBlack.withOpacity(0.6)),
                    backgroundColor: AppTheme.inkBlack.withOpacity(0.1),
                  ),
                ),
                const SizedBox(height: 24),
                
                // Loading message with brush text style
                Text(
                  _loadingMessage,
                  style: AppTheme.brushText.copyWith(
                    fontSize: 16,
                    color: AppTheme.brushGray,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return const HomeScreen();
  }
}