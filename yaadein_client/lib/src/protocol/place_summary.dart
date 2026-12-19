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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yaadein_client/src/protocol/protocol.dart' as _ii28pb1d;
import 'place.dart' as _isaqapjx;

abstract class PlaceSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlaceSummary._({
    required this.place,
    required this.distanceMeters,
    required this.memoryCount,
    required this.matchedTags,
  });

  factory PlaceSummary({
    required _isaqapjx.Place place,
    required double distanceMeters,
    required int memoryCount,
    required List<String> matchedTags,
  }) = _PlaceSummaryImpl;

  factory PlaceSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaceSummary(
      place: _ii28pb1d.Protocol().deserialize<_isaqapjx.Place>(
        jsonSerialization['place'],
      ),
      distanceMeters: (jsonSerialization['distanceMeters'] as num).toDouble(),
      memoryCount: jsonSerialization['memoryCount'] as int,
      matchedTags: _ii28pb1d.Protocol().deserialize<List<String>>(
        jsonSerialization['matchedTags'],
      ),
    );
  }

  _isaqapjx.Place place;

  double distanceMeters;

  int memoryCount;

  List<String> matchedTags;

  /// Returns a shallow copy of this [PlaceSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlaceSummary copyWith({
    _isaqapjx.Place? place,
    double? distanceMeters,
    int? memoryCount,
    List<String>? matchedTags,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaceSummary',
      'place': place.toJson(),
      'distanceMeters': distanceMeters,
      'memoryCount': memoryCount,
      'matchedTags': matchedTags.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaceSummary',
      'place': place.toJsonForProtocol(),
      'distanceMeters': distanceMeters,
      'memoryCount': memoryCount,
      'matchedTags': matchedTags.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlaceSummaryImpl extends PlaceSummary {
  _PlaceSummaryImpl({
    required _isaqapjx.Place place,
    required double distanceMeters,
    required int memoryCount,
    required List<String> matchedTags,
  }) : super._(
         place: place,
         distanceMeters: distanceMeters,
         memoryCount: memoryCount,
         matchedTags: matchedTags,
       );

  /// Returns a shallow copy of this [PlaceSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlaceSummary copyWith({
    _isaqapjx.Place? place,
    double? distanceMeters,
    int? memoryCount,
    List<String>? matchedTags,
  }) {
    return PlaceSummary(
      place: place ?? this.place.copyWith(),
      distanceMeters: distanceMeters ?? this.distanceMeters,
      memoryCount: memoryCount ?? this.memoryCount,
      matchedTags: matchedTags ?? this.matchedTags.map((e0) => e0).toList(),
    );
  }
}
