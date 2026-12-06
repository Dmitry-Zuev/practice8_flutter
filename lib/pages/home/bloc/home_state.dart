part of 'home_bloc.dart';

@immutable
sealed class HomeState {
  final int selectedIndex;
  const HomeState(this.selectedIndex);
}

final class HomeInitial extends HomeState {
  const HomeInitial([super.selectedIndex = 0]);
}

final class HomeLoading extends HomeState {
  const HomeLoading(super.selectedIndex);
}

final class HomeLoaded extends HomeState {
  final List<FrameworkInfo> frameworks;
  const HomeLoaded(this.frameworks, super.selectedIndex);
}

final class HomeError extends HomeState {
  final String message;
  const HomeError(this.message, super.selectedIndex);
}
