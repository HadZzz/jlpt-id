import 'package:flutter/material.dart';
import '../models/jlpt_item.dart';

class LearningProvider extends ChangeNotifier {
  // Current learning state
  int _currentLevel = 5; // N5 level
  int _dailyStreak = 0;
  int _totalStudyTime = 0; // in minutes
  double _overallProgress = 0.0;
  
  // Learning categories
  List<JLPTItem> _vocabulary = [];
  List<JLPTItem> _kanji = [];
  List<JLPTItem> _hiragana = [];
  List<JLPTItem> _katakana = [];
  List<JLPTItem> _radicals = [];
  
  // Current session
  List<JLPTItem> _currentSession = [];
  int _currentIndex = 0;
  int _correctAnswers = 0;
  int _totalAnswers = 0;
  
  // Getters
  int get currentLevel => _currentLevel;
  int get dailyStreak => _dailyStreak;
  int get totalStudyTime => _totalStudyTime;
  double get overallProgress => _overallProgress;
  
  List<JLPTItem> get vocabulary => _vocabulary;
  List<JLPTItem> get kanji => _kanji;
  List<JLPTItem> get hiragana => _hiragana;
  List<JLPTItem> get katakana => _katakana;
  List<JLPTItem> get radicals => _radicals;
  
  List<JLPTItem> get currentSession => _currentSession;
  int get currentIndex => _currentIndex;
  int get correctAnswers => _correctAnswers;
  int get totalAnswers => _totalAnswers;
  
  double get sessionAccuracy => 
      _totalAnswers > 0 ? _correctAnswers / _totalAnswers : 0.0;
  
  // Learning statistics
  Map<String, int> get categoryProgress => {
    'vocabulary': _vocabulary.where((item) => item.isLearned).length,
    'kanji': _kanji.where((item) => item.isLearned).length,
    'hiragana': _hiragana.where((item) => item.isLearned).length,
    'katakana': _katakana.where((item) => item.isLearned).length,
    'radicals': _radicals.where((item) => item.isLearned).length,
  };
  
  Map<String, int> get categoryTotals => {
    'vocabulary': _vocabulary.length,
    'kanji': _kanji.length,
    'hiragana': _hiragana.length,
    'katakana': _katakana.length,
    'radicals': _radicals.length,
  };
  
  // Methods
  void setLevel(int level) {
    _currentLevel = level;
    notifyListeners();
  }
  
  void incrementStreak() {
    _dailyStreak++;
    notifyListeners();
  }
  
  void addStudyTime(int minutes) {
    _totalStudyTime += minutes;
    notifyListeners();
  }
  
  void updateProgress() {
    int totalItems = _vocabulary.length + _kanji.length +
                    _hiragana.length + _katakana.length + _radicals.length;
    int learnedItems = _vocabulary.where((item) => item.isLearned).length +
                      _kanji.where((item) => item.isLearned).length +
                      _hiragana.where((item) => item.isLearned).length +
                      _katakana.where((item) => item.isLearned).length +
                      _radicals.where((item) => item.isLearned).length;
    
    _overallProgress = totalItems > 0 ? learnedItems / totalItems : 0.0;
    notifyListeners();
  }
  
  // Session management
  void startSession(List<JLPTItem> items) {
    _currentSession = List.from(items);
    _currentSession.shuffle();
    _currentIndex = 0;
    _correctAnswers = 0;
    _totalAnswers = 0;
    notifyListeners();
  }
  
  void answerQuestion(bool isCorrect) {
    _totalAnswers++;
    if (isCorrect) {
      _correctAnswers++;
      _currentSession[_currentIndex].incrementCorrectCount();
    } else {
      _currentSession[_currentIndex].incrementIncorrectCount();
    }
    notifyListeners();
  }
  
  void nextQuestion() {
    if (_currentIndex < _currentSession.length - 1) {
      _currentIndex++;
      notifyListeners();
    }
  }
  
  bool get hasNextQuestion => _currentIndex < _currentSession.length - 1;
  bool get isSessionComplete => _currentIndex >= _currentSession.length - 1;
  
  JLPTItem? get currentQuestion => 
      _currentSession.isNotEmpty ? _currentSession[_currentIndex] : null;
  
  // Data loading methods
  void loadVocabulary(List<JLPTItem> items) {
    print('🔄 PROVIDER: Loading ${items.length} vocabulary items into provider');
    _vocabulary = items;
    if (items.isNotEmpty) {
      print('✅ PROVIDER: First vocabulary item: ${items.first.japanese} (${items.first.reading}) - ${items.first.meaning}');
      print('✅ PROVIDER: Last vocabulary item: ${items.last.japanese} (${items.last.reading}) - ${items.last.meaning}');
    }
    print('✅ PROVIDER: Total vocabulary items in provider: ${_vocabulary.length}');
    updateProgress();
    notifyListeners();
  }
  
  void loadKanji(List<JLPTItem> items) {
    _kanji = items;
    updateProgress();
  }
  
  void loadHiragana(List<JLPTItem> items) {
    _hiragana = items;
    updateProgress();
  }
  
  void loadKatakana(List<JLPTItem> items) {
    _katakana = items;
    updateProgress();
  }
  
  void loadRadicals(List<JLPTItem> items) {
    print('🔄 PROVIDER: Loading ${items.length} radical items into provider');
    _radicals = items;
    if (items.isNotEmpty) {
      print('✅ PROVIDER: First radical item: ${items.first.japanese} (${items.first.reading}) - ${items.first.meaning}');
      print('✅ PROVIDER: Last radical item: ${items.last.japanese} (${items.last.reading}) - ${items.last.meaning}');
    }
    print('✅ PROVIDER: Total radical items in provider: ${_radicals.length}');
    updateProgress();
    notifyListeners();
  }
  
  // Mark item as learned
  void markAsLearned(JLPTItem item) {
    item.markAsLearned();
    updateProgress();
  }
  
  // Get items by difficulty
  List<JLPTItem> getItemsByDifficulty(String category, String difficulty) {
    List<JLPTItem> items;
    switch (category.toLowerCase()) {
      case 'vocabulary':
        items = _vocabulary;
        break;
      case 'kanji':
        items = _kanji;
        break;
      case 'hiragana':
        items = _hiragana;
        break;
      case 'katakana':
        items = _katakana;
        break;
      case 'radicals':
        items = _radicals;
        break;
      default:
        items = [];
    }
    
    print('🔍 PROVIDER: getItemsByDifficulty called for category="$category", difficulty="$difficulty"');
    print('🔍 PROVIDER: Total items in category: ${items.length}');
    
    final filteredItems = items.where((item) => item.difficulty == difficulty).toList();
    print('🔍 PROVIDER: Filtered items: ${filteredItems.length}');
    
    if (filteredItems.isNotEmpty) {
      print('🔍 PROVIDER: First filtered item: ${filteredItems.first.japanese} (${filteredItems.first.reading}) - ${filteredItems.first.meaning}');
      if (filteredItems.length > 1) {
        print('🔍 PROVIDER: Second filtered item: ${filteredItems[1].japanese} (${filteredItems[1].reading}) - ${filteredItems[1].meaning}');
      }
    }
    
    return filteredItems;
  }
  
  // Get review items (items that need more practice)
  List<JLPTItem> getReviewItems() {
    List<JLPTItem> allItems = [
      ..._vocabulary,
      ..._kanji,
      ..._hiragana,
      ..._katakana,
      ..._radicals,
    ];
    
    return allItems.where((item) =>
        item.incorrectCount > item.correctCount ||
        (!item.isLearned && item.correctCount > 0)
    ).toList();
  }
}