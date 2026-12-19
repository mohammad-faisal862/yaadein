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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:yaadein_server/src/generated/protocol.dart' as _iyfwwji5;
import 'memory_view.dart' as _in3xdxo2;
import 'place.dart' as _isaqapjx;

abstract class PlaceDetail
    implements _is.SerializableModel, _is.ProtocolSerialization {
  PlaceDetail._({
    required this.place,
    required this.memories,
    required this.memoryCount,
  });

  factory PlaceDetail({
    required _isaqapjx.Place place,
    required List<_in3xdxo2.MemoryView> memories,
    required int memoryCount,
  }) = _PlaceDetailImpl;

  factory PlaceDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaceDetail(
      place: _iyfwwji5.Protocol().deserialize<_isaqapjx.Place>(
        jsonSerialization['place'],
      ),
      memories: _iyfwwji5.Protocol().deserialize<List<_in3xdxo2.MemoryView>>(
        jsonSerialization['memories'],
      ),
      memoryCount: jsonSerialization['memoryCount'] as int,
    );
  }

  _isaqapjx.Place place;

  List<_in3xdxo2.MemoryView> memories;

  int memoryCount;

  /// Returns a shallow copy of this [PlaceDetail]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PlaceDetail copyWith({
    _isaqapjx.Place? place,
    List<_in3xdxo2.MemoryView>? memories,
    int? memoryCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaceDetail',
      'place': place.toJson(),
      'memories': memories.toJson(valueToJson: (v) => v.toJson()),
      'memoryCount': memoryCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaceDetail',
      'place': place.toJsonForProtocol(),
      'memories': memories.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'memoryCount': memoryCount,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _PlaceDetailImpl extends PlaceDetail {
  _PlaceDetailImpl({
    required _isaqapjx.Place place,
    required List<_in3xdxo2.MemoryView> memories,
    required int memoryCount,
  }) : super._(
         place: place,
         memories: memories,
         memoryCount: memoryCount,
       );

  /// Returns a shallow copy of this [PlaceDetail]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PlaceDetail copyWith({
    _isaqapjx.Place? place,
    List<_in3xdxo2.MemoryView>? memories,
    int? memoryCount,
  }) {
    return PlaceDetail(
      place: place ?? this.place.copyWith(),
      memories: memories ?? this.memories.map((e0) => e0.copyWith()).toList(),
      memoryCount: memoryCount ?? this.memoryCount,
    );
  }
}
