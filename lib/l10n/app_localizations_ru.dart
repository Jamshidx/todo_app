// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get hello => 'Привет';

  @override
  String get todoApp => 'Список Дел';

  @override
  String get all => 'Все';

  @override
  String get active => 'Активные';

  @override
  String get completed => 'Завершенные';

  @override
  String get addTask => 'Добавить задачу';

  @override
  String get enterTaskName => 'Введите название задачи';
}
