import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../models/framework_info.dart';
import '../models/framework_repository.dart';
import 'catalog_database.dart';

@LazySingleton(as: FrameworkRepository)
class DriftFrameworkRepository implements FrameworkRepository {
  const DriftFrameworkRepository(this._database);

  final CatalogDatabase _database;

  @override
  Future<List<FrameworkInfo>> getAll() async {
    final query = _database.select(_database.frameworks)
      ..orderBy([
        (row) => OrderingTerm.asc(row.sortOrder),
        (row) => OrderingTerm.asc(row.id),
      ]);
    final rows = await query.get();
    return [
      for (final row in rows)
        FrameworkInfo(
          name: row.name,
          imagePath: row.imagePath,
          description: row.description,
          details: row.details,
        ),
    ];
  }
}
