import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:practice8_flutter/models/framework_info.dart';
import 'package:practice8_flutter/models/framework_repository.dart';
import 'package:practice8_flutter/pages/home/bloc/home_bloc.dart';

class ControlledRepository implements FrameworkRepository {
  final requests = <Completer<List<FrameworkInfo>>>[];

  @override
  Future<List<FrameworkInfo>> getAll() {
    final request = Completer<List<FrameworkInfo>>();
    requests.add(request);
    return request.future;
  }
}

void main() {
  test(
    'loads from the repository, retries, and retains the selected tab',
    () async {
      final repository = ControlledRepository();
      final bloc = HomeBloc(repository);
      addTearDown(bloc.close);
      expect(bloc.state, isA<HomeInitial>());

      final firstLoad = bloc.stream.firstWhere((state) => state is HomeLoading);
      bloc.add(const LoadFrameworksEvent());
      await firstLoad;
      final error = bloc.stream.firstWhere((state) => state is HomeError);
      repository.requests.single.completeError(StateError('SQLite error'));
      await error;

      final retry = bloc.stream.firstWhere((state) => state is HomeLoading);
      bloc.add(const LoadFrameworksEvent());
      await retry;
      final tabSelected = bloc.stream.firstWhere(
        (state) => state.selectedIndex == 1,
      );
      bloc.add(const SelectTabEvent(1));
      await tabSelected;

      const record = FrameworkInfo(
        name: 'Flutter',
        imagePath: 'assets/images/flutter.png',
        description: 'Кратко',
        details: 'Подробно',
      );
      final result = bloc.stream.firstWhere((state) => state is HomeLoaded);
      repository.requests.last.complete([record]);
      final loaded = await result as HomeLoaded;
      expect(repository.requests, hasLength(2));
      expect(loaded.frameworks.single, same(record));
      expect(loaded.selectedIndex, 1);
    },
  );
}
