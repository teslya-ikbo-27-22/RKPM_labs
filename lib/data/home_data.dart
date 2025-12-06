import '../models/test_item.dart';

/// Коллекция данных для главной страницы приложения.
/// 
/// Содержит предопределенные данные в виде списков (List) для использования
/// в BLoC архитектуре без подключения внешнего слоя данных.
class HomeData {
  /// Список элементов для отображения на главной странице
  static const List<TestItem> items = [
    TestItem(
      id: 1,
      title: 'Пункт 1',
      description: 'Описание пункта 1. Это подробная информация о выбранном пункте.',
      createdAt: null,
    ),
    TestItem(
      id: 2,
      title: 'Пункт 2',
      description: 'Описание пункта 2. Это подробная информация о выбранном пункте.',
      createdAt: null,
    ),
    TestItem(
      id: 3,
      title: 'Пункт 3',
      description: 'Описание пункта 3. Это подробная информация о выбранном пункте.',
      createdAt: null,
    ),
  ];

  /// Список путей к изображениям для отображения на главной странице
  static const List<String> images = [
    'assets/images/qa1.jpg',
    'assets/images/qa2.jpg',
  ];

  /// Получить элемент по идентификатору
  /// 
  /// Возвращает элемент из коллекции по указанному id.
  /// Если элемент не найден, возвращает null.
  static TestItem? getItemById(int id) {
    try {
      return items.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Получить все элементы
  /// 
  /// Возвращает полный список всех элементов.
  static List<TestItem> getAllItems() {
    return List.unmodifiable(items);
  }

  /// Получить все изображения
  /// 
  /// Возвращает полный список всех путей к изображениям.
  static List<String> getAllImages() {
    return List.unmodifiable(images);
  }

  /// Получить количество элементов
  static int get itemsCount => items.length;

  /// Получить количество изображений
  static int get imagesCount => images.length;
}

