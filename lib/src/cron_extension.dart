import 'cron_parser.dart';

extension HumanCronExtension on String {
  String toHumanCron({String locale = 'en'}) {
    return HumanCron.parse(this, locale: locale);
  }
}
