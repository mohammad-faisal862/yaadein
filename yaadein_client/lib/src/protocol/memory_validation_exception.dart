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

abstract class MemoryValidationException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  MemoryValidationException._({required this.message});

  factory MemoryValidationException({required String message}) =
      _MemoryValidationExceptionImpl;

  factory MemoryValidationException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return MemoryValidationException(
      message: jsonSerialization['message'] as String,
    );
  }

  String message;

  /// Returns a shallow copy of this [MemoryValidationException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MemoryValidationException copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemoryValidationException',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemoryValidationException',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'MemoryValidationException(message: $message)';
  }
}

class _MemoryValidationExceptionImpl extends MemoryValidationException {
  _MemoryValidationExceptionImpl({required String message})
    : super._(message: message);

  /// Returns a shallow copy of this [MemoryValidationException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MemoryValidationException copyWith({String? message}) {
    return MemoryValidationException(message: message ?? this.message);
  }
}
