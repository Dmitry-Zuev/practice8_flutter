part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {
  const HomeEvent();
}

final class LoadFrameworksEvent extends HomeEvent {
  const LoadFrameworksEvent();
}

final class SelectTabEvent extends HomeEvent {
  final int index;
  const SelectTabEvent(this.index);
}
