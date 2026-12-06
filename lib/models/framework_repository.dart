import 'framework_info.dart';

abstract interface class FrameworkRepository {
  Future<List<FrameworkInfo>> getAll();
}
