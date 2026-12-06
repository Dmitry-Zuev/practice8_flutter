import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'framework_seed.dart';

part 'catalog_database.g.dart';

@DataClassName('FrameworkRow')
class Frameworks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get imagePath => text()();
  TextColumn get description => text()();
  TextColumn get details => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

@DriftDatabase(tables: [Frameworks])
class CatalogDatabase extends _$CatalogDatabase {
  CatalogDatabase(QueryExecutor executor) : super(executor);

  CatalogDatabase.local()
    : this(
        driftDatabase(
          name: 'framework_catalog',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ),
      );

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => transaction(() async {
      await migrator.createAll();
      await batch((batch) {
        batch.insertAll(frameworks, [
          for (final (index, item) in frameworkSeed.indexed)
            FrameworksCompanion.insert(
              name: item.name,
              imagePath: item.imagePath,
              description: item.description,
              details: item.details,
              sortOrder: Value(index + 1),
            ),
        ]);
      });
    }),
    onUpgrade: (migrator, from, to) => transaction(() async {
      if (from == 1 && to >= 2) {
        await migrator.addColumn(frameworks, frameworks.sortOrder);
        await customStatement('UPDATE frameworks SET sort_order = id');
      }
    }),
  );
}
