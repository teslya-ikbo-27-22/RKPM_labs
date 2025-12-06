import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeInitialized extends HomeEvent {
  const HomeInitialized();
}

class HomeItemSelected extends HomeEvent {
  final int index;

  const HomeItemSelected(this.index);

  @override
  List<Object?> get props => [index];
}

class HomeNavigationItemTapped extends HomeEvent {
  final int index;

  const HomeNavigationItemTapped(this.index);

  @override
  List<Object?> get props => [index];
}

class HomeDetailRequested extends HomeEvent {
  final int id;

  const HomeDetailRequested(this.id);

  @override
  List<Object?> get props => [id];
}

