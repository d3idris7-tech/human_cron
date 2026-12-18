# human_cron

A lightweight, zero-dependency Dart & Flutter package that converts cron expressions into human-readable descriptions in **English** and **Arabic**.

Developed by **DAIDRIS7**.

## Features
- **Zero Dependencies:** Pure Dart implementation—works on Android, iOS, Web, Desktop, and Dart Backend.
- **Bilingual Support:** Out-of-the-box support for **English (`en`)** and **Arabic (`ar`)**.
- **Simple API:** Clean String extension (`toHumanCron()`) and static parser.

## Installation

Add `human_cron` to your `pubspec.yaml`:

```yaml
dependencies:
  human_cron: ^0.1.0
```

## Usage

```dart
import 'package:human_cron/human_cron.dart';

void main() {
  // English (Default)
  print('0 9 * * 1-5'.toHumanCron());
  // Output: At 09:00 AM, Monday through Friday

  // Arabic (الدعم العربي)
  print('0 9 * * 1-5'.toHumanCron(locale: 'ar'));
  // Output: الساعة 09:00 صباحًا، من الإثنين إلى الجمعة

  // Every X minutes
  print('*/15 * * * *'.toHumanCron(locale: 'ar'));
  // Output: كل 15 دقائق
}
```

## Support / دعم المشروع
If you find this package useful, you can support its development [here](FUNDING.md).

## Author
Created by **DAIDRIS7** — Open for custom Flutter & Dart development inquiries.
