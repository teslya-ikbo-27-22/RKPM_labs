import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

/// Таблица для хранения элементов списка
class Items extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 255)();
  TextColumn get description => text().nullable()();
  TextColumn get imagePath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
}

/// База данных приложения
@DriftDatabase(tables: [Items])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        // Начальное заполнение БД
        await _seedDatabase();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Логика миграции при обновлении схемы
      },
    );
  }

  /// Начальное заполнение базы данных
  Future<void> _seedDatabase() async {
    final seedData = [
      ItemsCompanion.insert(
        title: 'Пункт 1',
        description: const Value('Описание пункта 1. Это подробная информация о выбранном пункте.'),
        imagePath: const Value('assets/images/qa1.jpg'),
        createdAt: Value(DateTime.now()),
      ),
      ItemsCompanion.insert(
        title: 'Пункт 2',
        description: const Value('Описание пункта 2. Это подробная информация о выбранном пункте.'),
        imagePath: const Value('assets/images/qa2.jpg'),
        createdAt: Value(DateTime.now()),
      ),
      ItemsCompanion.insert(
        title: 'Пункт 3',
        description: const Value('Описание пункта 3. Это подробная информация о выбранном пункте.'),
        imagePath: const Value('assets/images/qa3.jpg'),
        createdAt: Value(DateTime.now()),
      ),
    ];
    
    for (final item in seedData) {
      await into(items).insert(item);
    }
  }
}

/// Создание соединения с базой данных
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app_database.db'));
    return NativeDatabase(file);
  });
}

