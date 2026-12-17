import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/core/utils/time_format.dart';

void main() {
  final now = DateTime(2026, 12, 17, 15, 30);

  test('timeAgo usa minutos, horas y días', () {
    expect(timeAgo(now.subtract(const Duration(seconds: 20)), now: now), 'ahora');
    expect(timeAgo(now.subtract(const Duration(minutes: 5)), now: now), 'hace 5 min');
    expect(timeAgo(now.subtract(const Duration(hours: 2)), now: now), 'hace 2 h');
    expect(timeAgo(now.subtract(const Duration(days: 3)), now: now), 'hace 3 d');
    expect(timeAgo(DateTime(2026, 11, 2, 9), now: now), '02/11/2026');
  });

  test('clockTime y shortDate rellenan con ceros', () {
    final t = DateTime(2026, 1, 5, 7, 4);
    expect(clockTime(t), '07:04');
    expect(shortDate(t), '05/01/2026');
  });
}
