import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'injection.config.dart';

final getIt = GetIt.instance;

/// Инициализация DI-контейнера
/// 
/// Автоматически регистрирует все классы с аннотацией @injectable
/// и модули с аннотацией @module
@InjectableInit()
Future<void> configureDependencies() async {
  // Инициализация Injectable для автоматической регистрации
  // AppDatabase регистрируется через DatabaseModule
  // Repository и BLoC регистрируются автоматически через @injectable
  getIt.init();
}

