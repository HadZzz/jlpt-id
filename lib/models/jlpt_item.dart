class JLPTItem {
  final String id;
  final String japanese;
  final String reading;
  final String meaning;
  final String category; // vocabulary, kanji, hiragana, katakana
  final String difficulty; // N5, N4, N3, N2, N1
  final List<String> examples;
  final String? strokeOrder; // For kanji
  final String? audioUrl;
  
  int correctCount;
  int incorrectCount;
  bool isLearned;
  DateTime? lastStudied;
  int reviewLevel; // 0-5, higher means needs less review
  
  JLPTItem({
    required this.id,
    required this.japanese,
    required this.reading,
    required this.meaning,
    required this.category,
    required this.difficulty,
    this.examples = const [],
    this.strokeOrder,
    this.audioUrl,
    this.correctCount = 0,
    this.incorrectCount = 0,
    this.isLearned = false,
    this.lastStudied,
    this.reviewLevel = 0,
  });
  
  // Calculate accuracy percentage
  double get accuracy {
    int total = correctCount + incorrectCount;
    return total > 0 ? correctCount / total : 0.0;
  }
  
  // Check if item needs review
  bool get needsReview {
    if (lastStudied == null) return true;
    
    DateTime now = DateTime.now();
    int daysSinceStudy = now.difference(lastStudied!).inDays;
    
    // Review intervals based on review level
    List<int> intervals = [1, 3, 7, 14, 30, 90]; // days
    int requiredInterval = intervals[reviewLevel.clamp(0, intervals.length - 1)];
    
    return daysSinceStudy >= requiredInterval || accuracy < 0.7;
  }
  
  // Mark as studied
  void markAsStudied() {
    lastStudied = DateTime.now();
  }
  
  // Increment correct answers
  void incrementCorrectCount() {
    correctCount++;
    markAsStudied();
    
    // Increase review level if accuracy is good
    if (accuracy >= 0.8 && correctCount >= 3) {
      reviewLevel = (reviewLevel + 1).clamp(0, 5);
    }
    
    // Mark as learned if consistently correct
    if (correctCount >= 5 && accuracy >= 0.8) {
      isLearned = true;
    }
  }
  
  // Increment incorrect answers
  void incrementIncorrectCount() {
    incorrectCount++;
    markAsStudied();
    
    // Decrease review level if struggling
    if (accuracy < 0.5) {
      reviewLevel = (reviewLevel - 1).clamp(0, 5);
    }
    
    // Unmark as learned if making mistakes
    if (incorrectCount > correctCount) {
      isLearned = false;
    }
  }
  
  // Mark as learned manually
  void markAsLearned() {
    isLearned = true;
    markAsStudied();
  }
  
  // Reset learning progress
  void resetProgress() {
    correctCount = 0;
    incorrectCount = 0;
    isLearned = false;
    lastStudied = null;
    reviewLevel = 0;
  }
  
  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'japanese': japanese,
      'reading': reading,
      'meaning': meaning,
      'category': category,
      'difficulty': difficulty,
      'examples': examples,
      'strokeOrder': strokeOrder,
      'audioUrl': audioUrl,
      'correctCount': correctCount,
      'incorrectCount': incorrectCount,
      'isLearned': isLearned,
      'lastStudied': lastStudied?.toIso8601String(),
      'reviewLevel': reviewLevel,
    };
  }
  
  // Create from JSON
  factory JLPTItem.fromJson(Map<String, dynamic> json) {
    return JLPTItem(
      id: json['id'],
      japanese: json['japanese'],
      reading: json['reading'],
      meaning: json['meaning'],
      category: json['category'],
      difficulty: json['difficulty'],
      examples: List<String>.from(json['examples'] ?? []),
      strokeOrder: json['strokeOrder'],
      audioUrl: json['audioUrl'],
      correctCount: json['correctCount'] ?? 0,
      incorrectCount: json['incorrectCount'] ?? 0,
      isLearned: json['isLearned'] ?? false,
      lastStudied: json['lastStudied'] != null 
          ? DateTime.parse(json['lastStudied']) 
          : null,
      reviewLevel: json['reviewLevel'] ?? 0,
    );
  }
  
  @override
  String toString() {
    return 'JLPTItem(japanese: $japanese, reading: $reading, meaning: $meaning)';
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JLPTItem && other.id == id;
  }
  
  @override
  int get hashCode => id.hashCode;
}

// Helper class for quiz options
class QuizOption {
  final String text;
  final bool isCorrect;
  
  const QuizOption({
    required this.text,
    required this.isCorrect,
  });
}

// Quiz question generator
class QuizQuestion {
  final JLPTItem item;
  final String question;
  final List<QuizOption> options;
  final String type; // 'meaning', 'reading', 'japanese'
  
  const QuizQuestion({
    required this.item,
    required this.question,
    required this.options,
    required this.type,
  });
  
  QuizOption get correctOption => options.firstWhere((option) => option.isCorrect);
}