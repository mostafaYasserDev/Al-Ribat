import 'prayer_time.dart';

/// Today's prayer row plus yesterday's Isha (for 00:00..Fajr) and tomorrow's Fajr.
class PrayerSchedule {
  const PrayerSchedule({
    required this.today,
    required this.tomorrowFajr,
    required this.todaySunrise,
    this.yesterdayIsha,
    this.isFallback = false,
  });

  final List<PrayerTime> today;
  final PrayerTime tomorrowFajr;
  final DateTime todaySunrise;
  final PrayerTime? yesterdayIsha;
  final bool isFallback;
}
