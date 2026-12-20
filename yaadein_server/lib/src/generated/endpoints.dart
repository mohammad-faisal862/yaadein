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
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:yaadein_server/src/generated/app_language.dart' as _imynz4h2;
import 'package:yaadein_server/src/generated/memory_category.dart' as _i6zz1wl7;
import 'package:yaadein_server/src/generated/memory_media_type.dart'
    as _ik50x9ck;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/guest_auth_endpoint.dart' as _imm33v8w;
import '../endpoints/history_endpoint.dart' as _inbipg11;
import '../endpoints/memory_endpoint.dart' as _i0ojblse;
import '../endpoints/place_endpoint.dart' as _ilyqdzjc;
import '../endpoints/profile_endpoint.dart' as _i2cx2pww;
import '../endpoints/then_now_endpoint.dart' as _icvsj2ze;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'guestAuth': _imm33v8w.GuestAuthEndpoint()
        ..initialize(
          server,
          'guestAuth',
          null,
        ),
      'history': _inbipg11.HistoryEndpoint()
        ..initialize(
          server,
          'history',
          null,
        ),
      'memory': _i0ojblse.MemoryEndpoint()
        ..initialize(
          server,
          'memory',
          null,
        ),
      'place': _ilyqdzjc.PlaceEndpoint()
        ..initialize(
          server,
          'place',
          null,
        ),
      'profile': _i2cx2pww.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'thenNow': _icvsj2ze.ThenNowEndpoint()
        ..initialize(
          server,
          'thenNow',
          null,
        ),
    };
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['guestAuth'] = _is.EndpointConnector(
      name: 'guestAuth',
      endpoint: endpoints['guestAuth']!,
      methodConnectors: {
        'joinAsGuest': _is.MethodConnector(
          name: 'joinAsGuest',
          params: {
            'nickname': _is.ParameterDescription(
              name: 'nickname',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<_imynz4h2.AppLanguage>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guestAuth'] as _imm33v8w.GuestAuthEndpoint)
                  .joinAsGuest(
                    session,
                    params['nickname'],
                    params['language'],
                  ),
        ),
      },
    );
    connectors['history'] = _is.EndpointConnector(
      name: 'history',
      endpoint: endpoints['history']!,
      methodConnectors: {
        'askHistory': _is.MethodConnector(
          name: 'askHistory',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'question': _is.ParameterDescription(
              name: 'question',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<_imynz4h2.AppLanguage>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['history'] as _inbipg11.HistoryEndpoint)
                  .askHistory(
                    session,
                    params['placeId'],
                    params['question'],
                    params['language'],
                  ),
        ),
      },
    );
    connectors['memory'] = _is.EndpointConnector(
      name: 'memory',
      endpoint: endpoints['memory']!,
      methodConnectors: {
        'createMediaUploadDescription': _is.MethodConnector(
          name: 'createMediaUploadDescription',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'mediaType': _is.ParameterDescription(
              name: 'mediaType',
              type: _is.getType<_ik50x9ck.MemoryMediaType>(),
              nullable: false,
            ),
            'fileExtension': _is.ParameterDescription(
              name: 'fileExtension',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'byteSize': _is.ParameterDescription(
              name: 'byteSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'durationSeconds': _is.ParameterDescription(
              name: 'durationSeconds',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['memory'] as _i0ojblse.MemoryEndpoint)
                  .createMediaUploadDescription(
                    session,
                    params['placeId'],
                    params['mediaType'],
                    params['fileExtension'],
                    params['byteSize'],
                    durationSeconds: params['durationSeconds'],
                  ),
        ),
        'verifyMediaUpload': _is.MethodConnector(
          name: 'verifyMediaUpload',
          params: {
            'mediaType': _is.ParameterDescription(
              name: 'mediaType',
              type: _is.getType<_ik50x9ck.MemoryMediaType>(),
              nullable: false,
            ),
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['memory'] as _i0ojblse.MemoryEndpoint)
                  .verifyMediaUpload(
                    session,
                    params['mediaType'],
                    params['path'],
                  ),
        ),
        'createPhotoUploadDescription': _is.MethodConnector(
          name: 'createPhotoUploadDescription',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fileExtension': _is.ParameterDescription(
              name: 'fileExtension',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'byteSize': _is.ParameterDescription(
              name: 'byteSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['memory'] as _i0ojblse.MemoryEndpoint)
                  .createPhotoUploadDescription(
                    session,
                    params['placeId'],
                    params['fileExtension'],
                    params['byteSize'],
                  ),
        ),
        'verifyPhotoUpload': _is.MethodConnector(
          name: 'verifyPhotoUpload',
          params: {
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['memory'] as _i0ojblse.MemoryEndpoint)
                  .verifyPhotoUpload(
                    session,
                    params['path'],
                  ),
        ),
        'pinMemory': _is.MethodConnector(
          name: 'pinMemory',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_i6zz1wl7.MemoryCategory>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<_imynz4h2.AppLanguage>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'body': _is.ParameterDescription(
              name: 'body',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'source': _is.ParameterDescription(
              name: 'source',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'permissionConfirmed': _is.ParameterDescription(
              name: 'permissionConfirmed',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'photoPath': _is.ParameterDescription(
              name: 'photoPath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'mediaType': _is.ParameterDescription(
              name: 'mediaType',
              type: _is.getType<_ik50x9ck.MemoryMediaType>(),
              nullable: false,
            ),
            'mediaPath': _is.ParameterDescription(
              name: 'mediaPath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'mediaDurationSeconds': _is.ParameterDescription(
              name: 'mediaDurationSeconds',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'hashtags': _is.ParameterDescription(
              name: 'hashtags',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['memory'] as _i0ojblse.MemoryEndpoint).pinMemory(
                    session,
                    params['placeId'],
                    params['category'],
                    params['language'],
                    params['title'],
                    params['body'],
                    params['source'],
                    params['permissionConfirmed'],
                    photoPath: params['photoPath'],
                    mediaType: params['mediaType'],
                    mediaPath: params['mediaPath'],
                    mediaDurationSeconds: params['mediaDurationSeconds'],
                    hashtags: params['hashtags'],
                  ),
        ),
        'getNearbyMemories': _is.MethodConnector(
          name: 'getNearbyMemories',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'radiusMeters': _is.ParameterDescription(
              name: 'radiusMeters',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'hashtags': _is.ParameterDescription(
              name: 'hashtags',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['memory'] as _i0ojblse.MemoryEndpoint)
                  .getNearbyMemories(
                    session,
                    params['latitude'],
                    params['longitude'],
                    params['radiusMeters'],
                    hashtags: params['hashtags'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
      },
    );
    connectors['place'] = _is.EndpointConnector(
      name: 'place',
      endpoint: endpoints['place']!,
      methodConnectors: {
        'searchPlaces': _is.MethodConnector(
          name: 'searchPlaces',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['place'] as _ilyqdzjc.PlaceEndpoint).searchPlaces(
                    session,
                    params['query'],
                  ),
        ),
        'createPlace': _is.MethodConnector(
          name: 'createPlace',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'primaryTag': _is.ParameterDescription(
              name: 'primaryTag',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'areaLabel': _is.ParameterDescription(
              name: 'areaLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['place'] as _ilyqdzjc.PlaceEndpoint).createPlace(
                    session,
                    params['name'],
                    params['primaryTag'],
                    params['latitude'],
                    params['longitude'],
                    areaLabel: params['areaLabel'],
                  ),
        ),
        'listPlaces': _is.MethodConnector(
          name: 'listPlaces',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'tagFilter': _is.ParameterDescription(
              name: 'tagFilter',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['place'] as _ilyqdzjc.PlaceEndpoint).listPlaces(
                    session,
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    tagFilter: params['tagFilter'],
                  ),
        ),
        'getPlaceDetail': _is.MethodConnector(
          name: 'getPlaceDetail',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<_imynz4h2.AppLanguage>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _ilyqdzjc.PlaceEndpoint)
                  .getPlaceDetail(
                    session,
                    params['placeId'],
                    params['language'],
                  ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getMyProfile(session),
        ),
        'updateLanguage': _is.MethodConnector(
          name: 'updateLanguage',
          params: {
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<_imynz4h2.AppLanguage>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateLanguage(
                    session,
                    params['language'],
                  ),
        ),
        'updateFavouriteTags': _is.MethodConnector(
          name: 'updateFavouriteTags',
          params: {
            'favouriteTags': _is.ParameterDescription(
              name: 'favouriteTags',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateFavouriteTags(
                    session,
                    params['favouriteTags'],
                  ),
        ),
      },
    );
    connectors['thenNow'] = _is.EndpointConnector(
      name: 'thenNow',
      endpoint: endpoints['thenNow']!,
      methodConnectors: {
        'getThenNow': _is.MethodConnector(
          name: 'getThenNow',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['thenNow'] as _icvsj2ze.ThenNowEndpoint)
                  .getThenNow(
                    session,
                    params['placeId'],
                  ),
        ),
        'createNowUploadDescription': _is.MethodConnector(
          name: 'createNowUploadDescription',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fileExtension': _is.ParameterDescription(
              name: 'fileExtension',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'byteSize': _is.ParameterDescription(
              name: 'byteSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['thenNow'] as _icvsj2ze.ThenNowEndpoint)
                  .createNowUploadDescription(
                    session,
                    params['placeId'],
                    params['fileExtension'],
                    params['byteSize'],
                  ),
        ),
        'verifyNowUpload': _is.MethodConnector(
          name: 'verifyNowUpload',
          params: {
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['thenNow'] as _icvsj2ze.ThenNowEndpoint)
                  .verifyNowUpload(
                    session,
                    params['path'],
                  ),
        ),
        'saveNowPhoto': _is.MethodConnector(
          name: 'saveNowPhoto',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'nowPhotoPath': _is.ParameterDescription(
              name: 'nowPhotoPath',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'permissionConfirmed': _is.ParameterDescription(
              name: 'permissionConfirmed',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['thenNow'] as _icvsj2ze.ThenNowEndpoint)
                  .saveNowPhoto(
                    session,
                    params['placeId'],
                    params['nowPhotoPath'],
                    params['permissionConfirmed'],
                  ),
        ),
      },
    );
  }
}
