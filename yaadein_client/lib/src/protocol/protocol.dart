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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yaadein_client/src/protocol/nearby_memory_item.dart'
    as _iv605mpk;
import 'package:yaadein_client/src/protocol/place.dart' as _i4eyauzk;
import 'package:yaadein_client/src/protocol/place_summary.dart' as _izsyrj19;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ih6qz9bo.AppLanguage>,
          _isc.getType<_iswydqqv.GuestJoinResult>,
          _isc.getType<_iqfxp1s0.GuestProfile>,
          _isc.getType<_iqi46qx2.HistoryAnswer>,
          _isc.getType<_ifks72uz.HistoryCitation>,
          _isc.getType<_imoxzp83.Memory>,
          _isc.getType<_ilezi8hb.MemoryCategory>,
          _isc.getType<_ipbantcb.MemoryMediaType>,
          _isc.getType<_iosf6k9p.MemoryPermission>,
          _isc.getType<_icn0ilet.MemoryTranslation>,
          _isc.getType<_ikq28gyp.MemoryValidationException>,
          _isc.getType<_in3xdxo2.MemoryView>,
          _isc.getType<_ii3cbd1w.NearbyMemoryItem>,
          _isc.getType<_iegvy1ty.PhotoUploadInfo>,
          _isc.getType<_isaqapjx.Place>,
          _isc.getType<_i3w85iyg.PlaceDetail>,
          _isc.getType<_ii5fgyds.PlaceSummary>,
          _isc.getType<_ij1xb10o.ThenNowPhoto>,
          _isc.getType<_ih7zymmu.ThenNowView>,
          _isc.getType<_ih6qz9bo.AppLanguage?>,
          _isc.getType<_iswydqqv.GuestJoinResult?>,
          _isc.getType<_iqfxp1s0.GuestProfile?>,
          _isc.getType<_iqi46qx2.HistoryAnswer?>,
          _isc.getType<_ifks72uz.HistoryCitation?>,
          _isc.getType<_imoxzp83.Memory?>,
          _isc.getType<_ilezi8hb.MemoryCategory?>,
          _isc.getType<_ipbantcb.MemoryMediaType?>,
          _isc.getType<_iosf6k9p.MemoryPermission?>,
          _isc.getType<_icn0ilet.MemoryTranslation?>,
          _isc.getType<_ikq28gyp.MemoryValidationException?>,
          _isc.getType<_in3xdxo2.MemoryView?>,
          _isc.getType<_ii3cbd1w.NearbyMemoryItem?>,
          _isc.getType<_iegvy1ty.PhotoUploadInfo?>,
          _isc.getType<_isaqapjx.Place?>,
          _isc.getType<_i3w85iyg.PlaceDetail?>,
          _isc.getType<_ii5fgyds.PlaceSummary?>,
          _isc.getType<_ij1xb10o.ThenNowPhoto?>,
          _isc.getType<_ih7zymmu.ThenNowView?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ifks72uz.HistoryCitation>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_in3xdxo2.MemoryView>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_iv605mpk.NearbyMemoryItem>>,
          _isc.getType<List<_i4eyauzk.Place>>,
          _isc.getType<List<_izsyrj19.PlaceSummary>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_ih6qz9bo.AppLanguage?>()) {
      return (data != null ? _ih6qz9bo.AppLanguage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iswydqqv.GuestJoinResult?>()) {
      return (data != null ? _iswydqqv.GuestJoinResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqfxp1s0.GuestProfile?>()) {
      return (data != null ? _iqfxp1s0.GuestProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqi46qx2.HistoryAnswer?>()) {
      return (data != null ? _iqi46qx2.HistoryAnswer.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifks72uz.HistoryCitation?>()) {
      return (data != null ? _ifks72uz.HistoryCitation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imoxzp83.Memory?>()) {
      return (data != null ? _imoxzp83.Memory.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilezi8hb.MemoryCategory?>()) {
      return (data != null ? _ilezi8hb.MemoryCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipbantcb.MemoryMediaType?>()) {
      return (data != null ? _ipbantcb.MemoryMediaType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iosf6k9p.MemoryPermission?>()) {
      return (data != null ? _iosf6k9p.MemoryPermission.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icn0ilet.MemoryTranslation?>()) {
      return (data != null ? _icn0ilet.MemoryTranslation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikq28gyp.MemoryValidationException?>()) {
      return (data != null
              ? _ikq28gyp.MemoryValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_in3xdxo2.MemoryView?>()) {
      return (data != null ? _in3xdxo2.MemoryView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii3cbd1w.NearbyMemoryItem?>()) {
      return (data != null ? _ii3cbd1w.NearbyMemoryItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iegvy1ty.PhotoUploadInfo?>()) {
      return (data != null ? _iegvy1ty.PhotoUploadInfo.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isaqapjx.Place?>()) {
      return (data != null ? _isaqapjx.Place.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3w85iyg.PlaceDetail?>()) {
      return (data != null ? _i3w85iyg.PlaceDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii5fgyds.PlaceSummary?>()) {
      return (data != null ? _ii5fgyds.PlaceSummary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ij1xb10o.ThenNowPhoto?>()) {
      return (data != null ? _ij1xb10o.ThenNowPhoto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih7zymmu.ThenNowView?>()) {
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
    if (t == _isc.getType<List<String>?>()) {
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
    if (t == List<_iv605mpk.NearbyMemoryItem>) {
      return (data as List)
              .map((e) => deserialize<_iv605mpk.NearbyMemoryItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i4eyauzk.Place>) {
      return (data as List).map((e) => deserialize<_i4eyauzk.Place>(e)).toList()
          as T;
    }
    if (t == List<_izsyrj19.PlaceSummary>) {
      return (data as List)
              .map((e) => deserialize<_izsyrj19.PlaceSummary>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('yaadein', this);
    _iacc.Protocol().registerHostProtocol('yaadein', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
