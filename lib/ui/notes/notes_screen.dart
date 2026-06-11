import 'package:flutter/material.dart';

import '../../app/theme.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('메모')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppTheme.primaryBlue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.sticky_note_2_rounded,
              size: 56, color: AppTheme.primaryBlue.withOpacity(0.3)),
            const SizedBox(height: 16),
            const Text(
              '아직 메모가 없습니다',
              style: AppTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '+ 버튼을 눌러 첫 번째 메모를\n작성해보세요',
              textAlign: TextAlign.center,
              style: AppTheme.caption,
            ),
          ],
        ),
      ),
    );
  }
}
