import 'dart:io';
import 'lib/services/data_service.dart';

void main() async {
  print('🚀 Testing data loading...');
  
  final dataService = DataService();
  
  try {
    // Test vocabulary loading for all levels
    print('\n📚 Testing vocabulary loading...');
    for (final level in ['N5', 'N4', 'N3', 'N2', 'N1']) {
      print('Loading vocabulary for level $level...');
      final vocab = await dataService.loadVocabulary(level: level);
      print('✅ Level $level vocabulary: ${vocab.length} items');
      if (vocab.isNotEmpty) {
        print('   First item: ${vocab.first.japanese} (${vocab.first.reading}) - ${vocab.first.meaning}');
      }
    }
    
    // Test kanji loading for all levels
    print('\n🈳 Testing kanji loading...');
    for (final level in ['N5', 'N4', 'N3', 'N2', 'N1']) {
      print('Loading kanji for level $level...');
      final kanji = await dataService.loadKanji(level: level);
      print('✅ Level $level kanji: ${kanji.length} items');
      if (kanji.isNotEmpty) {
        print('   First item: ${kanji.first.japanese} (${kanji.first.reading}) - ${kanji.first.meaning}');
      }
    }
    
    // Test hiragana loading
    print('\n🔤 Testing hiragana loading...');
    final hiragana = await dataService.loadHiragana();
    print('✅ Hiragana: ${hiragana.length} items');
    if (hiragana.isNotEmpty) {
      print('   First item: ${hiragana.first.japanese} (${hiragana.first.reading}) - ${hiragana.first.meaning}');
    }
    
    // Test katakana loading
    print('\n🔤 Testing katakana loading...');
    final katakana = await dataService.loadKatakana();
    print('✅ Katakana: ${katakana.length} items');
    if (katakana.isNotEmpty) {
      print('   First item: ${katakana.first.japanese} (${katakana.first.reading}) - ${katakana.first.meaning}');
    }
    
    print('\n✅ All data loading tests completed successfully!');
    
  } catch (e, stackTrace) {
    print('❌ Error during testing: $e');
    print('❌ Stack trace: $stackTrace');
  }
}