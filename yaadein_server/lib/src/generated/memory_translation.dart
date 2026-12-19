/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import 'app_language.dart' as _ih6qz9bo;

abstract class MemoryTranslation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MemoryTranslation._({
    this.id,
    required this.memoryId,
    required this.language,
    required this.title,
    required this.body,
  });

  factory MemoryTranslation({
    int? id,
    required int memoryId,
    required _ih6qz9bo.AppLanguage language,
    required String title,
    required String body,
  }) = _MemoryTranslationImpl;

  factory MemoryTranslation.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemoryTranslation(
      id: jsonSerialization['id'] as int?,
      memoryId: jsonSerialization['memoryId'] as int,
      language: _ih6qz9bo.AppLanguage.fromJson(
        (jsonSerialization['language'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
    );
  }

  static final t = MemoryTranslationTable();

  static const db = MemoryTranslationRepository._();

  @override
  int? id;

  int memoryId;

  _ih6qz9bo.AppLanguage language;

  String title;

  String body;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MemoryTranslation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MemoryTranslation copyWith({
    int? id,
    int? memoryId,
    _ih6qz9bo.AppLanguage? language,
    String? title,
    String? body,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemoryTranslation',
      if (id != null) 'id': id,
      'memoryId': memoryId,
      'language': language.toJson(),
      'title': title,
      'body': body,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemoryTranslation',
      if (id != null) 'id': id,
      'memoryId': memoryId,
      'language': language.toJson(),
      'title': title,
      'body': body,
    };
  }

  static MemoryTranslationInclude include() {
    return MemoryTranslationInclude._();
  }

  static MemoryTranslationIncludeList includeList({
    _is.WhereExpressionBuilder<MemoryTranslationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MemoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<MemoryTranslationTable>? orderByList,
    MemoryTranslationInclude? include,
  }) {
    return MemoryTranslationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MemoryTranslation.t),
      orderByList: orderByList?.call(MemoryTranslation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemoryTranslationImpl extends MemoryTranslation {
  _MemoryTranslationImpl({
    int? id,
    required int memoryId,
    required _ih6qz9bo.AppLanguage language,
    required String title,
    required String body,
  }) : super._(
         id: id,
         memoryId: memoryId,
         language: language,
         title: title,
         body: body,
       );

  /// Returns a shallow copy of this [MemoryTranslation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MemoryTranslation copyWith({
    Object? id = _Undefined,
    int? memoryId,
    _ih6qz9bo.AppLanguage? language,
    String? title,
    String? body,
  }) {
    return MemoryTranslation(
      id: id is int? ? id : this.id,
      memoryId: memoryId ?? this.memoryId,
      language: language ?? this.language,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }
}

class MemoryTranslationUpdateTable
    extends _is.UpdateTable<MemoryTranslationTable> {
  MemoryTranslationUpdateTable(super.table);

  _is.ColumnValue<int, int> memoryId(int value) => _is.ColumnValue(
    table.memoryId,
    value,
  );

  _is.ColumnValue<_ih6qz9bo.AppLanguage, _ih6qz9bo.AppLanguage> language(
    _ih6qz9bo.AppLanguage value,
  ) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );
}

class MemoryTranslationTable extends _is.Table<int?> {
  MemoryTranslationTable({super.tableRelation})
    : super(tableName: 'memory_translation') {
    updateTable = MemoryTranslationUpdateTable(this);
    memoryId = _is.ColumnInt(
      'memoryId',
      this,
    );
    language = _is.ColumnEnum(
      'language',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
  }

  late final MemoryTranslationUpdateTable updateTable;

  late final _is.ColumnInt memoryId;

  late final _is.ColumnEnum<_ih6qz9bo.AppLanguage> language;

  late final _is.ColumnString title;

  late final _is.ColumnString body;

  @override
  List<_is.Column> get columns => [
    id,
    memoryId,
    language,
    title,
    body,
  ];
}

class MemoryTranslationInclude extends _is.IncludeObject {
  MemoryTranslationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MemoryTranslation.t;
}

class MemoryTranslationIncludeList extends _is.IncludeList {
  MemoryTranslationIncludeList._({
    _is.WhereExpressionBuilder<MemoryTranslationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MemoryTranslation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MemoryTranslation.t;
}

class MemoryTranslationRepository {
  const MemoryTranslationRepository._();

  /// Returns a list of [MemoryTranslation]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<MemoryTranslation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MemoryTranslationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MemoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<MemoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MemoryTranslation>(
      where: where?.call(MemoryTranslation.t),
      orderBy: orderBy?.call(MemoryTranslation.t),
      orderByList: orderByList?.call(MemoryTranslation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MemoryTranslation]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `MemoryTranslation.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<MemoryTranslation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MemoryTranslationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MemoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<MemoryTranslationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MemoryTranslation>(
      where: where?.call(MemoryTranslation.t),
      orderBy: orderBy?.call(MemoryTranslation.t),
      orderByList: orderByList?.call(MemoryTranslation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MemoryTranslation] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<MemoryTranslation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MemoryTranslationTable>? where,
    int? offset,
    _is.OrderByBuilder<MemoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<MemoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MemoryTranslation>(
      where: where?.call(MemoryTranslation.t),
      orderBy: orderBy?.call(MemoryTranslation.t),
      orderByList: orderByList?.call(MemoryTranslation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MemoryTranslation] by its [id] or null if no such row exists.
  Future<MemoryTranslation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MemoryTranslation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MemoryTranslation]s in the list and returns the inserted rows.
  ///
  /// The returned [MemoryTranslation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MemoryTranslation>> insert(
    _is.DatabaseSession session,
    List<MemoryTranslation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MemoryTranslation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MemoryTranslation] and returns the inserted row.
  ///
  /// The returned [MemoryTranslation] will have its `id` field set.
  Future<MemoryTranslation> insertRow(
    _is.DatabaseSession session,
    MemoryTranslation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MemoryTranslation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MemoryTranslation]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [MemoryTranslation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MemoryTranslation>> upsert(
    _is.DatabaseSession session,
    List<MemoryTranslation> rows, {
    required _is.ColumnSelections<MemoryTranslationTable> conflictColumns,
    _is.ColumnSelections<MemoryTranslationTable>? updateColumns,
    _is.WhereExpressionBuilder<MemoryTranslationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MemoryTranslation>(
      rows,
      conflictColumns: conflictColumns(MemoryTranslation.t),
      updateColumns: updateColumns?.call(MemoryTranslation.t),
      updateWhere: updateWhere?.call(MemoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MemoryTranslation] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [MemoryTranslation] will have its `id` field set.
  Future<MemoryTranslation?> upsertRow(
    _is.DatabaseSession session,
    MemoryTranslation row, {
    required _is.ColumnSelections<MemoryTranslationTable> conflictColumns,
    _is.ColumnSelections<MemoryTranslationTable>? updateColumns,
    _is.WhereExpressionBuilder<MemoryTranslationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MemoryTranslation>(
      row,
      conflictColumns: conflictColumns(MemoryTranslation.t),
      updateColumns: updateColumns?.call(MemoryTranslation.t),
      updateWhere: updateWhere?.call(MemoryTranslation.t),
      transaction: transaction,
    );
  }

  /// Updates all [MemoryTranslation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MemoryTranslation>> update(
    _is.DatabaseSession session,
    List<MemoryTranslation> rows, {
    _is.ColumnSelections<MemoryTranslationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MemoryTranslation>(
      rows,
      columns: columns?.call(MemoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MemoryTranslation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MemoryTranslation> updateRow(
    _is.DatabaseSession session,
    MemoryTranslation row, {
    _is.ColumnSelections<MemoryTranslationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MemoryTranslation>(
      row,
      columns: columns?.call(MemoryTranslation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MemoryTranslation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MemoryTranslation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MemoryTranslationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MemoryTranslation>(
      id,
      columnValues: columnValues(MemoryTranslation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MemoryTranslation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MemoryTranslation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MemoryTranslationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MemoryTranslationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MemoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<MemoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MemoryTranslation>(
      columnValues: columnValues(MemoryTranslation.t.updateTable),
      where: where(MemoryTranslation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MemoryTranslation.t),
      orderByList: orderByList?.call(MemoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MemoryTranslation]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MemoryTranslation>> delete(
    _is.DatabaseSession session,
    List<MemoryTranslation> rows, {
    _is.OrderByBuilder<MemoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<MemoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MemoryTranslation>(
      rows,
      orderBy: orderBy?.call(MemoryTranslation.t),
      orderByList: orderByList?.call(MemoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MemoryTranslation].
  Future<MemoryTranslation> deleteRow(
    _is.DatabaseSession session,
    MemoryTranslation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MemoryTranslation>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MemoryTranslation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MemoryTranslationTable> where,
    _is.OrderByBuilder<MemoryTranslationTable>? orderBy,
    _is.OrderByListBuilder<MemoryTranslationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MemoryTranslation>(
      where: where(MemoryTranslation.t),
      orderBy: orderBy?.call(MemoryTranslation.t),
      orderByList: orderByList?.call(MemoryTranslation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MemoryTranslationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MemoryTranslation>(
      where: where?.call(MemoryTranslation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MemoryTranslation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MemoryTranslationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MemoryTranslation>(
      where: where(MemoryTranslation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
