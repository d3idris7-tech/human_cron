class HumanCron {
  static const List<String> _enDays = [
    'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'
  ];

  static const List<String> _arDays = [
    'الأحد', 'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'
  ];

  /// يحوّل تعبير Cron (مثل '0 9 * * 1-5') إلى نص مقروء بالإنجليزية أو العربية
  static String parse(String expression, {String locale = 'en'}) {
    final parts = expression.trim().split(RegExp(r'\s+'));
    if (parts.length != 5) {
      throw FormatException('Invalid cron expression. Expected 5 fields.');
    }

    final minute = parts[0];
    final hour = parts[1];
    final dayOfMonth = parts[2];
    final month = parts[3];
    final dayOfWeek = parts[4];

    final isAr = locale.toLowerCase().startsWith('ar');

    // حالة كل دقيقة: * * * * *
    if (minute == '*' && hour == '*' && dayOfMonth == '*' && month == '*' && dayOfWeek == '*') {
      return isAr ? 'كل دقيقة' : 'Every minute';
    }

    // حالة كل X دقائق: */5 * * * *
    if (minute.startsWith('*/') && hour == '*') {
      final interval = minute.substring(2);
      return isAr ? 'كل $interval دقائق' : 'Every $interval minutes';
    }

    // تنسيق الوقت (الساعة والدقيقة)
    final timeText = _formatTime(hour, minute, isAr);

    // تنسيق أيام الأسبوع
    final weekText = _formatDayOfWeek(dayOfWeek, isAr);

    if (weekText.isNotEmpty) {
      return isAr ? '$timeText، $weekText' : '$timeText, $weekText';
    }

    return timeText;
  }

  static String _formatTime(String hour, String minute, bool isAr) {
    if (hour == '*' && minute != '*') {
      final minVal = minute.padLeft(2, '0');
      return isAr ? 'في الدقيقة $minVal من كل ساعة' : 'At minute $minVal past every hour';
    }

    final h = int.tryParse(hour);
    final m = int.tryParse(minute);

    if (h != null && m != null) {
      final period = isAr ? (h >= 12 ? 'مساءً' : 'صباحًا') : (h >= 12 ? 'PM' : 'AM');
      final displayHour = (h % 12 == 0 ? 12 : h % 12).toString().padLeft(2, '0');
      final displayMin = m.toString().padLeft(2, '0');
      return isAr
          ? 'الساعة $displayHour:$displayMin $period'
          : 'At $displayHour:$displayMin $period';
    }

    return isAr ? 'حسب الجدول ($hour:$minute)' : 'At $hour:$minute';
  }

  static String _formatDayOfWeek(String dayOfWeek, bool isAr) {
    if (dayOfWeek == '*') return '';

    final daysList = isAr ? _arDays : _enDays;

    // نطاق أيام مثل 1-5
    if (dayOfWeek.contains('-')) {
      final range = dayOfWeek.split('-');
      final start = int.tryParse(range[0]);
      final end = int.tryParse(range[1]);
      if (start != null && end != null && start >= 0 && end <= 6) {
        return isAr
            ? 'من ${daysList[start]} إلى ${daysList[end]}'
            : '${daysList[start]} through ${daysList[end]}';
      }
    }

    // يوم محدد مثل 5
    final singleDay = int.tryParse(dayOfWeek);
    if (singleDay != null && singleDay >= 0 && singleDay <= 6) {
      return isAr ? 'يوم ${daysList[singleDay]}' : 'on ${daysList[singleDay]}';
    }

    return '';
  }
}
