import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class DailyStreakWidget extends StatefulWidget {
  final int streak;

  const DailyStreakWidget({
    super.key,
    required this.streak,
  });

  @override
  State<DailyStreakWidget> createState() => _DailyStreakWidgetState();
}

class _DailyStreakWidgetState extends State<DailyStreakWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
    ));

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.4, 1.0, curve: Curves.easeInOut),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.accentRed, Color(0xFFFF6B6B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accentRed.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Fire icon with animation
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Transform.rotate(
                  angle: _rotationAnimation.value * 0.1,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.local_fire_department_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
              );
            },
          ),
          
          const SizedBox(height: 12),
          
          // Streak number
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Text(
                  '${widget.streak}',
                  style: AppTheme.getCalligraphyTitle(context).copyWith(
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
              );
            },
          ),
          
          const SizedBox(height: 4),
          
          // Label
          Text(
            '連続日数',
            style: AppTheme.getBrushText(context).copyWith(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          
          const SizedBox(height: 8),
          
          // Streak indicators
          _buildStreakIndicators(),
        ],
      ),
    );
  }

  Widget _buildStreakIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(7, (index) {
        final isActive = index < (widget.streak % 7);
        final isCompleteWeek = widget.streak >= 7 && index < 7;
        
        return AnimatedContainer(
          duration: Duration(milliseconds: 200 + (index * 100)),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive || isCompleteWeek
                ? Colors.white
                : Colors.white.withOpacity(0.3),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

// Streak milestone widget for achievements
class StreakMilestone extends StatelessWidget {
  final int milestone;
  final bool isAchieved;
  final String title;
  final String description;

  const StreakMilestone({
    super.key,
    required this.milestone,
    required this.isAchieved,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: isAchieved
              ? AppTheme.bambooGreen.withOpacity(0.1)
              : (Theme.of(context).brightness == Brightness.dark
                  ? AppTheme.darkMuted.withOpacity(0.1)
                  : Colors.grey.withOpacity(0.1)),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isAchieved
                ? AppTheme.bambooGreen
                : (Theme.of(context).brightness == Brightness.dark
                    ? AppTheme.darkMuted.withOpacity(0.3)
                    : Colors.grey.withOpacity(0.3)),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // Milestone icon
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isAchieved
                    ? AppTheme.bambooGreen
                    : (Theme.of(context).brightness == Brightness.dark
                        ? AppTheme.darkMuted
                        : Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isAchieved ? Icons.check_rounded : Icons.local_fire_department_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            
            const SizedBox(width: 12),
            
            // Milestone info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.getCalligraphyTitle(context).copyWith(
                      fontSize: 16,
                      color: isAchieved
                          ? AppTheme.bambooGreen
                          : (Theme.of(context).brightness == Brightness.dark
                              ? AppTheme.darkMuted
                              : Colors.grey[700]),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: AppTheme.getBrushText(context).copyWith(
                      fontSize: 12,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppTheme.darkMuted
                          : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            
            // Milestone number
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isAchieved
                    ? AppTheme.bambooGreen
                    : (Theme.of(context).brightness == Brightness.dark
                        ? AppTheme.darkMuted
                        : Colors.grey),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$milestone日',
                style: AppTheme.getBrushText(context).copyWith(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}