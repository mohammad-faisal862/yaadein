import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yaadein_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Memory endpoint', (sessionBuilder, endpoints) {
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
          nickname: 'Ananya',
          preferredLanguage: AppLanguage.en,
          favouriteTags: const ['historical'],
        ),
      );

      final place = await Place.db.insertRow(
        session,
        Place(
          slug: 'test-charminar-${authUserId.uuid}',
          nameEn: 'Charminar',
          nameHi: 'चारमीनार',
          nameTe: 'చార్మినార్',
          shortDescEn: 'Historic monument in Hyderabad.',
          shortDescHi: 'हैदराबाद का ऐतिहासिक स्मारक।',
          shortDescTe: 'హైదరాబాద్‌లోని చారిత్రక కట్టడం.',
          areaLabel: 'Old City',
          latitude: 17.3616,
          longitude: 78.4747,
          tags: const ['historical'],
          isDemoImage: true,
          isSeeded: false,
        ),
      );
      placeId = place.id!;

      authedSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authUserId.uuid,
          {},
        ),
      );
    });

    test('when unauthenticated then pinMemory is rejected', () async {
      final unauthed = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.unauthenticated(),
      );

      await expectLater(
        endpoints.memory.pinMemory(
          unauthed,
          placeId,
          MemoryCategory.heritage,
          AppLanguage.en,
          'Valid Title',
          'A valid sourced story about this landmark.',
          'City plaque',
          true,
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('when source is empty or whitespace then rejected', () async {
      await expectLater(
        endpoints.memory.pinMemory(
          authedSession,
          placeId,
          MemoryCategory.heritage,
          AppLanguage.en,
          'Granite archway note',
          'Built in 1591 at the centre of the old walled city.',
          '   ',
          true,
        ),
        throwsA(isA<MemoryValidationException>()),
      );
    });

    test('when permissionConfirmed is false then rejected', () async {
      await expectLater(
        endpoints.memory.pinMemory(
          authedSession,
          placeId,
          MemoryCategory.heritage,
          AppLanguage.en,
          'Granite archway note',
          'Built in 1591 at the centre of the old walled city.',
          'Heritage walk guide',
          false,
        ),
        throwsA(isA<MemoryValidationException>()),
      );
    });

    test('when valid memory is submitted then accepted with session author',
        () async {
      final created = await endpoints.memory.pinMemory(
        authedSession,
        placeId,
        MemoryCategory.heritage,
        AppLanguage.en,
        'Morning call at the arches',
        'Locals gather near the eastern steps before the bazaar opens.',
        'Personal witness & plaque',
        true,
      );

      expect(created.memory.placeId, placeId);
      expect(created.memory.authorLabel, 'Ananya');
      expect(created.memory.sourceName, 'Personal witness & plaque');
      expect(created.memory.originalLanguage, AppLanguage.en);
      expect(created.primaryTag, 'historical');
      expect(created.displayTitle, 'Morning call at the arches');
    });
  });
}
