import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice8_flutter/data/catalog_database.dart';
import 'package:practice8_flutter/data/drift_framework_repository.dart';

void main() {
  test('seeds a new database once and preserves data on reopen', () async {
    final directory = await Directory.systemTemp.createTemp('framework_catalog_');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/catalog.sqlite');
    final first = CatalogDatabase(NativeDatabase(file));
    try {
      final records = await DriftFrameworkRepository(first).getAll();
      expect(records.map((item) => item.name), [
        'Flutter',
        'React Native',
        '.NET MAUI',
        'Ionic',
        'NativeScript',
      ]);
      expect(records.first.imagePath, 'assets/images/flutter.png');
      await first.customStatement(
        'UPDATE frameworks SET details = ? WHERE name = ?',
        ['Обновлённое описание', 'Flutter'],
      );
    } finally {
      await first.close();
    }

    final reopened = CatalogDatabase(NativeDatabase(file));
    addTearDown(reopened.close);
    final records = await DriftFrameworkRepository(reopened).getAll();
    expect(records, hasLength(5));
    expect(records.first.details, 'Обновлённое описание');
  });

  test('migrates version 1 rows and retains their image paths', () async {
    final executor = NativeDatabase.memory(
      setup: (database) {
        database.execute(
          'CREATE TABLE frameworks ('
          'id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, '
          'name TEXT NOT NULL, image_path TEXT NOT NULL, '
          'description TEXT NOT NULL, details TEXT NOT NULL)',
        );
        database.execute('INSERT INTO frameworks VALUES (?, ?, ?, ?, ?)', [
          14,
          'Сохранённая запись',
          'assets/images/flutter.png',
          'Кратко',
          'Полностью',
        ]);
        database.execute('PRAGMA user_version = 1');
      },
    );
    final database = CatalogDatabase(executor);
    addTearDown(database.close);

    final record = await database.select(database.frameworks).getSingle();
    expect(record.id, 14);
    expect(record.sortOrder, 14);
    expect(record.imagePath, 'assets/images/flutter.png');
    expect(record.details, 'Полностью');
    final version = await database.customSelect('PRAGMA user_version').getSingle();
    expect(version.read<int>('user_version'), 2);
  });
}
