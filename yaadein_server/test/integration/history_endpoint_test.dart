import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yaadein_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given History endpoint', (sessionBuilder, endpoints) {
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
          nickname: 'Historian',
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

    Future<Place> insertPlace(String slug) async {
      return Place.db.insertRow(
        session,
        Place(
          slug: slug,
          nameEn: 'Test Place',
          nameHi: 'परीक्षण स्थान',
          nameTe: 'పరీక్ష స్థలం',
          shortDescEn: 'Test description.',
          shortDescHi: 'परीक्षण विवरण।',
          shortDescTe: 'పరీక్ష వివరణ.',
          areaLabel: 'Hyderabad',
          latitude: 17.36,
          longitude: 78.47,
          tags: const ['historical'],
          isDemoImage: true,
          isSeeded: false,
        ),
      );
    }

    test('when place has no memories then grounded is false', () async {
      final emptyPlace = await insertPlace('empty-${authUserId.uuid}');
      final answer = await endpoints.history.askHistory(
        authedSession,
        emptyPlace.id!,
        "What's the history here?",
        AppLanguage.en,
      );

      expect(answer.grounded, isFalse);
      expect(answer.citations, isEmpty);
      expect(answer.answer, contains('Nothing sourced'));
    });

    test('when memory has empty source then it is ignored', () async {
      final place = await insertPlace('nosrc-${authUserId.uuid}');
      await Memory.db.insertRow(
        session,
        Memory(
          placeId: place.id!,
          authorLabel: 'Anon',
          category: MemoryCategory.heritage,
          originalLanguage: AppLanguage.en,
          title: 'Unsourced rumor',
          body: 'Someone said there was a tunnel under this arch.',
          sourceName: '   ',
          permission: MemoryPermission.publicShare,
          tags: const ['historical'],
          isSeeded: false,
        ),
      );

      final answer = await endpoints.history.askHistory(
        authedSession,
        place.id!,
        "What's the history here?",
        AppLanguage.en,
      );

      expect(answer.grounded, isFalse);
      expect(answer.citations, isEmpty);
    });

    test('when sourced memories exist then citations reference only them',
        () async {
      final place = await insertPlace('sourced-${authUserId.uuid}');
      final mem = await Memory.db.insertRow(
        session,
        Memory(
          placeId: place.id!,
          authorLabel: 'Archivist',
          category: MemoryCategory.heritage,
          originalLanguage: AppLanguage.en,
          title: 'Built in 1591',
          body: 'Constructed by Muhammad Quli Qutb Shah in 1591.',
          sourceName: 'Wikipedia',
          sourceUrl: 'https://en.wikipedia.org/wiki/Charminar',
          permission: MemoryPermission.publicShare,
          tags: const ['historical'],
          isSeeded: false,
        ),
      );

      final answer = await endpoints.history.askHistory(
        authedSession,
        place.id!,
        "What's the history here?",
        AppLanguage.en,
      );

      expect(answer.grounded, isTrue);
      expect(answer.citations, hasLength(1));
      expect(answer.citations.first.memoryId, mem.id);
      expect(answer.citations.first.sourceName, 'Wikipedia');
      expect(answer.citations.first.authorNickname, 'Archivist');
      expect(answer.answer, contains('[1]'));
    });

    test('when HI or TE has no translation then falls back to original label',
        () async {
      final place = await insertPlace('fallback-${authUserId.uuid}');
      await Memory.db.insertRow(
        session,
        Memory(
          placeId: place.id!,
          authorLabel: 'Historian',
          category: MemoryCategory.heritage,
          originalLanguage: AppLanguage.en,
          title: 'Granite Arch',
          body: 'Built from granite and lime mortar.',
          sourceName: 'Britannica',
          permission: MemoryPermission.publicShare,
          tags: const ['historical'],
          isSeeded: false,
        ),
      );

      final hiAnswer = await endpoints.history.askHistory(
        authedSession,
        place.id!,
        "What's the history here?",
        AppLanguage.hi,
      );

      expect(hiAnswer.grounded, isTrue);
      expect(hiAnswer.citations.first.isTranslated, isFalse);
      expect(hiAnswer.citations.first.originalLanguage, AppLanguage.en);
      expect(hiAnswer.answer, contains('Original - English'));
      expect(hiAnswer.answer, contains('Granite Arch'));
    });
  });
}
