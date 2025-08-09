import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:csv/csv.dart';
import '../models/jlpt_item.dart';

class DataService {
  static final DataService _instance = DataService._internal();
  factory DataService() => _instance;
  DataService._internal();

  // Cache for loaded data - DISABLED FOR DEBUGGING
  List<JLPTItem>? _vocabularyCache;
  List<JLPTItem>? _kanjiCache;
  List<JLPTItem>? _hiraganaCache;
  List<JLPTItem>? _katakanaCache;
  List<JLPTItem>? _radicalCache;

  // CSV Parser helper
  Future<List<List<dynamic>>> _loadCsvFile(String path) async {
    try {
      print('🔄 CSV: Attempting to load CSV file: $path');
      final String csvString = await rootBundle.loadString(path);
      print('📄 CSV: File loaded successfully, length: ${csvString.length} characters');
      
      // Show first few lines for debugging
      final lines = csvString.split('\n');
      print('📄 CSV: Total lines: ${lines.length}');
      for (int i = 0; i < lines.length && i < 3; i++) {
        print('📄 CSV Line $i: "${lines[i]}"');
      }
      
      // Try different CSV parsing approaches
      List<List<dynamic>> csvData;
      try {
        print('🔧 CSV: Trying semicolon delimiter...');
        csvData = const CsvToListConverter(
          fieldDelimiter: ';',
          textDelimiter: '"',
          eol: '\n',
        ).convert(csvString);
        print('✅ CSV: Successfully parsed with semicolon delimiter');
      } catch (e) {
        print('❌ CSV: Failed with semicolon delimiter: $e');
        print('🔧 CSV: Trying comma delimiter...');
        try {
          csvData = const CsvToListConverter(
            fieldDelimiter: ',',
            textDelimiter: '"',
            eol: '\n',
          ).convert(csvString);
          print('✅ CSV: Successfully parsed with comma delimiter');
        } catch (e2) {
          print('❌ CSV: Failed with comma delimiter: $e2');
          throw Exception('Failed to parse CSV with both semicolon and comma delimiters');
        }
      }
      
      print('✅ CSV: Parsed successfully, rows: ${csvData.length}');
      if (csvData.isNotEmpty) {
        print('✅ CSV: First row sample: ${csvData.first}');
        if (csvData.length > 1) {
          print('✅ CSV: Second row sample: ${csvData[1]}');
        }
      }
      return csvData;
    } catch (e, stackTrace) {
      print('❌ CSV: Error loading CSV file $path: $e');
      print('❌ CSV: Stack trace: $stackTrace');
      return [];
    }
  }

  // Load vocabulary data from CSV
  Future<List<JLPTItem>> loadVocabulary({String level = 'N5'}) async {
    // Always reload for debugging - don't use shared cache for individual levels
    // _vocabularyCache = null; // Commented out to avoid overwriting data from other levels

    try {
      print('🔄 VOCABULARY: Starting to load vocabulary data for level $level');
      final csvData = await _loadCsvFile('assets/data/kosakata/jlpt_${level.toLowerCase()}(1).csv');
      print('📊 VOCABULARY: Loaded ${csvData.length} vocabulary rows from CSV for level $level');
      
      if (csvData.isEmpty) {
        print('❌ VOCABULARY: CSV data is empty!');
        return _getSampleVocabulary();
      }
      
      // Show first few rows for debugging
      for (int i = 0; i < csvData.length && i < 5; i++) {
        print('📝 VOCABULARY Row $i: ${csvData[i]}');
      }
      
      final vocabularyItems = <JLPTItem>[];
      int validCount = 0;
      int invalidCount = 0;
      
      for (int index = 0; index < csvData.length; index++) {
        final row = csvData[index];
        
        if (row.length >= 3) {
          final japanese = row[0].toString().replaceAll('"', '').trim();
          final reading = row[1].toString().replaceAll('"', '').trim();
          final meaning = row[2].toString().replaceAll('"', '').trim();
          
          if (japanese.isNotEmpty && reading.isNotEmpty && meaning.isNotEmpty) {
            final item = JLPTItem(
              id: 'vocab_${level}_${index.toString().padLeft(3, '0')}',
              japanese: japanese,
              reading: reading,
              meaning: meaning,
              category: 'vocabulary',
              difficulty: level,
              examples: _extractExamples(meaning),
            );
            vocabularyItems.add(item);
            validCount++;
            
            // Show first few valid items
            if (validCount <= 3) {
              print('✅ VOCABULARY Item $validCount: ${item.japanese} (${item.reading}) - ${item.meaning}');
            }
          } else {
            invalidCount++;
            if (invalidCount <= 3) {
              print('❌ VOCABULARY Invalid row $index: japanese="$japanese", reading="$reading", meaning="$meaning"');
            }
          }
        } else {
          invalidCount++;
          if (invalidCount <= 3) {
            print('❌ VOCABULARY Row $index has insufficient columns: ${row.length}');
          }
        }
      }
      
      print('✅ VOCABULARY: Successfully parsed ${vocabularyItems.length} vocabulary items (valid: $validCount, invalid: $invalidCount)');
      
      if (vocabularyItems.isEmpty) {
        print('⚠️ VOCABULARY: No valid items found, using sample data');
        return _getSampleVocabulary();
      }

      return vocabularyItems;
    } catch (e, stackTrace) {
      print('❌ VOCABULARY: Error loading vocabulary data: $e');
      print('❌ VOCABULARY: Stack trace: $stackTrace');
      return _getSampleVocabulary();
    }
  }

  // Load kanji data from CSV
  Future<List<JLPTItem>> loadKanji({String level = 'N5'}) async {
    // Always reload for debugging - don't use shared cache for individual levels
    // _kanjiCache = null; // Commented out to avoid overwriting data from other levels

    try {
      print('🔄 KANJI: Starting to load kanji data for level $level');
      final csvData = await _loadCsvFile('assets/data/kanji/jlpt_${level.toLowerCase()}_-_kanjis(1).csv');
      print('📊 KANJI: Loaded ${csvData.length} kanji rows from CSV for level $level');
      
      if (csvData.isEmpty) {
        print('❌ KANJI: CSV data is empty!');
        return _getSampleKanji();
      }
      
      // Show first few rows for debugging
      for (int i = 0; i < csvData.length && i < 5; i++) {
        print('📝 KANJI Row $i: ${csvData[i]}');
      }
      
      final kanjiItems = <JLPTItem>[];
      int validCount = 0;
      int invalidCount = 0;
      
      for (int index = 0; index < csvData.length; index++) {
        final row = csvData[index];
        
        if (row.length >= 3) {
          final japanese = row[0].toString().replaceAll('"', '').trim();
          final reading = row[1].toString().replaceAll('"', '').trim();
          final meaning = row[2].toString().replaceAll('"', '').trim();
          
          if (japanese.isNotEmpty && reading.isNotEmpty && meaning.isNotEmpty) {
            final item = JLPTItem(
              id: 'kanji_${level}_${index.toString().padLeft(3, '0')}',
              japanese: japanese,
              reading: reading,
              meaning: meaning,
              category: 'kanji',
              difficulty: level,
              examples: _extractExamples(meaning),
              strokeOrder: 'kanji-$japanese-stroke-order',
            );
            kanjiItems.add(item);
            validCount++;
            
            // Show first few valid items
            if (validCount <= 3) {
              print('✅ KANJI Item $validCount: ${item.japanese} (${item.reading}) - ${item.meaning}');
            }
          } else {
            invalidCount++;
            if (invalidCount <= 3) {
              print('❌ KANJI Invalid row $index: japanese="$japanese", reading="$reading", meaning="$meaning"');
            }
          }
        } else {
          invalidCount++;
          if (invalidCount <= 3) {
            print('❌ KANJI Row $index has insufficient columns: ${row.length}');
          }
        }
      }
      
      print('✅ KANJI: Successfully parsed ${kanjiItems.length} kanji items (valid: $validCount, invalid: $invalidCount)');
      
      if (kanjiItems.isEmpty) {
        print('⚠️ KANJI: No valid items found, using sample data');
        return _getSampleKanji();
      }

      return kanjiItems;
    } catch (e, stackTrace) {
      print('❌ KANJI: Error loading kanji data: $e');
      print('❌ KANJI: Stack trace: $stackTrace');
      return _getSampleKanji();
    }
  }

  // Load hiragana data from CSV
  Future<List<JLPTItem>> loadHiragana() async {
    // Always reload for debugging - disable cache
    _hiraganaCache = null;

    try {
      print('🔄 HIRAGANA: Starting to load hiragana data with special parsing...');
      final csvString = await rootBundle.loadString('assets/data/kana/hiragana.csv');
      
      // Special parsing for hiragana due to embedded line breaks
      final lines = csvString.split('\n');
      print('📊 HIRAGANA: Total lines in hiragana CSV: ${lines.length}');
      
      if (lines.isEmpty) {
        print('❌ HIRAGANA: CSV lines are empty!');
        return _getSampleHiragana();
      }
      
      // Show first few lines for debugging
      for (int i = 0; i < lines.length && i < 5; i++) {
        print('📝 HIRAGANA Line $i: "${lines[i]}"');
      }
      
      _hiraganaCache = [];
      int validCount = 0;
      int invalidCount = 0;
      int skippedCount = 0;
      
      for (int i = 0; i < lines.length; i++) {
        final line = lines[i].trim();
        if (line.isEmpty) {
          skippedCount++;
          continue;
        }
        
        // Parse line with semicolon delimiter
        final parts = line.split(';');
        if (parts.length >= 3) {
          final character = parts[0].trim().replaceAll('"', '');
          final romaji = parts[1].trim().replaceAll('"', '');
          String description = parts[2].trim().replaceAll('"', '');
          
          // Skip lines that are continuations (katakana = ...)
          if (description.startsWith('katakana =') || character.isEmpty || romaji.isEmpty) {
            skippedCount++;
            if (skippedCount <= 3) {
              print('⏭️ HIRAGANA Skipping line $i: character="$character", romaji="$romaji", description="$description"');
            }
            continue;
          }
          
          // Clean up description
          if (description.contains('hiragana')) {
            description = 'Hiragana character: $romaji';
          } else if (description.isEmpty) {
            description = 'Hiragana character: $romaji';
          }
          
          final item = JLPTItem(
            id: 'hiragana_${_hiraganaCache!.length.toString().padLeft(3, '0')}',
            japanese: character,
            reading: romaji,
            meaning: description,
            category: 'hiragana',
            difficulty: 'N5',
            examples: [],
          );
          _hiraganaCache!.add(item);
          validCount++;
          
          // Show first few valid items
          if (validCount <= 3) {
            print('✅ HIRAGANA Item $validCount: ${item.japanese} (${item.reading}) - ${item.meaning}');
          }
        } else {
          invalidCount++;
          if (invalidCount <= 3) {
            print('❌ HIRAGANA Line $i has insufficient parts: ${parts.length} - "$line"');
          }
        }
      }
      
      print('✅ HIRAGANA: Successfully parsed ${_hiraganaCache!.length} hiragana items (valid: $validCount, invalid: $invalidCount, skipped: $skippedCount)');
      
      if (_hiraganaCache!.isEmpty) {
        print('⚠️ HIRAGANA: No valid items found, using sample data');
        return _getSampleHiragana();
      }
      
      return _hiraganaCache!;
    } catch (e, stackTrace) {
      print('❌ HIRAGANA: Error loading hiragana data: $e');
      print('❌ HIRAGANA: Stack trace: $stackTrace');
      return _getSampleHiragana();
    }
  }

  // Load katakana data from CSV
  Future<List<JLPTItem>> loadKatakana() async {
    // Always reload for debugging - disable cache
    _katakanaCache = null;

    try {
      print('🔄 KATAKANA: Starting to load katakana data with special parsing...');
      final csvString = await rootBundle.loadString('assets/data/kana/katakana.csv');
      
      // Special parsing for katakana due to embedded line breaks
      final lines = csvString.split('\n');
      print('📊 KATAKANA: Total lines in katakana CSV: ${lines.length}');
      
      if (lines.isEmpty) {
        print('❌ KATAKANA: CSV lines are empty!');
        return _getSampleKatakana();
      }
      
      // Show first few lines for debugging
      for (int i = 0; i < lines.length && i < 5; i++) {
        print('📝 KATAKANA Line $i: "${lines[i]}"');
      }
      
      _katakanaCache = [];
      int validCount = 0;
      int invalidCount = 0;
      int skippedCount = 0;
      
      for (int i = 0; i < lines.length; i++) {
        final line = lines[i].trim();
        if (line.isEmpty) {
          skippedCount++;
          continue;
        }
        
        // Parse line with semicolon delimiter
        final parts = line.split(';');
        if (parts.length >= 3) {
          final character = parts[0].trim().replaceAll('"', '');
          final romaji = parts[1].trim().replaceAll('"', '');
          String description = parts[2].trim().replaceAll('"', '');
          
          // Skip lines that are continuations (hiragana = ...)
          if (description.startsWith('hiragana =') || character.isEmpty || romaji.isEmpty) {
            skippedCount++;
            if (skippedCount <= 3) {
              print('⏭️ KATAKANA Skipping line $i: character="$character", romaji="$romaji", description="$description"');
            }
            continue;
          }
          
          // Clean up description
          if (description.contains('katakana')) {
            description = 'Katakana character: $romaji';
          } else if (description.isEmpty) {
            description = 'Katakana character: $romaji';
          }
          
          final item = JLPTItem(
            id: 'katakana_${_katakanaCache!.length.toString().padLeft(3, '0')}',
            japanese: character,
            reading: romaji,
            meaning: description,
            category: 'katakana',
            difficulty: 'N5',
            examples: [],
          );
          _katakanaCache!.add(item);
          validCount++;
          
          // Show first few valid items
          if (validCount <= 3) {
            print('✅ KATAKANA Item $validCount: ${item.japanese} (${item.reading}) - ${item.meaning}');
          }
        } else {
          invalidCount++;
          if (invalidCount <= 3) {
            print('❌ KATAKANA Line $i has insufficient parts: ${parts.length} - "$line"');
          }
        }
      }
      
      print('✅ KATAKANA: Successfully parsed ${_katakanaCache!.length} katakana items (valid: $validCount, invalid: $invalidCount, skipped: $skippedCount)');
      
      if (_katakanaCache!.isEmpty) {
        print('⚠️ KATAKANA: No valid items found, using sample data');
        return _getSampleKatakana();
      }
      
      return _katakanaCache!;
    } catch (e, stackTrace) {
      print('❌ KATAKANA: Error loading katakana data: $e');
      print('❌ KATAKANA: Stack trace: $stackTrace');
      return _getSampleKatakana();
    }
  }

  // Load radical data from CSV
  Future<List<JLPTItem>> loadRadicals() async {
    // Always reload for debugging - disable cache
    _radicalCache = null;

    try {
      print('🔄 RADICALS: Starting to load radical data...');
      final csvData = await _loadCsvFile('assets/data/radikal/radicals(1).csv');
      print('📊 RADICALS: Loaded ${csvData.length} radical rows from CSV');
      
      if (csvData.isEmpty) {
        print('❌ RADICALS: CSV data is empty!');
        return _getSampleRadicals();
      }
      
      // Show first few rows for debugging
      for (int i = 0; i < csvData.length && i < 5; i++) {
        print('📝 RADICALS Row $i: ${csvData[i]}');
      }
      
      final radicalItems = <JLPTItem>[];
      int validCount = 0;
      int invalidCount = 0;
      
      for (int index = 0; index < csvData.length; index++) {
        final row = csvData[index];
        
        if (row.length >= 3) {
          final japanese = row[0].toString().replaceAll('"', '').trim();
          final reading = row[1].toString().replaceAll('"', '').trim();
          final meaning = row[2].toString().replaceAll('"', '').trim();
          
          if (japanese.isNotEmpty && reading.isNotEmpty && meaning.isNotEmpty) {
            final item = JLPTItem(
              id: 'radical_${index.toString().padLeft(3, '0')}',
              japanese: japanese,
              reading: reading,
              meaning: meaning,
              category: 'radical',
              difficulty: 'N5',
              examples: _extractExamples(meaning),
            );
            radicalItems.add(item);
            validCount++;
            
            // Show first few valid items
            if (validCount <= 3) {
              print('✅ RADICALS Item $validCount: ${item.japanese} (${item.reading}) - ${item.meaning}');
            }
          } else {
            invalidCount++;
            if (invalidCount <= 3) {
              print('❌ RADICALS Invalid row $index: japanese="$japanese", reading="$reading", meaning="$meaning"');
            }
          }
        } else {
          invalidCount++;
          if (invalidCount <= 3) {
            print('❌ RADICALS Row $index has insufficient columns: ${row.length}');
          }
        }
      }
      
      print('✅ RADICALS: Successfully parsed ${radicalItems.length} radical items (valid: $validCount, invalid: $invalidCount)');
      
      if (radicalItems.isEmpty) {
        print('⚠️ RADICALS: No valid items found, using sample data');
        return _getSampleRadicals();
      }

      _radicalCache = radicalItems;
      return _radicalCache!;
    } catch (e, stackTrace) {
      print('❌ RADICALS: Error loading radical data: $e');
      print('❌ RADICALS: Stack trace: $stackTrace');
      return _getSampleRadicals();
    }
  }

  // Helper method to extract examples from meaning text
  List<String> _extractExamples(String meaningText) {
    // Simple extraction - look for Japanese characters in parentheses or after semicolons
    final examples = <String>[];
    final regex = RegExp(r'[ひらがなカタカナ漢字]+');
    final matches = regex.allMatches(meaningText);
    
    for (final match in matches.take(2)) {
      final example = match.group(0);
      if (example != null && example.length > 1) {
        examples.add(example);
      }
    }
    
    return examples;
  }

  // Load vocabulary for all levels
  Future<Map<String, List<JLPTItem>>> loadAllVocabulary() async {
    final levels = ['N5', 'N4', 'N3', 'N2', 'N1'];
    final result = <String, List<JLPTItem>>{};
    
    for (final level in levels) {
      try {
        final csvData = await _loadCsvFile('assets/data/kosakata/jlpt_${level.toLowerCase()}(1).csv');
        
        result[level] = csvData.asMap().entries.map((entry) {
          final index = entry.key;
          final row = entry.value;
          
          if (row.length >= 3) {
            return JLPTItem(
              id: 'vocab_${level}_${index.toString().padLeft(3, '0')}',
              japanese: row[0].toString().replaceAll('"', ''),
              reading: row[1].toString().replaceAll('"', ''),
              meaning: row[2].toString().replaceAll('"', ''),
              category: 'vocabulary',
              difficulty: level,
              examples: _extractExamples(row[2].toString()),
            );
          }
          return null;
        }).where((item) => item != null).cast<JLPTItem>().toList();
      } catch (e) {
        print('Error loading vocabulary for level $level: $e');
        result[level] = [];
      }
    }
    
    return result;
  }

  // Load kanji for all levels
  Future<Map<String, List<JLPTItem>>> loadAllKanji() async {
    final levels = ['N5', 'N4', 'N3', 'N2', 'N1'];
    final result = <String, List<JLPTItem>>{};
    
    for (final level in levels) {
      try {
        final csvData = await _loadCsvFile('assets/data/kanji/jlpt_${level.toLowerCase()}_-_kanjis(1).csv');
        
        result[level] = csvData.asMap().entries.map((entry) {
          final index = entry.key;
          final row = entry.value;
          
          if (row.length >= 3) {
            return JLPTItem(
              id: 'kanji_${level}_${index.toString().padLeft(3, '0')}',
              japanese: row[0].toString().replaceAll('"', ''),
              reading: row[1].toString().replaceAll('"', ''),
              meaning: row[2].toString().replaceAll('"', ''),
              category: 'kanji',
              difficulty: level,
              examples: _extractExamples(row[2].toString()),
              strokeOrder: 'kanji-${row[0]}-stroke-order',
            );
          }
          return null;
        }).where((item) => item != null).cast<JLPTItem>().toList();
      } catch (e) {
        print('Error loading kanji for level $level: $e');
        result[level] = [];
      }
    }
    
    return result;
  }

  // Sample vocabulary data (fallback)
  List<JLPTItem> _getSampleVocabulary() {
    return [
      JLPTItem(
        id: 'vocab_001',
        japanese: 'こんにちは',
        reading: 'こんにちは',
        meaning: 'Hello, Good afternoon',
        category: 'vocabulary',
        difficulty: 'N5',
        examples: ['こんにちは、田中さん。', 'こんにちは。元気ですか？'],
      ),
      JLPTItem(
        id: 'vocab_002',
        japanese: 'ありがとう',
        reading: 'ありがとう',
        meaning: 'Thank you',
        category: 'vocabulary',
        difficulty: 'N5',
        examples: ['ありがとうございます。', '手伝ってくれてありがとう。'],
      ),
      JLPTItem(
        id: 'vocab_003',
        japanese: '学校',
        reading: 'がっこう',
        meaning: 'School',
        category: 'vocabulary',
        difficulty: 'N5',
        examples: ['学校に行きます。', '私の学校は大きいです。'],
      ),
    ];
  }

  // Sample kanji data
  List<JLPTItem> _getSampleKanji() {
    return [
      JLPTItem(
        id: 'kanji_001',
        japanese: '人',
        reading: 'ひと、じん',
        meaning: 'Person, Human',
        category: 'kanji',
        difficulty: 'N5',
        examples: ['人が多いです。', '日本人です。'],
        strokeOrder: '人-stroke-order',
      ),
      JLPTItem(
        id: 'kanji_002',
        japanese: '日',
        reading: 'ひ、にち',
        meaning: 'Day, Sun',
        category: 'kanji',
        difficulty: 'N5',
        examples: ['今日は暑いです。', '日本語を勉強します。'],
        strokeOrder: '日-stroke-order',
      ),
    ];
  }

  // Sample hiragana data
  List<JLPTItem> _getSampleHiragana() {
    final hiraganaChars = [
      {'char': 'あ', 'romaji': 'a'},
      {'char': 'い', 'romaji': 'i'},
      {'char': 'う', 'romaji': 'u'},
      {'char': 'え', 'romaji': 'e'},
      {'char': 'お', 'romaji': 'o'},
    ];

    return hiraganaChars.asMap().entries.map((entry) {
      final index = entry.key;
      final char = entry.value;
      return JLPTItem(
        id: 'hiragana_${index.toString().padLeft(3, '0')}',
        japanese: char['char']!,
        reading: char['romaji']!,
        meaning: 'Hiragana character "${char['romaji']}"',
        category: 'hiragana',
        difficulty: 'N5',
        examples: [],
      );
    }).toList();
  }

  // Sample katakana data
  List<JLPTItem> _getSampleKatakana() {
    final katakanaChars = [
      {'char': 'ア', 'romaji': 'a'},
      {'char': 'イ', 'romaji': 'i'},
      {'char': 'ウ', 'romaji': 'u'},
      {'char': 'エ', 'romaji': 'e'},
      {'char': 'オ', 'romaji': 'o'},
    ];

    return katakanaChars.asMap().entries.map((entry) {
      final index = entry.key;
      final char = entry.value;
      return JLPTItem(
        id: 'katakana_${index.toString().padLeft(3, '0')}',
        japanese: char['char']!,
        reading: char['romaji']!,
        meaning: 'Katakana character "${char['romaji']}"',
        category: 'katakana',
        difficulty: 'N5',
        examples: [],
      );
    }).toList();
  }

  // Sample radical data
  List<JLPTItem> _getSampleRadicals() {
    return [
      JLPTItem(
        id: 'radical_001',
        japanese: '人',
        reading: 'ひと',
        meaning: 'Person radical',
        category: 'radical',
        difficulty: 'N5',
        examples: [],
      ),
      JLPTItem(
        id: 'radical_002',
        japanese: '口',
        reading: 'くち',
        meaning: 'Mouth radical',
        category: 'radical',
        difficulty: 'N5',
        examples: [],
      ),
      JLPTItem(
        id: 'radical_003',
        japanese: '手',
        reading: 'て',
        meaning: 'Hand radical',
        category: 'radical',
        difficulty: 'N5',
        examples: [],
      ),
    ];
  }

  // Load all data
  Future<void> loadAllData() async {
    await Future.wait([
      loadVocabulary(),
      loadKanji(),
      loadHiragana(),
      loadKatakana(),
      loadRadicals(),
    ]);
  }

  // Clear cache
  void clearCache() {
    _vocabularyCache = null;
    _kanjiCache = null;
    _hiraganaCache = null;
    _katakanaCache = null;
    _radicalCache = null;
  }

  // Get random items for quiz
  List<JLPTItem> getRandomItems(String category, int count) {
    List<JLPTItem> items;
    switch (category.toLowerCase()) {
      case 'vocabulary':
        items = _vocabularyCache ?? [];
        break;
      case 'kanji':
        items = _kanjiCache ?? [];
        break;
      case 'hiragana':
        items = _hiraganaCache ?? [];
        break;
      case 'katakana':
        items = _katakanaCache ?? [];
        break;
      case 'radical':
        items = _radicalCache ?? [];
        break;
      default:
        items = [];
    }

    if (items.isEmpty) return [];
    
    items.shuffle();
    return items.take(count).toList();
  }

  // Get items by difficulty level
  List<JLPTItem> getItemsByLevel(String category, String level) {
    List<JLPTItem> items;
    switch (category.toLowerCase()) {
      case 'vocabulary':
        items = _vocabularyCache ?? [];
        break;
      case 'kanji':
        items = _kanjiCache ?? [];
        break;
      case 'hiragana':
        items = _hiraganaCache ?? [];
        break;
      case 'katakana':
        items = _katakanaCache ?? [];
        break;
      case 'radical':
        items = _radicalCache ?? [];
        break;
      default:
        items = [];
    }

    return items.where((item) => item.difficulty == level).toList();
  }
}