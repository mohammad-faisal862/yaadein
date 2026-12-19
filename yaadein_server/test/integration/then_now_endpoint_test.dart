import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yaadein_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given ThenNow endpoint', (sessionBuilder, endpoints) {
    final session = sessionBuilder.build();
    late UuidValue authUserId;
    late int placeId;
    late TestSessionBuilder authedSession;

    setUp(() async {
      final authUser = await const AuthUsers().create(session);
      authUserId = authUser.id;
      await GuestProfile.db.insertRow(
        session,
        GuestProfile(
          authUserId: authUserId,
          nickname: 'Aarav',
          preferredLanguage: AppLanguage.en,
          favouriteTags: const ['historical'],
        ),
      );

      final place = await Place.db.insertRow(
        session,
        Place(
          slug: 'tn-charminar-${authUserId.uuid}',
          nameEn: 'Charminar',
          nameHi: 'चारमीनार',
          nameTe: 'చార్మినార్',
          shortDescEn: 'Historic monument.',
          shortDescHi: 'ऐतिहासिक स्मारक।',
          shortDescTe: 'చారిత్రక కట్టడం.',
          areaLabel: 'Old City',
          latitude: 17.3616,
          longitude: 78.4747,
          tags: const ['historical'],
          isDemoImage: false,
          isSeeded: false,
        ),
      );
      placeId = place.id!;

      await ThenNowPhoto.db.insertRow(
        session,
        ThenNowPhoto(
          placeId: placeId,
          thenImage: 'assets/then/charminar_then.jpg',
          thenYearLabel: 'c. 1903',
          thenAuthor: 'PaperJewels',
          thenLicence: 'CC BY 4.0',
          thenSourceUrl:
              'https://commons.wikimedia.org/wiki/File:Charminar-hyderabad.jpg',
          permissionConfirmed: true,
        ),
      );

      authedSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authUserId.uuid,
          {},
        ),
      );
    });

    test('when unauthenticated then getThenNow and saveNowPhoto are rejected',
        () async {
      final unauthed = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.unauthenticated(),
      );

      await expectLater(
        endpoints.thenNow.getThenNow(unauthed, placeId),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );

      await expectLater(
        endpoints.thenNow.saveNowPhoto(
          unauthed,
          placeId,
          'then_now/${authUserId.uuid}/test.jpg',
          true,
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('when permissionConfirmed is false then saveNowPhoto is rejected',
        () async {
      await expectLater(
        endpoints.thenNow.saveNowPhoto(
          authedSession,
          placeId,
          'then_now/${authUserId.uuid}/test.jpg',
          false,
        ),
        throwsA(isA<MemoryValidationException>()),
      );
    });

    test('when valid uploaded photo is saved then accepted with session author',
        () async {
      final path = 'then_now/${authUserId.uuid}/now_sample.jpg';
      await session.storage.storeFile(
        storageId: 'public',
        path: path,
        byteData: ByteData.sublistView(Uint8List.fromList([1, 2, 3, 4])),
      );

      final saved = await endpoints.thenNow.saveNowPhoto(
        authedSession,
        placeId,
        path,
        true,
      );

      expect(saved.photo.placeId, placeId);
      expect(saved.photo.nowPhotoPath, path);
      expect(saved.photo.nowAuthorNickname, 'Aarav');
      expect(saved.photo.permissionConfirmed, isTrue);

      final fetched = await endpoints.thenNow.getThenNow(
        authedSession,
        placeId,
      );
      expect(fetched?.photo.nowPhotoPath, path);
    });
  });
}
