import 'package:test/test.dart';
import 'package:human_cron/human_cron.dart';

void main() {
  test('Parses basic cron in English and Arabic', () {
    expect('0 9 * * 1-5'.toHumanCron(), 'At 09:00 AM, Monday through Friday');
    expect('0 9 * * 1-5'.toHumanCron(locale: 'ar'), 'الساعة 09:00 صباحًا، من الإثنين إلى الجمعة');
    expect('* * * * *'.toHumanCron(locale: 'ar'), 'كل دقيقة');
  });
}
