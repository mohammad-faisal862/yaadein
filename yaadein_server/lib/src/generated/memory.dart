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
import 'package:yaadein_server/src/generated/protocol.dart' as _iyfwwji5;
import 'app_language.dart' as _ih6qz9bo;
import 'memory_category.dart' as _ilezi8hb;
import 'memory_media_type.dart' as _ipbantcb;
import 'memory_permission.dart' as _iosf6k9p;

abstract class Memory implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Memory._({
    this.id,
    required this.placeId,
    this.authorProfileId,
    required this.authorLabel,
    required this.category,
    required this.originalLanguage,
    required this.title,
    required this.body,
    required this.sourceName,
    this.sourceUrl,
    _iosf6k9p.MemoryPermission? permission,
    required this.tags,
    this.hashtags,
    this.photoPath,
    _ipbantcb.MemoryMediaType? mediaType,
    this.mediaPath,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  }) : permission = permission ?? _iosf6k9p.MemoryPermission.publicShare,
       mediaType = mediaType ?? _ipbantcb.MemoryMediaType.text,
       isSeeded = isSeeded ?? false,
       isSample = isSample ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Memory({
    int? id,
    required int placeId,
    int? authorProfileId,
    required String authorLabel,
    required _ilezi8hb.MemoryCategory category,
    required _ih6qz9bo.AppLanguage originalLanguage,
    required String title,
    required String body,
    required String sourceName,
    String? sourceUrl,
    _iosf6k9p.MemoryPermission? permission,
    required List<String> tags,
    List<String>? hashtags,
    String? photoPath,
    _ipbantcb.MemoryMediaType? mediaType,
    String? mediaPath,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  }) = _MemoryImpl;

  factory Memory.fromJson(Map<String, dynamic> jsonSerialization) {
    return Memory(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      authorProfileId: jsonSerialization['authorProfileId'] as int?,
      authorLabel: jsonSerialization['authorLabel'] as String,
      category: _ilezi8hb.MemoryCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      originalLanguage: _ih6qz9bo.AppLanguage.fromJson(
        (jsonSerialization['originalLanguage'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      sourceName: jsonSerialization['sourceName'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String?,
      permission: jsonSerialization['permission'] == null
          ? null
          : _iosf6k9p.MemoryPermission.fromJson(
              (jsonSerialization['permission'] as String),
            ),
      tags: _iyfwwji5.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      hashtags: jsonSerialization['hashtags'] == null
          ? null
          : _iyfwwji5.Protocol().deserialize<List<String>>(
              jsonSerialization['hashtags'],
            ),
      photoPath: jsonSerialization['photoPath'] as String?,
      mediaType: jsonSerialization['mediaType'] == null
          ? null
          : _ipbantcb.MemoryMediaType.fromJson(
              (jsonSerialization['mediaType'] as String),
            ),
      mediaPath: jsonSerialization['mediaPath'] as String?,
      isSeeded: jsonSerialization['isSeeded'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSeeded']),
      isSample: jsonSerialization['isSample'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSample']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = MemoryTable();

  static const db = MemoryRepository._();

  @override
  int? id;

  int placeId;

  int? authorProfileId;

  String authorLabel;

  _ilezi8hb.MemoryCategory category;

  _ih6qz9bo.AppLanguage originalLanguage;

  String title;

  String body;

  String sourceName;

  String? sourceUrl;

  _iosf6k9p.MemoryPermission permission;

  List<String> tags;

  List<String>? hashtags;

  String? photoPath;

  _ipbantcb.MemoryMediaType mediaType;

  String? mediaPath;

  bool isSeeded;

  bool isSample;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Memory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Memory copyWith({
    int? id,
    int? placeId,
    int? authorProfileId,
    String? authorLabel,
    _ilezi8hb.MemoryCategory? category,
    _ih6qz9bo.AppLanguage? originalLanguage,
    String? title,
    String? body,
    String? sourceName,
    String? sourceUrl,
    _iosf6k9p.MemoryPermission? permission,
    List<String>? tags,
    List<String>? hashtags = const _is.$UndefinedList<String>(),
    String? photoPath,
    _ipbantcb.MemoryMediaType? mediaType,
    String? mediaPath,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Memory',
      if (id != null) 'id': id,
      'placeId': placeId,
      if (authorProfileId != null) 'authorProfileId': authorProfileId,
      'authorLabel': authorLabel,
      'category': category.toJson(),
      'originalLanguage': originalLanguage.toJson(),
      'title': title,
      'body': body,
      'sourceName': sourceName,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      'permission': permission.toJson(),
      'tags': tags.toJson(),
      if (hashtags != null) 'hashtags': hashtags?.toJson(),
      if (photoPath != null) 'photoPath': photoPath,
      'mediaType': mediaType.toJson(),
      if (mediaPath != null) 'mediaPath': mediaPath,
      'isSeeded': isSeeded,
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Memory',
      if (id != null) 'id': id,
      'placeId': placeId,
      if (authorProfileId != null) 'authorProfileId': authorProfileId,
      'authorLabel': authorLabel,
      'category': category.toJson(),
      'originalLanguage': originalLanguage.toJson(),
      'title': title,
      'body': body,
      'sourceName': sourceName,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      'permission': permission.toJson(),
      'tags': tags.toJson(),
      if (hashtags != null) 'hashtags': hashtags?.toJson(),
      if (photoPath != null) 'photoPath': photoPath,
      'mediaType': mediaType.toJson(),
      if (mediaPath != null) 'mediaPath': mediaPath,
      'isSeeded': isSeeded,
      'isSample': isSample,
      'createdAt': createdAt.toJson(),
    };
  }

  static MemoryInclude include() {
    return MemoryInclude._();
  }

  static MemoryIncludeList includeList({
    _is.WhereExpressionBuilder<MemoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MemoryTable>? orderBy,
    _is.OrderByListBuilder<MemoryTable>? orderByList,
    MemoryInclude? include,
  }) {
    return MemoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Memory.t),
      orderByList: orderByList?.call(Memory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemoryImpl extends Memory {
  _MemoryImpl({
    int? id,
    required int placeId,
    int? authorProfileId,
    required String authorLabel,
    required _ilezi8hb.MemoryCategory category,
    required _ih6qz9bo.AppLanguage originalLanguage,
    required String title,
    required String body,
    required String sourceName,
    String? sourceUrl,
    _iosf6k9p.MemoryPermission? permission,
    required List<String> tags,
    List<String>? hashtags,
    String? photoPath,
    _ipbantcb.MemoryMediaType? mediaType,
    String? mediaPath,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  }) : super._(
         id: id,
         placeId: placeId,
         authorProfileId: authorProfileId,
         authorLabel: authorLabel,
         category: category,
         originalLanguage: originalLanguage,
         title: title,
         body: body,
         sourceName: sourceName,
         sourceUrl: sourceUrl,
         permission: permission,
         tags: tags,
         hashtags: hashtags,
         photoPath: photoPath,
         mediaType: mediaType,
         mediaPath: mediaPath,
         isSeeded: isSeeded,
         isSample: isSample,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Memory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Memory copyWith({
    Object? id = _Undefined,
    int? placeId,
    Object? authorProfileId = _Undefined,
    String? authorLabel,
    _ilezi8hb.MemoryCategory? category,
    _ih6qz9bo.AppLanguage? originalLanguage,
    String? title,
    String? body,
    String? sourceName,
    Object? sourceUrl = _Undefined,
    _iosf6k9p.MemoryPermission? permission,
    List<String>? tags,
    List<String>? hashtags = const _is.$UndefinedList<String>(),
    Object? photoPath = _Undefined,
    _ipbantcb.MemoryMediaType? mediaType,
    Object? mediaPath = _Undefined,
    bool? isSeeded,
    bool? isSample,
    DateTime? createdAt,
  }) {
    return Memory(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      authorProfileId: authorProfileId is int?
          ? authorProfileId
          : this.authorProfileId,
      authorLabel: authorLabel ?? this.authorLabel,
      category: category ?? this.category,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      title: title ?? this.title,
      body: body ?? this.body,
      sourceName: sourceName ?? this.sourceName,
      sourceUrl: sourceUrl is String? ? sourceUrl : this.sourceUrl,
      permission: permission ?? this.permission,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      hashtags: hashtags is _is.UndefinedSentinel
          ? this.hashtags?.map((e0) => e0).toList()
          : hashtags,
      photoPath: photoPath is String? ? photoPath : this.photoPath,
      mediaType: mediaType ?? this.mediaType,
      mediaPath: mediaPath is String? ? mediaPath : this.mediaPath,
      isSeeded: isSeeded ?? this.isSeeded,
      isSample: isSample ?? this.isSample,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class MemoryUpdateTable extends _is.UpdateTable<MemoryTable> {
  MemoryUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<int, int> authorProfileId(int? value) => _is.ColumnValue(
    table.authorProfileId,
    value,
  );

  _is.ColumnValue<String, String> authorLabel(String value) => _is.ColumnValue(
    table.authorLabel,
    value,
  );

  _is.ColumnValue<_ilezi8hb.MemoryCategory, _ilezi8hb.MemoryCategory> category(
    _ilezi8hb.MemoryCategory value,
  ) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<_ih6qz9bo.AppLanguage, _ih6qz9bo.AppLanguage>
  originalLanguage(_ih6qz9bo.AppLanguage value) => _is.ColumnValue(
    table.originalLanguage,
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

  _is.ColumnValue<String, String> sourceName(String value) => _is.ColumnValue(
    table.sourceName,
    value,
  );

  _is.ColumnValue<String, String> sourceUrl(String? value) => _is.ColumnValue(
    table.sourceUrl,
    value,
  );

  _is.ColumnValue<_iosf6k9p.MemoryPermission, _iosf6k9p.MemoryPermission>
  permission(_iosf6k9p.MemoryPermission value) => _is.ColumnValue(
    table.permission,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> tags(List<String> value) =>
      _is.ColumnValue(
        table.tags,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> hashtags(List<String>? value) =>
      _is.ColumnValue(
        table.hashtags,
        value,
      );

  _is.ColumnValue<String, String> photoPath(String? value) => _is.ColumnValue(
    table.photoPath,
    value,
  );

  _is.ColumnValue<_ipbantcb.MemoryMediaType, _ipbantcb.MemoryMediaType>
  mediaType(_ipbantcb.MemoryMediaType value) => _is.ColumnValue(
    table.mediaType,
    value,
  );

  _is.ColumnValue<String, String> mediaPath(String? value) => _is.ColumnValue(
    table.mediaPath,
    value,
  );

  _is.ColumnValue<bool, bool> isSeeded(bool value) => _is.ColumnValue(
    table.isSeeded,
    value,
  );

  _is.ColumnValue<bool, bool> isSample(bool value) => _is.ColumnValue(
    table.isSample,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class MemoryTable extends _is.Table<int?> {
  MemoryTable({super.tableRelation}) : super(tableName: 'memory') {
    updateTable = MemoryUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    authorProfileId = _is.ColumnInt(
      'authorProfileId',
      this,
    );
    authorLabel = _is.ColumnString(
      'authorLabel',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    originalLanguage = _is.ColumnEnum(
      'originalLanguage',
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
    sourceName = _is.ColumnString(
      'sourceName',
      this,
    );
    sourceUrl = _is.ColumnString(
      'sourceUrl',
      this,
    );
    permission = _is.ColumnEnum(
      'permission',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    tags = _is.ColumnSerializable<List<String>>(
      'tags',
      this,
    );
    hashtags = _is.ColumnSerializable<List<String>>(
      'hashtags',
      this,
    );
    photoPath = _is.ColumnString(
      'photoPath',
      this,
    );
    mediaType = _is.ColumnEnum(
      'mediaType',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    mediaPath = _is.ColumnString(
      'mediaPath',
      this,
    );
    isSeeded = _is.ColumnBool(
      'isSeeded',
      this,
      hasDefault: true,
    );
    isSample = _is.ColumnBool(
      'isSample',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final MemoryUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnInt authorProfileId;

  late final _is.ColumnString authorLabel;

  late final _is.ColumnEnum<_ilezi8hb.MemoryCategory> category;

  late final _is.ColumnEnum<_ih6qz9bo.AppLanguage> originalLanguage;

  late final _is.ColumnString title;

  late final _is.ColumnString body;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnEnum<_iosf6k9p.MemoryPermission> permission;

  late final _is.ColumnSerializable<List<String>> tags;

  late final _is.ColumnSerializable<List<String>> hashtags;

  late final _is.ColumnString photoPath;

  late final _is.ColumnEnum<_ipbantcb.MemoryMediaType> mediaType;

  late final _is.ColumnString mediaPath;

  late final _is.ColumnBool isSeeded;

  late final _is.ColumnBool isSample;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    authorProfileId,
    authorLabel,
    category,
    originalLanguage,
    title,
    body,
    sourceName,
    sourceUrl,
    permission,
    tags,
    hashtags,
    photoPath,
    mediaType,
    mediaPath,
    isSeeded,
    isSample,
    createdAt,
  ];
}

class MemoryInclude extends _is.IncludeObject {
  MemoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Memory.t;
}

class MemoryIncludeList extends _is.IncludeList {
  MemoryIncludeList._({
    _is.WhereExpressionBuilder<MemoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Memory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Memory.t;
}

class MemoryRepository {
  const MemoryRepository._();

  /// Returns a list of [Memory]s matching the given query parameters.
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
  Future<List<Memory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MemoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MemoryTable>? orderBy,
    _is.OrderByListBuilder<MemoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Memory>(
      where: where?.call(Memory.t),
      orderBy: orderBy?.call(Memory.t),
      orderByList: orderByList?.call(Memory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Memory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Memory.t`.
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
  _ida.Stream<List<Memory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MemoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MemoryTable>? orderBy,
    _is.OrderByListBuilder<MemoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Memory>(
      where: where?.call(Memory.t),
      orderBy: orderBy?.call(Memory.t),
      orderByList: orderByList?.call(Memory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Memory] matching the given query parameters.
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
  Future<Memory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MemoryTable>? where,
    int? offset,
    _is.OrderByBuilder<MemoryTable>? orderBy,
    _is.OrderByListBuilder<MemoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Memory>(
      where: where?.call(Memory.t),
      orderBy: orderBy?.call(Memory.t),
      orderByList: orderByList?.call(Memory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Memory] by its [id] or null if no such row exists.
  Future<Memory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Memory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Memory]s in the list and returns the inserted rows.
  ///
  /// The returned [Memory]s will have their `id` fields set.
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
  Future<List<Memory>> insert(
    _is.DatabaseSession session,
    List<Memory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Memory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Memory] and returns the inserted row.
  ///
  /// The returned [Memory] will have its `id` field set.
  Future<Memory> insertRow(
    _is.DatabaseSession session,
    Memory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Memory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Memory]s in the list and returns the resulting rows.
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
  /// The returned [Memory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Memory>> upsert(
    _is.DatabaseSession session,
    List<Memory> rows, {
    required _is.ColumnSelections<MemoryTable> conflictColumns,
    _is.ColumnSelections<MemoryTable>? updateColumns,
    _is.WhereExpressionBuilder<MemoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Memory>(
      rows,
      conflictColumns: conflictColumns(Memory.t),
      updateColumns: updateColumns?.call(Memory.t),
      updateWhere: updateWhere?.call(Memory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Memory] and returns the resulting row.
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
  /// The returned [Memory] will have its `id` field set.
  Future<Memory?> upsertRow(
    _is.DatabaseSession session,
    Memory row, {
    required _is.ColumnSelections<MemoryTable> conflictColumns,
    _is.ColumnSelections<MemoryTable>? updateColumns,
    _is.WhereExpressionBuilder<MemoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Memory>(
      row,
      conflictColumns: conflictColumns(Memory.t),
      updateColumns: updateColumns?.call(Memory.t),
      updateWhere: updateWhere?.call(Memory.t),
      transaction: transaction,
    );
  }

  /// Updates all [Memory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Memory>> update(
    _is.DatabaseSession session,
    List<Memory> rows, {
    _is.ColumnSelections<MemoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Memory>(
      rows,
      columns: columns?.call(Memory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Memory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Memory> updateRow(
    _is.DatabaseSession session,
    Memory row, {
    _is.ColumnSelections<MemoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Memory>(
      row,
      columns: columns?.call(Memory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Memory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Memory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MemoryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Memory>(
      id,
      columnValues: columnValues(Memory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Memory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Memory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MemoryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MemoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MemoryTable>? orderBy,
    _is.OrderByListBuilder<MemoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Memory>(
      columnValues: columnValues(Memory.t.updateTable),
      where: where(Memory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Memory.t),
      orderByList: orderByList?.call(Memory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Memory]s in the list and returns the deleted rows.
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
  Future<List<Memory>> delete(
    _is.DatabaseSession session,
    List<Memory> rows, {
    _is.OrderByBuilder<MemoryTable>? orderBy,
    _is.OrderByListBuilder<MemoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Memory>(
      rows,
      orderBy: orderBy?.call(Memory.t),
      orderByList: orderByList?.call(Memory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Memory].
  Future<Memory> deleteRow(
    _is.DatabaseSession session,
    Memory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Memory>(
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
  Future<List<Memory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MemoryTable> where,
    _is.OrderByBuilder<MemoryTable>? orderBy,
    _is.OrderByListBuilder<MemoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Memory>(
      where: where(Memory.t),
      orderBy: orderBy?.call(Memory.t),
      orderByList: orderByList?.call(Memory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MemoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Memory>(
      where: where?.call(Memory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Memory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MemoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Memory>(
      where: where(Memory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
