import 'package:flutter/material.dart';
import 'lib/services/data_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  print('🧪 Testing radical loading...');
  
  final dataService = DataService();
  
  try {
    final radicals = await dataService.loadRadicals();
    print('✅ Radical loading test successful!');
    print('📊 Loaded ${radicals.length} radicals');
    
    if (radicals.isNotEmpty) {
      print('📝 First radical: ${radicals.first.japanese} (${radicals.first.reading}) - ${radicals.first.meaning}');
      print('📝 Last radical: ${radicals.last.japanese} (${radicals.last.reading}) - ${radicals.last.meaning}');
    }
  } catch (e, stackTrace) {
    print('❌ Radical loading test failed: $e');
    print('❌ Stack trace: $stackTrace');
  }
}