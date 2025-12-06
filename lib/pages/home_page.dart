import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../routes.dart';
import '../bloc/home/home_bloc.dart';
import '../bloc/home/home_event.dart';
import '../bloc/home/home_state.dart';
import '../di/injection.dart';
import '../cubit/theme_cubit.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Использование DI-контейнера вместо ручного создания
    return BlocProvider(
      create: (context) => getIt<HomeBloc>()..add(const HomeInitialized()),
      child: const _HomePageView(),
    );
  }
}

class _HomePageView extends StatelessWidget {
  const _HomePageView();

  void _onItemTapped(BuildContext context, int index) {
    final bloc = context.read<HomeBloc>();
    bloc.add(HomeNavigationItemTapped(index));

    if (index == 1) {
      Navigator.pushReplacementNamed(context, AppRoutes.profile);
    }
  }

  void _showDetail(BuildContext context, int id, String title, String? description) {
    final bloc = context.read<HomeBloc>();
    bloc.add(HomeDetailRequested(id));

    Navigator.pushNamed(
      context,
      AppRoutes.detail,
      arguments: {
        'id': id,
        'title': title,
        'description': description ?? 'Описание пункта $id. Это подробная информация о выбранном пункте.',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главная'),
        actions: [
          // Переключатель темы
          BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) {
              return IconButton(
                icon: Icon(
                  state.themeMode == ThemeMode.dark
                      ? Icons.light_mode
                      : Icons.dark_mode,
                ),
                onPressed: () {
                  context.read<ThemeCubit>().toggleTheme();
                },
                tooltip: state.themeMode == ThemeMode.dark
                    ? 'Переключить на светлую тему'
                    : 'Переключить на темную тему',
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          // Состояние загрузки
          if (state is HomeLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Состояние ошибки
          if (state is HomeError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<HomeBloc>().add(const HomeInitialized());
                    },
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            );
          }

          // Состояние успешной загрузки
          if (state is HomeLoaded) {
            return ListView.builder(
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final item = state.items[index];
                return ListTile(
                  title: Text(item.title),
                  subtitle: item.description != null ? Text(item.description!) : null,
                  onTap: () => _showDetail(context, item.id, item.title, item.description),
                );
              },
            );
          }

          // Начальное состояние
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final selectedIndex = state is HomeLoaded ? state.selectedIndex : 0;

          return BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Главная',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Профиль',
              ),
            ],
            currentIndex: selectedIndex,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey,
            backgroundColor: const Color(0xFF7CB342),
            onTap: (index) => _onItemTapped(context, index),
          );
        },
      ),
    );
  }
}
