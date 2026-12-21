/// Date, time, and search formatting utilities guaranteeing Western numerals
/// (1, 2, 3) and hamza/taa-marbuta-insensitive offline Arabic/English search.
class ArabicUtils {
  const ArabicUtils._();

  static const List<String> _arabicMonths = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  static const List<String> _englishMonths = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static String formatWesternDate(DateTime dt, {bool isEn = false}) {
    final months = isEn ? _englishMonths : _arabicMonths;
    final monthName = months[(dt.month - 1).clamp(0, 11)];
    return '${dt.day} $monthName ${dt.year}';
  }

  static String formatShortDate(DateTime dt, {bool isEn = false}) {
    final months = isEn ? _englishMonths : _arabicMonths;
    final monthName = months[(dt.month - 1).clamp(0, 11)];
    return '${dt.day} $monthName';
  }

  static String formatTimer(int totalSeconds) {
    final clamped = totalSeconds.clamp(0, 5999);
    final mins = clamped ~/ 60;
    final secs = clamped % 60;
    final mm = mins.toString().padLeft(2, '0');
    final ss = secs.toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  static String formatTimeOfDay(int hour, int minute, {bool isEn = false}) {
    final h12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final suffix = isEn
        ? (hour < 12 ? 'AM' : 'PM')
        : (hour < 12 ? 'صباحاً' : 'مساءً');
    final mm = minute.toString().padLeft(2, '0');
    return '$h12:$mm $suffix';
  }

  static String normalizeForSearch(String input) {
    return input
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '') // diacritics
        .replaceAll(RegExp(r'[أإآٱ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll('ؤ', 'و')
        .replaceAll('ئ', 'ي');
  }
}
