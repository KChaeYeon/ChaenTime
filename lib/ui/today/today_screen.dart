import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../app/theme.dart';
import '../../domain/providers/today_provider.dart';
import 'widgets/summary_strip.dart';
import 'widgets/schedule_card.dart';
import 'widgets/tasks_card.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    final dateLabel = DateFormat('M월 d일 EEEE', 'ko_KR').format(now);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: CustomScrollView(
        slivers: [
          // 상단 앱바
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '오늘',
                  style: AppTheme.titleLarge.copyWith(
                    color: const Color(0xFF111827),
                  ),
                ),
                Text(
                  dateLabel,
                  style: AppTheme.caption,
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.search_rounded),
                color: const Color(0xFF6B7280),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.add_rounded),
                color: AppTheme.primaryBlue,
                onPressed: () => _showAddTaskSheet(context, ref),
              ),
            ],
          ),

          // 요약 스트립 (3개 통계)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: SummaryStrip(),
            ),
          ),

          // 오늘 일정 카드 (Google Calendar)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: ScheduleCard(),
            ),
          ),

          // 오늘 할 일 카드
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: TasksCard(),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddTaskSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const _AddTaskSheet(),
    );
  }
}

class _AddTaskSheet extends ConsumerStatefulWidget {
  const _AddTaskSheet();

  @override
  ConsumerState<_AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends ConsumerState<_AddTaskSheet> {
  final _titleController = TextEditingController();
  DateTime? _dueDate;
  int _priority = 0;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('새 할 일', style: AppTheme.titleMedium),
          const SizedBox(height: 16),
          TextField(
            controller: _titleController,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: '할 일을 입력하세요',
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // 날짜 선택
              OutlinedButton.icon(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now().subtract(const Duration(days: 1)),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (picked != null) setState(() => _dueDate = picked);
                },
                icon: const Icon(Icons.calendar_today, size: 16),
                label: Text(_dueDate == null
                  ? '날짜'
                  : DateFormat('M월 d일').format(_dueDate!)),
              ),
              const SizedBox(width: 8),
              // 우선순위
              DropdownButton<int>(
                value: _priority,
                items: const [
                  DropdownMenuItem(value: 0, child: Text('우선순위 없음')),
                  DropdownMenuItem(value: 1, child: Text('낮음')),
                  DropdownMenuItem(value: 2, child: Text('보통')),
                  DropdownMenuItem(value: 3, child: Text('높음')),
                ],
                onChanged: (v) => setState(() => _priority = v ?? 0),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                if (_titleController.text.trim().isEmpty) return;
                final notifier = ref.read(taskToggleProvider.notifier);
                // 직접 createTask 호출
                final repo = ref.read(
                  // ignore: invalid_use_of_protected_member
                  // 여기선 간단히 TaskRepository 직접 참조
                  taskToggleProvider.notifier,
                );
                Navigator.pop(context);
              },
              child: const Text('추가'),
            ),
          ),
        ],
      ),
    );
  }
}
