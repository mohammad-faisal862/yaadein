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
import 'memory_view.dart' as _in3xdxo2;
import 'place.dart' as _isaqapjx;

abstract class NearbyMemoryItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NearbyMemoryItem._({
    required this.memoryView,
    required this.place,
    required this.distanceMeters,
  });

  factory NearbyMemoryItem({
    required _in3xdxo2.MemoryView memoryView,
    required _isaqapjx.Place place,
    required double distanceMeters,
  }) = _NearbyMemoryItemImpl;

  factory NearbyMemoryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return NearbyMemoryItem(
      memoryView: _ii28pb1d.Protocol().deserialize<_in3xdxo2.MemoryView>(
        jsonSerialization['memoryView'],
      ),
      place: _ii28pb1d.Protocol().deserialize<_isaqapjx.Place>(
        jsonSerialization['place'],
      ),
      distanceMeters: (jsonSerialization['distanceMeters'] as num).toDouble(),
    );
  }

  _in3xdxo2.MemoryView memoryView;

  _isaqapjx.Place place;

  double distanceMeters;

  /// Returns a shallow copy of this [NearbyMemoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NearbyMemoryItem copyWith({
    _in3xdxo2.MemoryView? memoryView,
    _isaqapjx.Place? place,
    double? distanceMeters,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NearbyMemoryItem',
      'memoryView': memoryView.toJson(),
      'place': place.toJson(),
      'distanceMeters': distanceMeters,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NearbyMemoryItem',
      'memoryView': memoryView.toJsonForProtocol(),
      'place': place.toJsonForProtocol(),
      'distanceMeters': distanceMeters,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _NearbyMemoryItemImpl extends NearbyMemoryItem {
  _NearbyMemoryItemImpl({
    required _in3xdxo2.MemoryView memoryView,
    required _isaqapjx.Place place,
    required double distanceMeters,
  }) : super._(
         memoryView: memoryView,
         place: place,
         distanceMeters: distanceMeters,
       );

  /// Returns a shallow copy of this [NearbyMemoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NearbyMemoryItem copyWith({
    _in3xdxo2.MemoryView? memoryView,
    _isaqapjx.Place? place,
    double? distanceMeters,
  }) {
    return NearbyMemoryItem(
      memoryView: memoryView ?? this.memoryView.copyWith(),
      place: place ?? this.place.copyWith(),
      distanceMeters: distanceMeters ?? this.distanceMeters,
    );
  }
}
