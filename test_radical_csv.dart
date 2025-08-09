import 'dart:io';
import 'package:csv/csv.dart';

void main() async {
  print('🔍 Testing radical CSV loading directly...');
  
  try {
    // Read the CSV file directly
    final file = File('assets/data/radikal/radicals(1).csv');
    
    if (!file.existsSync()) {
      print('❌ CSV file does not exist at: ${file.path}');
      return;
    }
    
    print('✅ CSV file exists at: ${file.path}');
    
    // Read file content
    final content = await file.readAsString();
    print('📄 File size: ${content.length} characters');
    
    // Show first few lines
    final lines = content.split('\n');
    print('📊 Total lines: ${lines.length}');
    print('📝 First 3 lines:');
    for (int i = 0; i < 3 && i < lines.length; i++) {
      print('  Line ${i + 1}: ${lines[i]}');
    }
    
    // Parse CSV with semicolon delimiter
    final csvData = const CsvToListConverter(fieldDelimiter: ';').convert(content);
    print('🔢 Parsed rows: ${csvData.length}');
    
    if (csvData.isNotEmpty) {
      print('📋 Header row: ${csvData[0]}');
      
      if (csvData.length > 1) {
        print('📋 First data row: ${csvData[1]}');
        print('📋 Sample radical data:');
        final row = csvData[1];
        if (row.length >= 4) {
          print('  - ID: ${row[0]}');
          print('  - Character: ${row[1]}');
          print('  - Meaning: ${row[2]}');
          print('  - Strokes: ${row[3]}');
        }
      }
    }
    
    print('✅ CSV parsing successful!');
    
  } catch (e) {
    print('❌ Error testing CSV: $e');
  }
}