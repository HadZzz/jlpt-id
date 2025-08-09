import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class QuizScreen extends StatelessWidget {
  final String mode;
  
  const QuizScreen({super.key, required this.mode});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitle()),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getIcon(),
              size: 64,
              color: _getColor(),
            ),
            const SizedBox(height: 16),
            Text(
              _getTitle(),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '開発中です',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  String _getTitle() {
    switch (mode) {
      case 'review':
        return '復習クイズ';
      case 'random':
        return 'ランダムクイズ';
      default:
        return 'クイズ';
    }
  }
  
  IconData _getIcon() {
    switch (mode) {
      case 'review':
        return Icons.refresh_rounded;
      case 'random':
        return Icons.shuffle_rounded;
      default:
        return Icons.quiz_rounded;
    }
  }
  
  Color _getColor() {
    switch (mode) {
      case 'review':
        return AppTheme.accentRed;
      case 'random':
        return AppTheme.bambooGreen;
      default:
        return AppTheme.indigoBlue;
    }
  }
}