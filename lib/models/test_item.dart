import 'package:equatable/equatable.dart';

class TestItem extends Equatable {
  /// Уникальный идентификатор элемента
  final int id;

  /// Заголовок элемента
  final String title;

  /// Описание элемента (опционально)
  final String? description;

  /// Дата создания элемента (опционально)
  final DateTime? createdAt;

  /// Конструктор модели данных
  const TestItem({
    required this.id,
    required this.title,
    this.description,
    this.createdAt,
  });

  TestItem copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? createdAt,
  }) {
    return TestItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Преобразует объект в Map для сериализации
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  /// Создает объект из Map (десериализация)
  factory TestItem.fromMap(Map<String, dynamic> map) {
    return TestItem(
      id: map['id'] as int,
      title: map['title'] as String,
      description: map['description'] as String?,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'] as String)
          : null,
    );
  }

  /// Преобразует объект в строку для отладки
  @override
  String toString() {
    return 'TestItem(id: $id, title: $title, description: $description)';
  }

  /// Список свойств для сравнения объектов (используется Equatable)
  @override
  List<Object?> get props => [id, title, description, createdAt];
}

