import 'package:injectable/injectable.dart';
import '../database/app_database.dart';

/// Модуль для регистрации базы данных
@module
abstract class DatabaseModule {
  @singleton
  AppDatabase get appDatabase => AppDatabase();
}

