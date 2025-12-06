import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import '../database/app_database.dart';
import '../models/test_item.dart';

@injectable
class ItemRepository {
  final AppDatabase _database;

  ItemRepository(this._database);

  /// Получить все элементы из базы данных
  Future<List<TestItem>> getAllItems() async {
    final items = await _database.select(_database.items).get();
    return items.map((item) => _toTestItem(item)).toList();
  }

  /// Получить элемент по идентификатору
  Future<TestItem?> getItemById(int id) async {
    final item = await (_database.select(_database.items)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    return item != null ? _toTestItem(item) : null;
  }

  /// Создать новый элемент
  Future<TestItem> createItem(TestItem item) async {
    final companion = ItemsCompanion.insert(
      title: item.title,
      description: item.description != null ? Value(item.description) : const Value.absent(),
      imagePath: const Value.absent(),
      createdAt: Value(item.createdAt ?? DateTime.now()),
    );
    final id = await _database.into(_database.items).insert(companion);
    return item.copyWith(id: id);
  }

  /// Обновить существующий элемент
  Future<TestItem> updateItem(TestItem item) async {
    final companion = ItemsCompanion(
      id: Value(item.id),
      title: Value(item.title),
      description: item.description != null ? Value(item.description) : const Value.absent(),
      createdAt: item.createdAt != null ? Value(item.createdAt!) : const Value.absent(),
    );
    await (_database.update(_database.items)..where((tbl) => tbl.id.equals(item.id)))
        .write(companion);
    return item;
  }

  /// Удалить элемент
  Future<void> deleteItem(int id) async {
    await (_database.delete(_database.items)..where((tbl) => tbl.id.equals(id))).go();
  }

  /// Получить все пути к изображениям
  Future<List<String>> getAllImagePaths() async {
    final items = await _database.select(_database.items).get();
    return items
        .map((item) => item.imagePath)
        .whereType<String>()
        .where((path) => path.isNotEmpty)
        .toList();
  }

  /// Преобразование из модели БД в модель приложения
  TestItem _toTestItem(Item item) {
    return TestItem(
      id: item.id,
      title: item.title,
      description: item.description,
      createdAt: item.createdAt,
    );
  }
}

