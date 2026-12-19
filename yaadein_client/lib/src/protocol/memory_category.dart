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

enum MemoryCategory implements _isc.SerializableModel {
  heritage,
  architecture,
  streetFood,
  nature,
  tradition,
  artsCraft,
  localSpot;

  static MemoryCategory fromJson(String name) {
    switch (name) {
      case 'heritage':
        return MemoryCategory.heritage;
      case 'architecture':
        return MemoryCategory.architecture;
      case 'streetFood':
        return MemoryCategory.streetFood;
      case 'nature':
        return MemoryCategory.nature;
      case 'tradition':
        return MemoryCategory.tradition;
      case 'artsCraft':
        return MemoryCategory.artsCraft;
      case 'localSpot':
        return MemoryCategory.localSpot;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "MemoryCategory"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
