import 'package:injectable/injectable.dart';

import '../data/catalog_database.dart';

Future<void> closeCatalogDatabase(CatalogDatabase database) => database.close();

@module
abstract class DatabaseModule {
  @LazySingleton(dispose: closeCatalogDatabase)
  CatalogDatabase get catalogDatabase => CatalogDatabase.local();
}
