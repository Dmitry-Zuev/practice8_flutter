import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../models/framework_info.dart';
import '../../../models/framework_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._repository) : super(const HomeInitial()) {
    on<LoadFrameworksEvent>(_onLoad);
    on<SelectTabEvent>(_onSelectTab);
  }

  final FrameworkRepository _repository;

  Future<void> _onLoad(LoadFrameworksEvent event, Emitter<HomeState> emit) async {
    if (state is HomeLoading) return;
    emit(HomeLoading(state.selectedIndex));
    try {
      final frameworks = await _repository.getAll();
      emit(HomeLoaded(List.unmodifiable(frameworks), state.selectedIndex));
    } catch (_) {
      emit(HomeError('Не удалось загрузить данные', state.selectedIndex));
    }
  }

  void _onSelectTab(SelectTabEvent event, Emitter<HomeState> emit) {
    final index = event.index;
    if (index < 0 || index > 1 || index == state.selectedIndex) return;
    final current = state;
    switch (current) {
      case HomeInitial():
        emit(HomeInitial(index));
      case HomeLoading():
        emit(HomeLoading(index));
      case HomeLoaded(:final frameworks):
        emit(HomeLoaded(frameworks, index));
      case HomeError(:final message):
        emit(HomeError(message, index));
    }
  }
}
