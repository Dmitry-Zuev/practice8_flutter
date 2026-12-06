// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_database.dart';

// ignore_for_file: type=lint
class $FrameworksTable extends Frameworks
    with TableInfo<$FrameworksTable, FrameworkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FrameworksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    imagePath,
    description,
    details,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'frameworks';
  @override
  VerificationContext validateIntegrity(
    Insertable<FrameworkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    } else if (isInserting) {
      context.missing(_detailsMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FrameworkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FrameworkRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $FrameworksTable createAlias(String alias) {
    return $FrameworksTable(attachedDatabase, alias);
  }
}

class FrameworkRow extends DataClass implements Insertable<FrameworkRow> {
  final int id;
  final String name;
  final String imagePath;
  final String description;
  final String details;
  final int sortOrder;
  const FrameworkRow({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.description,
    required this.details,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['image_path'] = Variable<String>(imagePath);
    map['description'] = Variable<String>(description);
    map['details'] = Variable<String>(details);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  FrameworksCompanion toCompanion(bool nullToAbsent) {
    return FrameworksCompanion(
      id: Value(id),
      name: Value(name),
      imagePath: Value(imagePath),
      description: Value(description),
      details: Value(details),
      sortOrder: Value(sortOrder),
    );
  }

  factory FrameworkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FrameworkRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
      description: serializer.fromJson<String>(json['description']),
      details: serializer.fromJson<String>(json['details']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'imagePath': serializer.toJson<String>(imagePath),
      'description': serializer.toJson<String>(description),
      'details': serializer.toJson<String>(details),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  FrameworkRow copyWith({
    int? id,
    String? name,
    String? imagePath,
    String? description,
    String? details,
    int? sortOrder,
  }) => FrameworkRow(
    id: id ?? this.id,
    name: name ?? this.name,
    imagePath: imagePath ?? this.imagePath,
    description: description ?? this.description,
    details: details ?? this.details,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  FrameworkRow copyWithCompanion(FrameworksCompanion data) {
    return FrameworkRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      description: data.description.present
          ? data.description.value
          : this.description,
      details: data.details.present ? data.details.value : this.details,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FrameworkRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imagePath: $imagePath, ')
          ..write('description: $description, ')
          ..write('details: $details, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, imagePath, description, details, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FrameworkRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.imagePath == this.imagePath &&
          other.description == this.description &&
          other.details == this.details &&
          other.sortOrder == this.sortOrder);
}

class FrameworksCompanion extends UpdateCompanion<FrameworkRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> imagePath;
  final Value<String> description;
  final Value<String> details;
  final Value<int> sortOrder;
  const FrameworksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.description = const Value.absent(),
    this.details = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  FrameworksCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String imagePath,
    required String description,
    required String details,
    this.sortOrder = const Value.absent(),
  }) : name = Value(name),
       imagePath = Value(imagePath),
       description = Value(description),
       details = Value(details);
  static Insertable<FrameworkRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? imagePath,
    Expression<String>? description,
    Expression<String>? details,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (imagePath != null) 'image_path': imagePath,
      if (description != null) 'description': description,
      if (details != null) 'details': details,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  FrameworksCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? imagePath,
    Value<String>? description,
    Value<String>? details,
    Value<int>? sortOrder,
  }) {
    return FrameworksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      description: description ?? this.description,
      details: details ?? this.details,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FrameworksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('imagePath: $imagePath, ')
          ..write('description: $description, ')
          ..write('details: $details, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

abstract class _$CatalogDatabase extends GeneratedDatabase {
  _$CatalogDatabase(QueryExecutor e) : super(e);
  $CatalogDatabaseManager get managers => $CatalogDatabaseManager(this);
  late final $FrameworksTable frameworks = $FrameworksTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [frameworks];
}

typedef $$FrameworksTableCreateCompanionBuilder =
    FrameworksCompanion Function({
      Value<int> id,
      required String name,
      required String imagePath,
      required String description,
      required String details,
      Value<int> sortOrder,
    });
typedef $$FrameworksTableUpdateCompanionBuilder =
    FrameworksCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> imagePath,
      Value<String> description,
      Value<String> details,
      Value<int> sortOrder,
    });

class $$FrameworksTableFilterComposer
    extends Composer<_$CatalogDatabase, $FrameworksTable> {
  $$FrameworksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FrameworksTableOrderingComposer
    extends Composer<_$CatalogDatabase, $FrameworksTable> {
  $$FrameworksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FrameworksTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $FrameworksTable> {
  $$FrameworksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$FrameworksTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $FrameworksTable,
          FrameworkRow,
          $$FrameworksTableFilterComposer,
          $$FrameworksTableOrderingComposer,
          $$FrameworksTableAnnotationComposer,
          $$FrameworksTableCreateCompanionBuilder,
          $$FrameworksTableUpdateCompanionBuilder,
          (
            FrameworkRow,
            BaseReferences<_$CatalogDatabase, $FrameworksTable, FrameworkRow>,
          ),
          FrameworkRow,
          PrefetchHooks Function()
        > {
  $$FrameworksTableTableManager(_$CatalogDatabase db, $FrameworksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FrameworksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FrameworksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FrameworksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> details = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => FrameworksCompanion(
                id: id,
                name: name,
                imagePath: imagePath,
                description: description,
                details: details,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String imagePath,
                required String description,
                required String details,
                Value<int> sortOrder = const Value.absent(),
              }) => FrameworksCompanion.insert(
                id: id,
                name: name,
                imagePath: imagePath,
                description: description,
                details: details,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FrameworksTable, FrameworkRow>(table),
                  BaseReferences<
                    _$CatalogDatabase,
                    $FrameworksTable,
                    FrameworkRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FrameworksTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $FrameworksTable,
      FrameworkRow,
      $$FrameworksTableFilterComposer,
      $$FrameworksTableOrderingComposer,
      $$FrameworksTableAnnotationComposer,
      $$FrameworksTableCreateCompanionBuilder,
      $$FrameworksTableUpdateCompanionBuilder,
      (
        FrameworkRow,
        BaseReferences<_$CatalogDatabase, $FrameworksTable, FrameworkRow>,
      ),
      FrameworkRow,
      PrefetchHooks Function()
    >;

class $CatalogDatabaseManager {
  final _$CatalogDatabase _db;
  $CatalogDatabaseManager(this._db);
  $$FrameworksTableTableManager get frameworks =>
      $$FrameworksTableTableManager(_db, _db.frameworks);
}
