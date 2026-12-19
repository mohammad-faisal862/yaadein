/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:yaadein_server/src/generated/protocol.dart' as _iyfwwji5;
import 'app_language.dart' as _ih6qz9bo;

abstract class GuestProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GuestProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    required this.favouriteTags,
    DateTime? createdAt,
  }) : preferredLanguage = preferredLanguage ?? _ih6qz9bo.AppLanguage.en,
       createdAt = createdAt ?? DateTime.now();

  factory GuestProfile({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    required List<String> favouriteTags,
    DateTime? createdAt,
  }) = _GuestProfileImpl;

  factory GuestProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuestProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iyfwwji5.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      nickname: jsonSerialization['nickname'] as String,
      preferredLanguage: jsonSerialization['preferredLanguage'] == null
          ? null
          : _ih6qz9bo.AppLanguage.fromJson(
              (jsonSerialization['preferredLanguage'] as String),
            ),
      favouriteTags: _iyfwwji5.Protocol().deserialize<List<String>>(
        jsonSerialization['favouriteTags'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = GuestProfileTable();

  static const db = GuestProfileRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  String nickname;

  _ih6qz9bo.AppLanguage preferredLanguage;

  List<String> favouriteTags;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GuestProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GuestProfile copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedGuestProfile$authUser(),
    String? nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    List<String>? favouriteTags,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuestProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'nickname': nickname,
      'preferredLanguage': preferredLanguage.toJson(),
      'favouriteTags': favouriteTags.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuestProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'nickname': nickname,
      'preferredLanguage': preferredLanguage.toJson(),
      'favouriteTags': favouriteTags.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static GuestProfileInclude include({_iacs.AuthUserInclude? authUser}) {
    return GuestProfileInclude._(authUser: authUser);
  }

  static GuestProfileIncludeList includeList({
    _is.WhereExpressionBuilder<GuestProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestProfileTable>? orderBy,
    _is.OrderByListBuilder<GuestProfileTable>? orderByList,
    GuestProfileInclude? include,
  }) {
    return GuestProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuestProfile.t),
      orderByList: orderByList?.call(GuestProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedGuestProfile$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedGuestProfile$authUser();
}

class _GuestProfileImpl extends GuestProfile {
  _GuestProfileImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    required List<String> favouriteTags,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         nickname: nickname,
         preferredLanguage: preferredLanguage,
         favouriteTags: favouriteTags,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GuestProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GuestProfile copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedGuestProfile$authUser(),
    String? nickname,
    _ih6qz9bo.AppLanguage? preferredLanguage,
    List<String>? favouriteTags,
    DateTime? createdAt,
  }) {
    return GuestProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      nickname: nickname ?? this.nickname,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      favouriteTags:
          favouriteTags ?? this.favouriteTags.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class GuestProfileUpdateTable extends _is.UpdateTable<GuestProfileTable> {
  GuestProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> nickname(String value) => _is.ColumnValue(
    table.nickname,
    value,
  );

  _is.ColumnValue<_ih6qz9bo.AppLanguage, _ih6qz9bo.AppLanguage>
  preferredLanguage(_ih6qz9bo.AppLanguage value) => _is.ColumnValue(
    table.preferredLanguage,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> favouriteTags(
    List<String> value,
  ) => _is.ColumnValue(
    table.favouriteTags,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class GuestProfileTable extends _is.Table<int?> {
  GuestProfileTable({super.tableRelation}) : super(tableName: 'guest_profile') {
    updateTable = GuestProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    nickname = _is.ColumnString(
      'nickname',
      this,
    );
    preferredLanguage = _is.ColumnEnum(
      'preferredLanguage',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    favouriteTags = _is.ColumnSerializable<List<String>>(
      'favouriteTags',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final GuestProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString nickname;

  late final _is.ColumnEnum<_ih6qz9bo.AppLanguage> preferredLanguage;

  late final _is.ColumnSerializable<List<String>> favouriteTags;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: GuestProfile.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    nickname,
    preferredLanguage,
    favouriteTags,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class GuestProfileInclude extends _is.IncludeObject {
  GuestProfileInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => GuestProfile.t;
}

class GuestProfileIncludeList extends _is.IncludeList {
  GuestProfileIncludeList._({
    _is.WhereExpressionBuilder<GuestProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GuestProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GuestProfile.t;
}

class GuestProfileRepository {
  const GuestProfileRepository._();

  final attachRow = const GuestProfileAttachRowRepository._();

  /// Returns a list of [GuestProfile]s matching the given query parameters.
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
  Future<List<GuestProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestProfileTable>? orderBy,
    _is.OrderByListBuilder<GuestProfileTable>? orderByList,
    _is.Transaction? transaction,
    GuestProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GuestProfile>(
      where: where?.call(GuestProfile.t),
      orderBy: orderBy?.call(GuestProfile.t),
      orderByList: orderByList?.call(GuestProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GuestProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GuestProfile.t`.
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
  _ida.Stream<List<GuestProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestProfileTable>? orderBy,
    _is.OrderByListBuilder<GuestProfileTable>? orderByList,
    GuestProfileInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GuestProfile>(
      where: where?.call(GuestProfile.t),
      orderBy: orderBy?.call(GuestProfile.t),
      orderByList: orderByList?.call(GuestProfile.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GuestProfile] matching the given query parameters.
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
  Future<GuestProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<GuestProfileTable>? orderBy,
    _is.OrderByListBuilder<GuestProfileTable>? orderByList,
    _is.Transaction? transaction,
    GuestProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GuestProfile>(
      where: where?.call(GuestProfile.t),
      orderBy: orderBy?.call(GuestProfile.t),
      orderByList: orderByList?.call(GuestProfile.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GuestProfile] by its [id] or null if no such row exists.
  Future<GuestProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    GuestProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GuestProfile>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GuestProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [GuestProfile]s will have their `id` fields set.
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
  Future<List<GuestProfile>> insert(
    _is.DatabaseSession session,
    List<GuestProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GuestProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GuestProfile] and returns the inserted row.
  ///
  /// The returned [GuestProfile] will have its `id` field set.
  Future<GuestProfile> insertRow(
    _is.DatabaseSession session,
    GuestProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GuestProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GuestProfile]s in the list and returns the resulting rows.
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
  /// The returned [GuestProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuestProfile>> upsert(
    _is.DatabaseSession session,
    List<GuestProfile> rows, {
    required _is.ColumnSelections<GuestProfileTable> conflictColumns,
    _is.ColumnSelections<GuestProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<GuestProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GuestProfile>(
      rows,
      conflictColumns: conflictColumns(GuestProfile.t),
      updateColumns: updateColumns?.call(GuestProfile.t),
      updateWhere: updateWhere?.call(GuestProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GuestProfile] and returns the resulting row.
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
  /// The returned [GuestProfile] will have its `id` field set.
  Future<GuestProfile?> upsertRow(
    _is.DatabaseSession session,
    GuestProfile row, {
    required _is.ColumnSelections<GuestProfileTable> conflictColumns,
    _is.ColumnSelections<GuestProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<GuestProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GuestProfile>(
      row,
      conflictColumns: conflictColumns(GuestProfile.t),
      updateColumns: updateColumns?.call(GuestProfile.t),
      updateWhere: updateWhere?.call(GuestProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [GuestProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuestProfile>> update(
    _is.DatabaseSession session,
    List<GuestProfile> rows, {
    _is.ColumnSelections<GuestProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GuestProfile>(
      rows,
      columns: columns?.call(GuestProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GuestProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GuestProfile> updateRow(
    _is.DatabaseSession session,
    GuestProfile row, {
    _is.ColumnSelections<GuestProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GuestProfile>(
      row,
      columns: columns?.call(GuestProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GuestProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GuestProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GuestProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GuestProfile>(
      id,
      columnValues: columnValues(GuestProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GuestProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuestProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GuestProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<GuestProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuestProfileTable>? orderBy,
    _is.OrderByListBuilder<GuestProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GuestProfile>(
      columnValues: columnValues(GuestProfile.t.updateTable),
      where: where(GuestProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuestProfile.t),
      orderByList: orderByList?.call(GuestProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GuestProfile]s in the list and returns the deleted rows.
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
  Future<List<GuestProfile>> delete(
    _is.DatabaseSession session,
    List<GuestProfile> rows, {
    _is.OrderByBuilder<GuestProfileTable>? orderBy,
    _is.OrderByListBuilder<GuestProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GuestProfile>(
      rows,
      orderBy: orderBy?.call(GuestProfile.t),
      orderByList: orderByList?.call(GuestProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GuestProfile].
  Future<GuestProfile> deleteRow(
    _is.DatabaseSession session,
    GuestProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GuestProfile>(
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
  Future<List<GuestProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuestProfileTable> where,
    _is.OrderByBuilder<GuestProfileTable>? orderBy,
    _is.OrderByListBuilder<GuestProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GuestProfile>(
      where: where(GuestProfile.t),
      orderBy: orderBy?.call(GuestProfile.t),
      orderByList: orderByList?.call(GuestProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuestProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GuestProfile>(
      where: where?.call(GuestProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GuestProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuestProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GuestProfile>(
      where: where(GuestProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class GuestProfileAttachRowRepository {
  const GuestProfileAttachRowRepository._();

  /// Creates a relation between the given [GuestProfile] and [AuthUser]
  /// by setting the [GuestProfile]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    GuestProfile guestProfile,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (guestProfile.id == null) {
      throw ArgumentError.notNull('guestProfile.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $guestProfile = guestProfile.copyWith(authUserId: authUser.id);
    await session.db.updateRow<GuestProfile>(
      $guestProfile,
      columns: [GuestProfile.t.authUserId],
      transaction: transaction,
    );
  }
}
