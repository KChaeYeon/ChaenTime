import 'package:flutter/material.dart';

import '../../app/theme.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('목표')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.flag_rounded,
              size: 56, color: AppTheme.primaryBlue.withOpacity(0.3)),
            const SizedBox(height: 16),
            const Text(
              '목표 기능은 Phase 2에서\n구현될 예정입니다',
              textAlign: TextAlign.center,
              style: AppTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '장기 목표 설정과 진행률 추적을\n지원할 예정입니다',
              textAlign: TextAlign.center,
              style: AppTheme.caption,
            ),
          ],
        ),
      ),
    );
  }
}
