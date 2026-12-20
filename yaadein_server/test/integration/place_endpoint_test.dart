import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yaadein_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Place endpoint', (sessionBuilder, endpoints) {
    final session = sessionBuilder.build();
    late UuidValue authUserId;
    late TestSessionBuilder authedSession;

    setUp(() async {
      final authUser = await const AuthUsers().create(session);
      authUserId = authUser.id;
      await GuestProfile.db.insertRow(
        session,
        GuestProfile(
          authUserId: authUserId,
          nickname: 'Explorer',
          preferredLanguage: AppLanguage.en,
          favouriteTags: const ['historical'],
        ),
      );
      authedSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authUserId.uuid,
          {},
        ),
      );
    });

    test('when searching places then matches across languages and caps at 5',
        () async {
      for (var i = 0; i < 7; i++) {
        await Place.db.insertRow(
          session,
          Place(
            slug: 'search-spot-$i-${authUserId.uuid}',
            nameEn: 'Bazaar Spot $i',
            nameHi: 'बाज़ार $i',
            nameTe: 'బజార్ $i',
            shortDescEn: 'Desc',
            shortDescHi: 'विवरण',
            shortDescTe: 'వివరణ',
            areaLabel: 'Hyderabad',
            latitude: 17.36 + i * 0.001,
            longitude: 78.47,
            tags: const ['culture'],
            isDemoImage: false,
            isSeeded: false,
          ),
        );
      }

      final tooShort = await endpoints.place.searchPlaces(authedSession, 'B');
      expect(tooShort, isEmpty);

      final enMatches = await endpoints.place.searchPlaces(
        authedSession,
        'Bazaar Spot',
      );
      expect(enMatches, hasLength(5));

      final hiMatches = await endpoints.place.searchPlaces(
        authedSession,
        'बाज़ार',
      );
      expect(hiMatches, isNotEmpty);
    });

    test('when createPlace has invalid name, tag, or coords then rejected',
        () async {
      await expectLater(
        endpoints.place.createPlace(
          authedSession,
          'AB',
          'historical',
          17.36,
          78.47,
        ),
        throwsA(isA<MemoryValidationException>()),
      );

      await expectLater(
        endpoints.place.createPlace(
          authedSession,
          'Valid Spot',
          'invalid_tag',
          17.36,
          78.47,
        ),
        throwsA(isA<MemoryValidationException>()),
      );

      await expectLater(
        endpoints.place.createPlace(
          authedSession,
          'Valid Spot',
          'food',
          95.0,
          78.47,
        ),
        throwsA(isA<MemoryValidationException>()),
      );
    });

    test('when creating duplicate place name within 30m then rejected',
        () async {
      final first = await endpoints.place.createPlace(
        authedSession,
        'Banjara Chai Stand',
        'food',
        17.415000,
        78.435000,
      );
      expect(first.id, isNotNull);
      expect(first.tags, ['food']);

      // ~11 m away with same name (case-insensitive) -> rejected.
      await expectLater(
        endpoints.place.createPlace(
          authedSession,
          'banjara chai stand',
          'food',
          17.415100,
          78.435000,
        ),
        throwsA(isA<MemoryValidationException>()),
      );

      // ~500 m away with same name -> allowed.
      final far = await endpoints.place.createPlace(
        authedSession,
        'Banjara Chai Stand',
        'food',
        17.420000,
        78.435000,
      );
      expect(far.id, isNotNull);
    });
  });
}
