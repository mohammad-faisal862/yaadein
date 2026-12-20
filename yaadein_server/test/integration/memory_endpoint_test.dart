import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yaadein_server/src/generated/protocol.dart';
import 'package:yaadein_server/src/utils/yaadein_helpers.dart';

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
          mediaType: MemoryMediaType.text,
          hashtags: const ['study'],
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
          mediaType: MemoryMediaType.text,
          hashtags: const ['study'],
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
          mediaType: MemoryMediaType.text,
          hashtags: const ['study'],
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
        mediaType: MemoryMediaType.text,
        hashtags: const ['study', 'enjoy'],
      );

      expect(created.memory.placeId, placeId);
      expect(created.memory.authorLabel, 'Ananya');
      expect(created.memory.sourceName, 'Personal witness & plaque');
      expect(created.memory.originalLanguage, AppLanguage.en);
      expect(created.primaryTag, 'historical');
      expect(created.displayTitle, 'Morning call at the arches');
    });

    test('when Hindi or Telugu script is pinned then server overrides client language',
        () async {
      final hindi = await endpoints.memory.pinMemory(
        authedSession,
        placeId,
        MemoryCategory.heritage,
        AppLanguage.en,
        'सुबह की आवाज़',
        'बाज़ार खुलने से पहले लोग पूर्वी सीढ़ियों पर इकट्ठा होते हैं।',
        'Local guide',
        true,
        mediaType: MemoryMediaType.text,
        hashtags: const ['study'],
      );
      expect(hindi.memory.originalLanguage, AppLanguage.hi);

      final telugu = await endpoints.memory.pinMemory(
        authedSession,
        placeId,
        MemoryCategory.heritage,
        AppLanguage.en,
        'ఉదయపు కథ',
        'బజారు తెరవడానికి ముందే ప్రజలు తూర్పు మెట్ల వద్ద కలుస్తారు.',
        'Local guide',
        true,
        mediaType: MemoryMediaType.text,
        hashtags: const ['study'],
      );
      expect(telugu.memory.originalLanguage, AppLanguage.te);
    });

    test('when media is wrong type or oversized then rejected', () async {
      await expectLater(
        endpoints.memory.createMediaUploadDescription(
          authedSession,
          placeId,
          MemoryMediaType.audio,
          'exe',
          1024,
        ),
        throwsA(isA<MemoryValidationException>()),
      );

      await expectLater(
        endpoints.memory.createMediaUploadDescription(
          authedSession,
          placeId,
          MemoryMediaType.photo,
          'jpg',
          6 * 1024 * 1024,
        ),
        throwsA(isA<MemoryValidationException>()),
      );

      await expectLater(
        endpoints.memory.createMediaUploadDescription(
          authedSession,
          placeId,
          MemoryMediaType.audio,
          'mp3',
          11 * 1024 * 1024,
        ),
        throwsA(isA<MemoryValidationException>()),
      );

      await expectLater(
        endpoints.memory.createMediaUploadDescription(
          authedSession,
          placeId,
          MemoryMediaType.video,
          'mp4',
          31 * 1024 * 1024,
        ),
        throwsA(isA<MemoryValidationException>()),
      );

      await expectLater(
        endpoints.memory.createMediaUploadDescription(
          authedSession,
          placeId,
          MemoryMediaType.video,
          'mp4',
          1024 * 1024,
          durationSeconds: 75,
        ),
        throwsA(isA<MemoryValidationException>()),
      );
    });

    test('when written summary is missing then rejected even with valid audio',
        () async {
      final path = 'memories/${authUserId.uuid}/clip.m4a';
      await session.storage.storeFile(
        storageId: 'public',
        path: path,
        byteData: ByteData.sublistView(Uint8List.fromList([1, 2, 3, 4])),
      );

      await expectLater(
        endpoints.memory.pinMemory(
          authedSession,
          placeId,
          MemoryCategory.tradition,
          AppLanguage.en,
          'Evening flute',
          'Too short',
          'Local musician',
          true,
          mediaType: MemoryMediaType.audio,
          mediaPath: path,
          mediaDurationSeconds: 45,
          hashtags: const ['songs'],
        ),
        throwsA(isA<MemoryValidationException>()),
      );
    });

    test('when valid audio or video memory is pinned then accepted', () async {
      final audioPath = 'memories/${authUserId.uuid}/voice.m4a';
      await session.storage.storeFile(
        storageId: 'public',
        path: audioPath,
        byteData: ByteData.sublistView(Uint8List.fromList([1, 2, 3, 4])),
      );

      final audioMem = await endpoints.memory.pinMemory(
        authedSession,
        placeId,
        MemoryCategory.tradition,
        AppLanguage.en,
        'Bazaar vendor call',
        'Recorded a bangle seller describing the evening market.',
        'Self recording',
        true,
        mediaType: MemoryMediaType.audio,
        mediaPath: audioPath,
        mediaDurationSeconds: 30,
        hashtags: const ['songs', 'enjoy'],
      );

      expect(audioMem.memory.mediaType, MemoryMediaType.audio);
      expect(audioMem.memory.mediaPath, audioPath);
      expect(audioMem.memory.authorLabel, 'Ananya');

      final videoPath = 'memories/${authUserId.uuid}/walk.mp4';
      await session.storage.storeFile(
        storageId: 'public',
        path: videoPath,
        byteData: ByteData.sublistView(Uint8List.fromList([5, 6, 7, 8])),
      );

      final videoMem = await endpoints.memory.pinMemory(
        authedSession,
        placeId,
        MemoryCategory.localSpot,
        AppLanguage.en,
        'Gate archway walk',
        'Short video clip walking under the eastern stone arch.',
        'Personal video',
        true,
        mediaType: MemoryMediaType.video,
        mediaPath: videoPath,
        mediaDurationSeconds: 20,
        hashtags: const ['movie'],
      );

      expect(videoMem.memory.mediaType, MemoryMediaType.video);
      expect(videoMem.memory.mediaPath, videoPath);
      expect(videoMem.memory.authorLabel, 'Ananya');
    });

    test('when querying getNearbyMemories then filters by radius, source, permission, and hashtags',
        () async {
      final farPlace = await Place.db.insertRow(
        session,
        Place(
          slug: 'far-place-${authUserId.uuid}',
          nameEn: 'Far Place',
          nameHi: 'दूर स्थान',
          nameTe: 'దూర ప్రదేశం',
          shortDescEn: 'Far away.',
          shortDescHi: 'दूर।',
          shortDescTe: 'దూరం.',
          areaLabel: 'Far',
          latitude: 17.5000,
          longitude: 78.6000,
          tags: const ['food'],
          isDemoImage: false,
          isSeeded: false,
        ),
      );

      await Memory.db.insertRow(
        session,
        Memory(
          placeId: placeId,
          authorLabel: 'Ananya',
          category: MemoryCategory.streetFood,
          originalLanguage: AppLanguage.en,
          title: 'Irani chai note',
          body: 'Fresh Osmania biscuits served hot every morning.',
          sourceName: 'Personal visit',
          permission: MemoryPermission.publicShare,
          tags: const ['food'],
          hashtags: const ['food', 'college'],
          isSeeded: false,
        ),
      );

      await Memory.db.insertRow(
        session,
        Memory(
          placeId: placeId,
          authorLabel: 'Ananya',
          category: MemoryCategory.localSpot,
          originalLanguage: AppLanguage.en,
          title: 'Cricket match memory',
          body: 'Students played evening gully cricket by the wall.',
          sourceName: 'Witness',
          permission: MemoryPermission.publicShare,
          tags: const ['fun'],
          hashtags: const ['cricket', 'sports'],
          isSeeded: false,
        ),
      );

      // Unsourced memory should be excluded.
      await Memory.db.insertRow(
        session,
        Memory(
          placeId: placeId,
          authorLabel: 'Anon',
          category: MemoryCategory.heritage,
          originalLanguage: AppLanguage.en,
          title: 'Unsourced',
          body: 'No source provided for this memory.',
          sourceName: '  ',
          permission: MemoryPermission.publicShare,
          tags: const ['historical'],
          hashtags: const ['food'],
          isSeeded: false,
        ),
      );

      // Far memory should be excluded from 1000 m query.
      await Memory.db.insertRow(
        session,
        Memory(
          placeId: farPlace.id!,
          authorLabel: 'Ananya',
          category: MemoryCategory.streetFood,
          originalLanguage: AppLanguage.en,
          title: 'Far food spot',
          body: 'Too far from the user coordinates.',
          sourceName: 'Guide',
          permission: MemoryPermission.publicShare,
          tags: const ['food'],
          hashtags: const ['food'],
          isSeeded: false,
        ),
      );

      final allNearby = await endpoints.memory.getNearbyMemories(
        authedSession,
        17.3616,
        78.4747,
        1000.0,
        hashtags: const [],
        limit: 20,
        offset: 0,
      );
      expect(allNearby, hasLength(2));

      final foodOnly = await endpoints.memory.getNearbyMemories(
        authedSession,
        17.3616,
        78.4747,
        1000.0,
        hashtags: const ['food'],
        limit: 20,
        offset: 0,
      );
      expect(foodOnly, hasLength(1));
      expect(foodOnly.first.memoryView.displayTitle, 'Irani chai note');

      await expectLater(
        endpoints.memory.getNearbyMemories(
          authedSession,
          17.3616,
          78.4747,
          1000.0,
          hashtags: const ['not_a_real_hashtag'],
          limit: 20,
          offset: 0,
        ),
        throwsA(isA<MemoryValidationException>()),
      );
    });
  });

  group('Given detectLanguageFromScript', () {
    test('detects English, Hindi, Telugu, mixed dominant, and empty text', () {
      expect(
        detectLanguageFromScript('Old arches near Charminar'),
        AppLanguage.en,
      );
      expect(
        detectLanguageFromScript('चारमीनार के पास पुराना बाज़ार'),
        AppLanguage.hi,
      );
      expect(
        detectLanguageFromScript('చార్మినార్ సమీపంలోని పాత బజార్'),
        AppLanguage.te,
      );
      expect(
        detectLanguageFromScript('Charminar चारमीनार के पास बहुत पुराना बाज़ार'),
        AppLanguage.hi,
      );
      expect(detectLanguageFromScript(''), AppLanguage.en);
      expect(detectLanguageFromScript('12345 !@#'), AppLanguage.en);
    });
  });
}
