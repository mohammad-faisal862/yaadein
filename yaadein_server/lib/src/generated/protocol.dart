/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:yaadein_server/src/generated/nearby_memory_item.dart'
    as _i0w9wpty;
import 'package:yaadein_server/src/generated/place.dart' as _ix413ef7;
import 'package:yaadein_server/src/generated/place_summary.dart' as _ie8tkjoo;
import 'app_language.dart' as _ih6qz9bo;
import 'guest_join_result.dart' as _iswydqqv;
import 'guest_profile.dart' as _iqfxp1s0;
import 'history_answer.dart' as _iqi46qx2;
import 'history_citation.dart' as _ifks72uz;
import 'memory.dart' as _imoxzp83;
import 'memory_category.dart' as _ilezi8hb;
import 'memory_media_type.dart' as _ipbantcb;
import 'memory_permission.dart' as _iosf6k9p;
import 'memory_translation.dart' as _icn0ilet;
import 'memory_validation_exception.dart' as _ikq28gyp;
import 'memory_view.dart' as _in3xdxo2;
import 'nearby_memory_item.dart' as _ii3cbd1w;
import 'photo_upload_info.dart' as _iegvy1ty;
import 'place.dart' as _isaqapjx;
import 'place_detail.dart' as _i3w85iyg;
import 'place_summary.dart' as _ii5fgyds;
import 'then_now_photo.dart' as _ij1xb10o;
import 'then_now_view.dart' as _ih7zymmu;
export 'app_language.dart';
export 'guest_join_result.dart';
export 'guest_profile.dart';
export 'history_answer.dart';
export 'history_citation.dart';
export 'memory.dart';
export 'memory_category.dart';
export 'memory_media_type.dart';
export 'memory_permission.dart';
export 'memory_translation.dart';
export 'memory_validation_exception.dart';
export 'memory_view.dart';
export 'nearby_memory_item.dart';
export 'photo_upload_info.dart';
export 'place.dart';
export 'place_detail.dart';
export 'place_summary.dart';
export 'then_now_photo.dart';
export 'then_now_view.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ih6qz9bo.AppLanguage>,
          _is.getType<_iswydqqv.GuestJoinResult>,
          _is.getType<_iqfxp1s0.GuestProfile>,
          _is.getType<_iqi46qx2.HistoryAnswer>,
          _is.getType<_ifks72uz.HistoryCitation>,
          _is.getType<_imoxzp83.Memory>,
          _is.getType<_ilezi8hb.MemoryCategory>,
          _is.getType<_ipbantcb.MemoryMediaType>,
          _is.getType<_iosf6k9p.MemoryPermission>,
          _is.getType<_icn0ilet.MemoryTranslation>,
          _is.getType<_ikq28gyp.MemoryValidationException>,
          _is.getType<_in3xdxo2.MemoryView>,
          _is.getType<_ii3cbd1w.NearbyMemoryItem>,
          _is.getType<_iegvy1ty.PhotoUploadInfo>,
          _is.getType<_isaqapjx.Place>,
          _is.getType<_i3w85iyg.PlaceDetail>,
          _is.getType<_ii5fgyds.PlaceSummary>,
          _is.getType<_ij1xb10o.ThenNowPhoto>,
          _is.getType<_ih7zymmu.ThenNowView>,
          _is.getType<_ih6qz9bo.AppLanguage?>,
          _is.getType<_iswydqqv.GuestJoinResult?>,
          _is.getType<_iqfxp1s0.GuestProfile?>,
          _is.getType<_iqi46qx2.HistoryAnswer?>,
          _is.getType<_ifks72uz.HistoryCitation?>,
          _is.getType<_imoxzp83.Memory?>,
          _is.getType<_ilezi8hb.MemoryCategory?>,
          _is.getType<_ipbantcb.MemoryMediaType?>,
          _is.getType<_iosf6k9p.MemoryPermission?>,
          _is.getType<_icn0ilet.MemoryTranslation?>,
          _is.getType<_ikq28gyp.MemoryValidationException?>,
          _is.getType<_in3xdxo2.MemoryView?>,
          _is.getType<_ii3cbd1w.NearbyMemoryItem?>,
          _is.getType<_iegvy1ty.PhotoUploadInfo?>,
          _is.getType<_isaqapjx.Place?>,
          _is.getType<_i3w85iyg.PlaceDetail?>,
          _is.getType<_ii5fgyds.PlaceSummary?>,
          _is.getType<_ij1xb10o.ThenNowPhoto?>,
          _is.getType<_ih7zymmu.ThenNowView?>,
          _is.getType<List<String>>,
          _is.getType<List<_ifks72uz.HistoryCitation>>,
          _is.getType<List<String>?>,
          _is.getType<List<_in3xdxo2.MemoryView>>,
          _is.getType<List<String>>,
          _is.getType<List<_i0w9wpty.NearbyMemoryItem>>,
          _is.getType<List<_ix413ef7.Place>>,
          _is.getType<List<_ie8tkjoo.PlaceSummary>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'AppLanguage',
          'GuestJoinResult',
          'GuestProfile',
          'HistoryAnswer',
          'HistoryCitation',
          'Memory',
          'MemoryCategory',
          'MemoryMediaType',
          'MemoryPermission',
          'MemoryTranslation',
          'MemoryValidationException',
          'MemoryView',
          'NearbyMemoryItem',
          'PhotoUploadInfo',
          'Place',
          'PlaceDetail',
          'PlaceSummary',
          'ThenNowPhoto',
          'ThenNowView',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'guest_profile',
      dartName: 'GuestProfile',
      schema: 'public',
      module: 'yaadein',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'nickname',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'preferredLanguage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AppLanguage',
          columnDefault: '\'en\'',
        ),
        _isp.ColumnDefinition(
          name: 'favouriteTags',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'guest_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'guest_profile_auth_user_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'memory',
      dartName: 'Memory',
      schema: 'public',
      module: 'yaadein',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'placeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'authorProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'authorLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MemoryCategory',
        ),
        _isp.ColumnDefinition(
          name: 'originalLanguage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AppLanguage',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'permission',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MemoryPermission',
          columnDefault: '\'publicShare\'',
        ),
        _isp.ColumnDefinition(
          name: 'tags',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'hashtags',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _isp.ColumnDefinition(
          name: 'photoPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'mediaType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MemoryMediaType',
          columnDefault: '\'text\'',
        ),
        _isp.ColumnDefinition(
          name: 'mediaPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isSeeded',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isSample',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'memory_fk_0',
          columns: ['placeId'],
          referenceTable: 'place',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'memory_fk_1',
          columns: ['authorProfileId'],
          referenceTable: 'guest_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'memory_place_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'placeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'memory_translation',
      dartName: 'MemoryTranslation',
      schema: 'public',
      module: 'yaadein',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'memoryId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AppLanguage',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'memory_translation_fk_0',
          columns: ['memoryId'],
          referenceTable: 'memory',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'memory_translation_memory_lang_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'memoryId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'language',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'place',
      dartName: 'Place',
      schema: 'public',
      module: 'yaadein',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nameEn',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nameHi',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nameTe',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'shortDescEn',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'shortDescHi',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'shortDescTe',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'areaLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'tags',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'thenImageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'thenYearLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'thenSourceName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'thenSourceUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'nowImageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoAssetPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoAuthor',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoLicense',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoSourceUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoImage',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'isSeeded',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdByProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'place_fk_0',
          columns: ['createdByProfileId'],
          referenceTable: 'guest_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'place__slug__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'then_now_photo',
      dartName: 'ThenNowPhoto',
      schema: 'public',
      module: 'yaadein',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'placeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'thenImage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'thenYearLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'thenAuthor',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'thenLicence',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'thenSourceUrl',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nowPhotoPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'nowAuthorNickname',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'permissionConfirmed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'then_now_photo_fk_0',
          columns: ['placeId'],
          referenceTable: 'place',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'then_now_place_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'placeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ih6qz9bo.AppLanguage) {
      return _ih6qz9bo.AppLanguage.fromJson(data) as T;
    }
    if (t == _iswydqqv.GuestJoinResult) {
      return _iswydqqv.GuestJoinResult.fromJson(data) as T;
    }
    if (t == _iqfxp1s0.GuestProfile) {
      return _iqfxp1s0.GuestProfile.fromJson(data) as T;
    }
    if (t == _iqi46qx2.HistoryAnswer) {
      return _iqi46qx2.HistoryAnswer.fromJson(data) as T;
    }
    if (t == _ifks72uz.HistoryCitation) {
      return _ifks72uz.HistoryCitation.fromJson(data) as T;
    }
    if (t == _imoxzp83.Memory) {
      return _imoxzp83.Memory.fromJson(data) as T;
    }
    if (t == _ilezi8hb.MemoryCategory) {
      return _ilezi8hb.MemoryCategory.fromJson(data) as T;
    }
    if (t == _ipbantcb.MemoryMediaType) {
      return _ipbantcb.MemoryMediaType.fromJson(data) as T;
    }
    if (t == _iosf6k9p.MemoryPermission) {
      return _iosf6k9p.MemoryPermission.fromJson(data) as T;
    }
    if (t == _icn0ilet.MemoryTranslation) {
      return _icn0ilet.MemoryTranslation.fromJson(data) as T;
    }
    if (t == _ikq28gyp.MemoryValidationException) {
      return _ikq28gyp.MemoryValidationException.fromJson(data) as T;
    }
    if (t == _in3xdxo2.MemoryView) {
      return _in3xdxo2.MemoryView.fromJson(data) as T;
    }
    if (t == _ii3cbd1w.NearbyMemoryItem) {
      return _ii3cbd1w.NearbyMemoryItem.fromJson(data) as T;
    }
    if (t == _iegvy1ty.PhotoUploadInfo) {
      return _iegvy1ty.PhotoUploadInfo.fromJson(data) as T;
    }
    if (t == _isaqapjx.Place) {
      return _isaqapjx.Place.fromJson(data) as T;
    }
    if (t == _i3w85iyg.PlaceDetail) {
      return _i3w85iyg.PlaceDetail.fromJson(data) as T;
    }
    if (t == _ii5fgyds.PlaceSummary) {
      return _ii5fgyds.PlaceSummary.fromJson(data) as T;
    }
    if (t == _ij1xb10o.ThenNowPhoto) {
      return _ij1xb10o.ThenNowPhoto.fromJson(data) as T;
    }
    if (t == _ih7zymmu.ThenNowView) {
      return _ih7zymmu.ThenNowView.fromJson(data) as T;
    }
    if (t == _is.getType<_ih6qz9bo.AppLanguage?>()) {
      return (data != null ? _ih6qz9bo.AppLanguage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iswydqqv.GuestJoinResult?>()) {
      return (data != null ? _iswydqqv.GuestJoinResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqfxp1s0.GuestProfile?>()) {
      return (data != null ? _iqfxp1s0.GuestProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqi46qx2.HistoryAnswer?>()) {
      return (data != null ? _iqi46qx2.HistoryAnswer.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifks72uz.HistoryCitation?>()) {
      return (data != null ? _ifks72uz.HistoryCitation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imoxzp83.Memory?>()) {
      return (data != null ? _imoxzp83.Memory.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ilezi8hb.MemoryCategory?>()) {
      return (data != null ? _ilezi8hb.MemoryCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ipbantcb.MemoryMediaType?>()) {
      return (data != null ? _ipbantcb.MemoryMediaType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iosf6k9p.MemoryPermission?>()) {
      return (data != null ? _iosf6k9p.MemoryPermission.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icn0ilet.MemoryTranslation?>()) {
      return (data != null ? _icn0ilet.MemoryTranslation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikq28gyp.MemoryValidationException?>()) {
      return (data != null
              ? _ikq28gyp.MemoryValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_in3xdxo2.MemoryView?>()) {
      return (data != null ? _in3xdxo2.MemoryView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ii3cbd1w.NearbyMemoryItem?>()) {
      return (data != null ? _ii3cbd1w.NearbyMemoryItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iegvy1ty.PhotoUploadInfo?>()) {
      return (data != null ? _iegvy1ty.PhotoUploadInfo.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isaqapjx.Place?>()) {
      return (data != null ? _isaqapjx.Place.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3w85iyg.PlaceDetail?>()) {
      return (data != null ? _i3w85iyg.PlaceDetail.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ii5fgyds.PlaceSummary?>()) {
      return (data != null ? _ii5fgyds.PlaceSummary.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ij1xb10o.ThenNowPhoto?>()) {
      return (data != null ? _ij1xb10o.ThenNowPhoto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ih7zymmu.ThenNowView?>()) {
      return (data != null ? _ih7zymmu.ThenNowView.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ifks72uz.HistoryCitation>) {
      return (data as List)
              .map((e) => deserialize<_ifks72uz.HistoryCitation>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_in3xdxo2.MemoryView>) {
      return (data as List)
              .map((e) => deserialize<_in3xdxo2.MemoryView>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i0w9wpty.NearbyMemoryItem>) {
      return (data as List)
              .map((e) => deserialize<_i0w9wpty.NearbyMemoryItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ix413ef7.Place>) {
      return (data as List).map((e) => deserialize<_ix413ef7.Place>(e)).toList()
          as T;
    }
    if (t == List<_ie8tkjoo.PlaceSummary>) {
      return (data as List)
              .map((e) => deserialize<_ie8tkjoo.PlaceSummary>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ih6qz9bo.AppLanguage => 'AppLanguage',
      _iswydqqv.GuestJoinResult => 'GuestJoinResult',
      _iqfxp1s0.GuestProfile => 'GuestProfile',
      _iqi46qx2.HistoryAnswer => 'HistoryAnswer',
      _ifks72uz.HistoryCitation => 'HistoryCitation',
      _imoxzp83.Memory => 'Memory',
      _ilezi8hb.MemoryCategory => 'MemoryCategory',
      _ipbantcb.MemoryMediaType => 'MemoryMediaType',
      _iosf6k9p.MemoryPermission => 'MemoryPermission',
      _icn0ilet.MemoryTranslation => 'MemoryTranslation',
      _ikq28gyp.MemoryValidationException => 'MemoryValidationException',
      _in3xdxo2.MemoryView => 'MemoryView',
      _ii3cbd1w.NearbyMemoryItem => 'NearbyMemoryItem',
      _iegvy1ty.PhotoUploadInfo => 'PhotoUploadInfo',
      _isaqapjx.Place => 'Place',
      _i3w85iyg.PlaceDetail => 'PlaceDetail',
      _ii5fgyds.PlaceSummary => 'PlaceSummary',
      _ij1xb10o.ThenNowPhoto => 'ThenNowPhoto',
      _ih7zymmu.ThenNowView => 'ThenNowView',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('yaadein.', '');
    }

    switch (data) {
      case _ih6qz9bo.AppLanguage():
        return 'AppLanguage';
      case _iswydqqv.GuestJoinResult():
        return 'GuestJoinResult';
      case _iqfxp1s0.GuestProfile():
        return 'GuestProfile';
      case _iqi46qx2.HistoryAnswer():
        return 'HistoryAnswer';
      case _ifks72uz.HistoryCitation():
        return 'HistoryCitation';
      case _imoxzp83.Memory():
        return 'Memory';
      case _ilezi8hb.MemoryCategory():
        return 'MemoryCategory';
      case _ipbantcb.MemoryMediaType():
        return 'MemoryMediaType';
      case _iosf6k9p.MemoryPermission():
        return 'MemoryPermission';
      case _icn0ilet.MemoryTranslation():
        return 'MemoryTranslation';
      case _ikq28gyp.MemoryValidationException():
        return 'MemoryValidationException';
      case _in3xdxo2.MemoryView():
        return 'MemoryView';
      case _ii3cbd1w.NearbyMemoryItem():
        return 'NearbyMemoryItem';
      case _iegvy1ty.PhotoUploadInfo():
        return 'PhotoUploadInfo';
      case _isaqapjx.Place():
        return 'Place';
      case _i3w85iyg.PlaceDetail():
        return 'PlaceDetail';
      case _ii5fgyds.PlaceSummary():
        return 'PlaceSummary';
      case _ij1xb10o.ThenNowPhoto():
        return 'ThenNowPhoto';
      case _ih7zymmu.ThenNowView():
        return 'ThenNowView';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppLanguage') {
      return deserialize<_ih6qz9bo.AppLanguage>(data['data']);
    }
    if (dataClassName == 'GuestJoinResult') {
      return deserialize<_iswydqqv.GuestJoinResult>(data['data']);
    }
    if (dataClassName == 'GuestProfile') {
      return deserialize<_iqfxp1s0.GuestProfile>(data['data']);
    }
    if (dataClassName == 'HistoryAnswer') {
      return deserialize<_iqi46qx2.HistoryAnswer>(data['data']);
    }
    if (dataClassName == 'HistoryCitation') {
      return deserialize<_ifks72uz.HistoryCitation>(data['data']);
    }
    if (dataClassName == 'Memory') {
      return deserialize<_imoxzp83.Memory>(data['data']);
    }
    if (dataClassName == 'MemoryCategory') {
      return deserialize<_ilezi8hb.MemoryCategory>(data['data']);
    }
    if (dataClassName == 'MemoryMediaType') {
      return deserialize<_ipbantcb.MemoryMediaType>(data['data']);
    }
    if (dataClassName == 'MemoryPermission') {
      return deserialize<_iosf6k9p.MemoryPermission>(data['data']);
    }
    if (dataClassName == 'MemoryTranslation') {
      return deserialize<_icn0ilet.MemoryTranslation>(data['data']);
    }
    if (dataClassName == 'MemoryValidationException') {
      return deserialize<_ikq28gyp.MemoryValidationException>(data['data']);
    }
    if (dataClassName == 'MemoryView') {
      return deserialize<_in3xdxo2.MemoryView>(data['data']);
    }
    if (dataClassName == 'NearbyMemoryItem') {
      return deserialize<_ii3cbd1w.NearbyMemoryItem>(data['data']);
    }
    if (dataClassName == 'PhotoUploadInfo') {
      return deserialize<_iegvy1ty.PhotoUploadInfo>(data['data']);
    }
    if (dataClassName == 'Place') {
      return deserialize<_isaqapjx.Place>(data['data']);
    }
    if (dataClassName == 'PlaceDetail') {
      return deserialize<_i3w85iyg.PlaceDetail>(data['data']);
    }
    if (dataClassName == 'PlaceSummary') {
      return deserialize<_ii5fgyds.PlaceSummary>(data['data']);
    }
    if (dataClassName == 'ThenNowPhoto') {
      return deserialize<_ij1xb10o.ThenNowPhoto>(data['data']);
    }
    if (dataClassName == 'ThenNowView') {
      return deserialize<_ih7zymmu.ThenNowView>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('yaadein', this);
    _iacs.Protocol().registerHostProtocol('yaadein', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iqfxp1s0.GuestProfile:
        return _iqfxp1s0.GuestProfile.t;
      case _imoxzp83.Memory:
        return _imoxzp83.Memory.t;
      case _icn0ilet.MemoryTranslation:
        return _icn0ilet.MemoryTranslation.t;
      case _isaqapjx.Place:
        return _isaqapjx.Place.t;
      case _ij1xb10o.ThenNowPhoto:
        return _ij1xb10o.ThenNowPhoto.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'yaadein';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
