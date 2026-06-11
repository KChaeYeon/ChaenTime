extension DateTimeExt on DateTime {
  /// 오늘인지 확인
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// 내일인지 확인
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year &&
        month == tomorrow.month &&
        day == tomorrow.day;
  }

  /// 마감 초과인지 확인 (오늘 자정 기준)
  bool get isOverdue {
    final todayEnd = DateTime.now().copyWith(
      hour: 23, minute: 59, second: 59,
    );
    return isBefore(todayEnd) && !isToday;
  }

  /// 날짜만 비교 (시간 무시)
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  /// 날짜 시작 (00:00:00)
  DateTime get startOfDay =>
      DateTime(year, month, day, 0, 0, 0);

  /// 날짜 끝 (23:59:59)
  DateTime get endOfDay =>
      DateTime(year, month, day, 23, 59, 59);

  /// 한국어 요일
  String get weekdayKr {
    const days = ['월', '화', '수', '목', '금', '토', '일'];
    return days[weekday - 1];
  }

  /// 표시용 날짜 문자열 (6월 11일 목요일)
  String get displayDate => '$month월 ${day}일 ${weekdayLabel}요일';

  String get weekdayLabel {
    const days = ['월', '화', '수', '목', '금', '토', '일'];
    return days[weekday - 1];
  }

  /// HH:mm 포맷
  String get hhmm =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
}
