import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../../repository/item_repository.dart';

/// BLoC для управления состоянием главной страницы
@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ItemRepository _repository;

  HomeBloc(this._repository) : super(const HomeInitial()) {
    on<HomeInitialized>(_onHomeInitialized);
    on<HomeItemSelected>(_onHomeItemSelected);
    on<HomeNavigationItemTapped>(_onHomeNavigationItemTapped);
    on<HomeDetailRequested>(_onHomeDetailRequested);
  }

  /// Обработчик события инициализации страницы
  /// 
  /// Эмитит состояния: Loading -> Loaded (или Error при ошибке)
  Future<void> _onHomeInitialized(
    HomeInitialized event,
    Emitter<HomeState> emit,
  ) async {
    try {
      // Эмитим состояние загрузки
      emit(const HomeLoading());

      // Загрузка данных из базы данных через Repository
      final items = await _repository.getAllItems();
      final images = await _repository.getAllImagePaths();

      // Проверка на ошибки (например, пустой список)
      if (items.isEmpty) {
        emit(const HomeError('Список элементов пуст'));
        return;
      }

      // Эмитим состояние успешной загрузки
      emit(HomeLoaded(
        items: items,
        images: images,
        selectedIndex: 0,
      ));
    } catch (e) {
      // Эмитим состояние ошибки
      emit(HomeError('Ошибка при загрузке данных: ${e.toString()}'));
    }
  }

  void _onHomeItemSelected(
    HomeItemSelected event,
    Emitter<HomeState> emit,
  ) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      emit(currentState.copyWith(selectedIndex: event.index));
    }
  }

  void _onHomeNavigationItemTapped(
    HomeNavigationItemTapped event,
    Emitter<HomeState> emit,
  ) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      emit(currentState.copyWith(selectedIndex: event.index));
    }
  }

  void _onHomeDetailRequested(
    HomeDetailRequested event,
    Emitter<HomeState> emit,
  ) {
    // Это событие обрабатывается в UI для навигации
    // BLoC только сохраняет состояние, навигация выполняется в UI
  }
}

