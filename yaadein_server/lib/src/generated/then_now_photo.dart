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

abstract class ThenNowPhoto
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ThenNowPhoto._({
    this.id,
    required this.placeId,
    required this.thenImage,
    required this.thenYearLabel,
    required this.thenAuthor,
    required this.thenLicence,
    required this.thenSourceUrl,
    this.nowPhotoPath,
    this.nowAuthorNickname,
    bool? permissionConfirmed,
    DateTime? createdAt,
  }) : permissionConfirmed = permissionConfirmed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ThenNowPhoto({
    int? id,
    required int placeId,
    required String thenImage,
    required String thenYearLabel,
    required String thenAuthor,
    required String thenLicence,
    required String thenSourceUrl,
    String? nowPhotoPath,
    String? nowAuthorNickname,
    bool? permissionConfirmed,
    DateTime? createdAt,
  }) = _ThenNowPhotoImpl;

  factory ThenNowPhoto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ThenNowPhoto(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      thenImage: jsonSerialization['thenImage'] as String,
      thenYearLabel: jsonSerialization['thenYearLabel'] as String,
      thenAuthor: jsonSerialization['thenAuthor'] as String,
      thenLicence: jsonSerialization['thenLicence'] as String,
      thenSourceUrl: jsonSerialization['thenSourceUrl'] as String,
      nowPhotoPath: jsonSerialization['nowPhotoPath'] as String?,
      nowAuthorNickname: jsonSerialization['nowAuthorNickname'] as String?,
      permissionConfirmed: jsonSerialization['permissionConfirmed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['permissionConfirmed'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ThenNowPhotoTable();

  static const db = ThenNowPhotoRepository._();

  @override
  int? id;

  int placeId;

  String thenImage;

  String thenYearLabel;

  String thenAuthor;

  String thenLicence;

  String thenSourceUrl;

  String? nowPhotoPath;

  String? nowAuthorNickname;

  bool permissionConfirmed;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ThenNowPhoto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ThenNowPhoto copyWith({
    int? id,
    int? placeId,
    String? thenImage,
    String? thenYearLabel,
    String? thenAuthor,
    String? thenLicence,
    String? thenSourceUrl,
    String? nowPhotoPath,
    String? nowAuthorNickname,
    bool? permissionConfirmed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ThenNowPhoto',
      if (id != null) 'id': id,
      'placeId': placeId,
      'thenImage': thenImage,
      'thenYearLabel': thenYearLabel,
      'thenAuthor': thenAuthor,
      'thenLicence': thenLicence,
      'thenSourceUrl': thenSourceUrl,
      if (nowPhotoPath != null) 'nowPhotoPath': nowPhotoPath,
      if (nowAuthorNickname != null) 'nowAuthorNickname': nowAuthorNickname,
      'permissionConfirmed': permissionConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ThenNowPhoto',
      if (id != null) 'id': id,
      'placeId': placeId,
      'thenImage': thenImage,
      'thenYearLabel': thenYearLabel,
      'thenAuthor': thenAuthor,
      'thenLicence': thenLicence,
      'thenSourceUrl': thenSourceUrl,
      if (nowPhotoPath != null) 'nowPhotoPath': nowPhotoPath,
      if (nowAuthorNickname != null) 'nowAuthorNickname': nowAuthorNickname,
      'permissionConfirmed': permissionConfirmed,
      'createdAt': createdAt.toJson(),
    };
  }

  static ThenNowPhotoInclude include() {
    return ThenNowPhotoInclude._();
  }

  static ThenNowPhotoIncludeList includeList({
    _is.WhereExpressionBuilder<ThenNowPhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThenNowPhotoTable>? orderBy,
    _is.OrderByListBuilder<ThenNowPhotoTable>? orderByList,
    ThenNowPhotoInclude? include,
  }) {
    return ThenNowPhotoIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ThenNowPhoto.t),
      orderByList: orderByList?.call(ThenNowPhoto.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ThenNowPhotoImpl extends ThenNowPhoto {
  _ThenNowPhotoImpl({
    int? id,
    required int placeId,
    required String thenImage,
    required String thenYearLabel,
    required String thenAuthor,
    required String thenLicence,
    required String thenSourceUrl,
    String? nowPhotoPath,
    String? nowAuthorNickname,
    bool? permissionConfirmed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         thenImage: thenImage,
         thenYearLabel: thenYearLabel,
         thenAuthor: thenAuthor,
         thenLicence: thenLicence,
         thenSourceUrl: thenSourceUrl,
         nowPhotoPath: nowPhotoPath,
         nowAuthorNickname: nowAuthorNickname,
         permissionConfirmed: permissionConfirmed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ThenNowPhoto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ThenNowPhoto copyWith({
    Object? id = _Undefined,
    int? placeId,
    String? thenImage,
    String? thenYearLabel,
    String? thenAuthor,
    String? thenLicence,
    String? thenSourceUrl,
    Object? nowPhotoPath = _Undefined,
    Object? nowAuthorNickname = _Undefined,
    bool? permissionConfirmed,
    DateTime? createdAt,
  }) {
    return ThenNowPhoto(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      thenImage: thenImage ?? this.thenImage,
      thenYearLabel: thenYearLabel ?? this.thenYearLabel,
      thenAuthor: thenAuthor ?? this.thenAuthor,
      thenLicence: thenLicence ?? this.thenLicence,
      thenSourceUrl: thenSourceUrl ?? this.thenSourceUrl,
      nowPhotoPath: nowPhotoPath is String? ? nowPhotoPath : this.nowPhotoPath,
      nowAuthorNickname: nowAuthorNickname is String?
          ? nowAuthorNickname
          : this.nowAuthorNickname,
      permissionConfirmed: permissionConfirmed ?? this.permissionConfirmed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ThenNowPhotoUpdateTable extends _is.UpdateTable<ThenNowPhotoTable> {
  ThenNowPhotoUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<String, String> thenImage(String value) => _is.ColumnValue(
    table.thenImage,
    value,
  );

  _is.ColumnValue<String, String> thenYearLabel(String value) =>
      _is.ColumnValue(
        table.thenYearLabel,
        value,
      );

  _is.ColumnValue<String, String> thenAuthor(String value) => _is.ColumnValue(
    table.thenAuthor,
    value,
  );

  _is.ColumnValue<String, String> thenLicence(String value) => _is.ColumnValue(
    table.thenLicence,
    value,
  );

  _is.ColumnValue<String, String> thenSourceUrl(String value) =>
      _is.ColumnValue(
        table.thenSourceUrl,
        value,
      );

  _is.ColumnValue<String, String> nowPhotoPath(String? value) =>
      _is.ColumnValue(
        table.nowPhotoPath,
        value,
      );

  _is.ColumnValue<String, String> nowAuthorNickname(String? value) =>
      _is.ColumnValue(
        table.nowAuthorNickname,
        value,
      );

  _is.ColumnValue<bool, bool> permissionConfirmed(bool value) =>
      _is.ColumnValue(
        table.permissionConfirmed,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ThenNowPhotoTable extends _is.Table<int?> {
  ThenNowPhotoTable({super.tableRelation})
    : super(tableName: 'then_now_photo') {
    updateTable = ThenNowPhotoUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    thenImage = _is.ColumnString(
      'thenImage',
      this,
    );
    thenYearLabel = _is.ColumnString(
      'thenYearLabel',
      this,
    );
    thenAuthor = _is.ColumnString(
      'thenAuthor',
      this,
    );
    thenLicence = _is.ColumnString(
      'thenLicence',
      this,
    );
    thenSourceUrl = _is.ColumnString(
      'thenSourceUrl',
      this,
    );
    nowPhotoPath = _is.ColumnString(
      'nowPhotoPath',
      this,
    );
    nowAuthorNickname = _is.ColumnString(
      'nowAuthorNickname',
      this,
    );
    permissionConfirmed = _is.ColumnBool(
      'permissionConfirmed',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ThenNowPhotoUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnString thenImage;

  late final _is.ColumnString thenYearLabel;

  late final _is.ColumnString thenAuthor;

  late final _is.ColumnString thenLicence;

  late final _is.ColumnString thenSourceUrl;

  late final _is.ColumnString nowPhotoPath;

  late final _is.ColumnString nowAuthorNickname;

  late final _is.ColumnBool permissionConfirmed;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    thenImage,
    thenYearLabel,
    thenAuthor,
    thenLicence,
    thenSourceUrl,
    nowPhotoPath,
    nowAuthorNickname,
    permissionConfirmed,
    createdAt,
  ];
}

class ThenNowPhotoInclude extends _is.IncludeObject {
  ThenNowPhotoInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ThenNowPhoto.t;
}

class ThenNowPhotoIncludeList extends _is.IncludeList {
  ThenNowPhotoIncludeList._({
    _is.WhereExpressionBuilder<ThenNowPhotoTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ThenNowPhoto.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ThenNowPhoto.t;
}

class ThenNowPhotoRepository {
  const ThenNowPhotoRepository._();

  /// Returns a list of [ThenNowPhoto]s matching the given query parameters.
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
  Future<List<ThenNowPhoto>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThenNowPhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThenNowPhotoTable>? orderBy,
    _is.OrderByListBuilder<ThenNowPhotoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ThenNowPhoto>(
      where: where?.call(ThenNowPhoto.t),
      orderBy: orderBy?.call(ThenNowPhoto.t),
      orderByList: orderByList?.call(ThenNowPhoto.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ThenNowPhoto]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ThenNowPhoto.t`.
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
  _ida.Stream<List<ThenNowPhoto>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThenNowPhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThenNowPhotoTable>? orderBy,
    _is.OrderByListBuilder<ThenNowPhotoTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ThenNowPhoto>(
      where: where?.call(ThenNowPhoto.t),
      orderBy: orderBy?.call(ThenNowPhoto.t),
      orderByList: orderByList?.call(ThenNowPhoto.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ThenNowPhoto] matching the given query parameters.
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
  Future<ThenNowPhoto?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThenNowPhotoTable>? where,
    int? offset,
    _is.OrderByBuilder<ThenNowPhotoTable>? orderBy,
    _is.OrderByListBuilder<ThenNowPhotoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ThenNowPhoto>(
      where: where?.call(ThenNowPhoto.t),
      orderBy: orderBy?.call(ThenNowPhoto.t),
      orderByList: orderByList?.call(ThenNowPhoto.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ThenNowPhoto] by its [id] or null if no such row exists.
  Future<ThenNowPhoto?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ThenNowPhoto>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ThenNowPhoto]s in the list and returns the inserted rows.
  ///
  /// The returned [ThenNowPhoto]s will have their `id` fields set.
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
  Future<List<ThenNowPhoto>> insert(
    _is.DatabaseSession session,
    List<ThenNowPhoto> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ThenNowPhoto>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ThenNowPhoto] and returns the inserted row.
  ///
  /// The returned [ThenNowPhoto] will have its `id` field set.
  Future<ThenNowPhoto> insertRow(
    _is.DatabaseSession session,
    ThenNowPhoto row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ThenNowPhoto>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ThenNowPhoto]s in the list and returns the resulting rows.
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
  /// The returned [ThenNowPhoto]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ThenNowPhoto>> upsert(
    _is.DatabaseSession session,
    List<ThenNowPhoto> rows, {
    required _is.ColumnSelections<ThenNowPhotoTable> conflictColumns,
    _is.ColumnSelections<ThenNowPhotoTable>? updateColumns,
    _is.WhereExpressionBuilder<ThenNowPhotoTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ThenNowPhoto>(
      rows,
      conflictColumns: conflictColumns(ThenNowPhoto.t),
      updateColumns: updateColumns?.call(ThenNowPhoto.t),
      updateWhere: updateWhere?.call(ThenNowPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ThenNowPhoto] and returns the resulting row.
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
  /// The returned [ThenNowPhoto] will have its `id` field set.
  Future<ThenNowPhoto?> upsertRow(
    _is.DatabaseSession session,
    ThenNowPhoto row, {
    required _is.ColumnSelections<ThenNowPhotoTable> conflictColumns,
    _is.ColumnSelections<ThenNowPhotoTable>? updateColumns,
    _is.WhereExpressionBuilder<ThenNowPhotoTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ThenNowPhoto>(
      row,
      conflictColumns: conflictColumns(ThenNowPhoto.t),
      updateColumns: updateColumns?.call(ThenNowPhoto.t),
      updateWhere: updateWhere?.call(ThenNowPhoto.t),
      transaction: transaction,
    );
  }

  /// Updates all [ThenNowPhoto]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ThenNowPhoto>> update(
    _is.DatabaseSession session,
    List<ThenNowPhoto> rows, {
    _is.ColumnSelections<ThenNowPhotoTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ThenNowPhoto>(
      rows,
      columns: columns?.call(ThenNowPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ThenNowPhoto]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ThenNowPhoto> updateRow(
    _is.DatabaseSession session,
    ThenNowPhoto row, {
    _is.ColumnSelections<ThenNowPhotoTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ThenNowPhoto>(
      row,
      columns: columns?.call(ThenNowPhoto.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ThenNowPhoto] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ThenNowPhoto?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ThenNowPhotoUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ThenNowPhoto>(
      id,
      columnValues: columnValues(ThenNowPhoto.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ThenNowPhoto]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ThenNowPhoto>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ThenNowPhotoUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ThenNowPhotoTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ThenNowPhotoTable>? orderBy,
    _is.OrderByListBuilder<ThenNowPhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ThenNowPhoto>(
      columnValues: columnValues(ThenNowPhoto.t.updateTable),
      where: where(ThenNowPhoto.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ThenNowPhoto.t),
      orderByList: orderByList?.call(ThenNowPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ThenNowPhoto]s in the list and returns the deleted rows.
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
  Future<List<ThenNowPhoto>> delete(
    _is.DatabaseSession session,
    List<ThenNowPhoto> rows, {
    _is.OrderByBuilder<ThenNowPhotoTable>? orderBy,
    _is.OrderByListBuilder<ThenNowPhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ThenNowPhoto>(
      rows,
      orderBy: orderBy?.call(ThenNowPhoto.t),
      orderByList: orderByList?.call(ThenNowPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ThenNowPhoto].
  Future<ThenNowPhoto> deleteRow(
    _is.DatabaseSession session,
    ThenNowPhoto row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ThenNowPhoto>(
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
  Future<List<ThenNowPhoto>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ThenNowPhotoTable> where,
    _is.OrderByBuilder<ThenNowPhotoTable>? orderBy,
    _is.OrderByListBuilder<ThenNowPhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ThenNowPhoto>(
      where: where(ThenNowPhoto.t),
      orderBy: orderBy?.call(ThenNowPhoto.t),
      orderByList: orderByList?.call(ThenNowPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ThenNowPhotoTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ThenNowPhoto>(
      where: where?.call(ThenNowPhoto.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ThenNowPhoto] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ThenNowPhotoTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ThenNowPhoto>(
      where: where(ThenNowPhoto.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
