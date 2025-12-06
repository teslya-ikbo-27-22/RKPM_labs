import 'package:equatable/equatable.dart';
import '../../models/test_item.dart';

/// Абстрактный класс для всех состояний HomePage
abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

/// Начальное состояние - страница еще не инициализирована
class HomeInitial extends HomeState {
  const HomeInitial();
}

/// Состояние загрузки данных
class HomeLoading extends HomeState {
  const HomeLoading();
}

/// Состояние успешной загрузки данных
class HomeLoaded extends HomeState {
  final List<TestItem> items;
  final List<String> images;
  final int selectedIndex;

  const HomeLoaded({
    required this.items,
    required this.images,
    this.selectedIndex = 0,
  });

  @override
  List<Object?> get props => [items, images, selectedIndex];

  HomeLoaded copyWith({
    List<TestItem>? items,
    List<String>? images,
    int? selectedIndex,
  }) {
    return HomeLoaded(
      items: items ?? this.items,
      images: images ?? this.images,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}

/// Состояние ошибки при загрузке данных
class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}

