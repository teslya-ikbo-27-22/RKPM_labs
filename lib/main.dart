import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_first_app/pages/login_page.dart';
import 'package:my_first_app/pages/profil_page.dart';
import 'package:my_first_app/pages/register_page.dart';
import 'package:my_first_app/pages/loading_page.dart';
import 'package:my_first_app/pages/detail_page.dart';
import 'package:my_first_app/pages/home_page.dart';
import 'package:my_first_app/routes.dart';
import 'package:my_first_app/di/injection.dart';
import 'package:my_first_app/cubit/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Инициализация DI-контейнера
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Получение ThemeCubit из DI-контейнера
    final themeCubit = getIt<ThemeCubit>();
    
    return BlocProvider<ThemeCubit>.value(
      value: themeCubit,
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: 'Тестирование ПО – Практическая №4',
            debugShowCheckedModeBanner: false,
            theme: themeState.lightTheme,
            darkTheme: themeState.darkTheme,
            themeMode: themeState.themeMode,
            initialRoute: AppRoutes.loading,
            routes: {
              AppRoutes.loading: (context) => const LoadingPage(),
              AppRoutes.home: (context) => const HomePage(),
              AppRoutes.detail: (context) => const DetailPage(),
              AppRoutes.login: (context) => const LoginPage(),
              AppRoutes.register: (context) => const RegisterPage(),
              AppRoutes.profile: (context) => const ProfilePage(),
            },
          );
        },
      ),
    );
  }
}

class TestingPage extends StatefulWidget {
  const TestingPage({super.key});

  @override
  State<TestingPage> createState() => _TestingPageState();
}

class _TestingPageState extends State<TestingPage> {
  // Горизонтальная лента изображений
  final List<String> _images = const [
    'assets/images/qa1.jpg',
    'assets/images/qa2.jpg',
    'assets/images/qa3.jpg',
    'assets/images/qa4.jpg',
    'assets/images/qa5.jpg',
  ];

  // Данные для карточек (вертикальный список)
  final List<_TestItem> _items = const [
    _TestItem(
      title: 'Модульное (Unit) тестирование',
      subtitle: 'Проверка отдельных функций и классов в изоляции',
      leading: Icons.extension,
      trailing: Icons.check_circle_outline,
    ),
    _TestItem(
      title: 'Интеграционное тестирование',
      subtitle: 'Проверка взаимодействия модулей и слоёв системы',
      leading: Icons.merge_type,
      trailing: Icons.link,
    ),
    _TestItem(
      title: 'Системное тестирование',
      subtitle: 'Оценка системы целиком на соответствие требованиям',
      leading: Icons.devices_other,
      trailing: Icons.verified_outlined,
    ),
    _TestItem(
      title: 'Приёмочное (UAT) тестирование',
      subtitle: 'Подтверждение готовности продукта конечными пользователями',
      leading: Icons.fact_check_outlined,
      trailing: Icons.thumb_up_alt_outlined,
    ),
  ];

  void _showSnack(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Вы выбрали: $title'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: const Text(
          'Тестирование ПО',
          style: TextStyle(
            fontFamily: 'RobotoMono',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Заголовок
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.redAccent,
                child: const Center(
                  child: Text(
                    'ВИДЫ ТЕСТИРОВАНИЯ ПО',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Подзаголовок
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                ),
                child: const Center(
                  child: Text(
                    'Тестирование программного обеспечения',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Описание
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                ),
                child: const Text(
                  'Тестирование ПО — это процесс проверки качества продукта с целью обнаружения дефектов и подтверждения соответствия требованиям. Основные цели: выявление ошибок, оценка качества и снижение рисков.',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.left,
                ),
              ),

              const SizedBox(height: 12),

              // Горизонтальный ListView с изображениями со скруглениями
              SizedBox(
                height: 150,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _images.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: 220,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black12),
                          ),
                          child: Image.asset(
                            _images[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Вертикальный ListView карточек с иконками и SnackBar по нажатию
              Expanded(
                child: ListView.separated(
                  itemCount: _items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    return Card(
                      elevation: 1,
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        leading: Icon(item.leading, color: Colors.blueAccent),
                        title: Text(
                          item.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(item.subtitle),
                        trailing: Icon(item.trailing, color: Colors.grey[700]),
                        onTap: () => _showSnack(item.title),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 8),

              // ФИО и группа
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                    ),
                    child: const Icon(Icons.person, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                      ),
                      child: const Text(
                        'Тесля Алексей Вячеславович, ИКБО-27-22',
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TestItem {
  final String title;
  final String subtitle;
  final IconData leading;
  final IconData trailing;
  const _TestItem({
    required this.title,
    required this.subtitle,
    required this.leading,
    required this.trailing,
  });
}
