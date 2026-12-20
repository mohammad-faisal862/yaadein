import 'package:test/test.dart';
import 'package:yaadein_server/src/generated/protocol.dart';
import 'package:yaadein_server/src/seed/campus_sample_seed.dart';
import 'package:yaadein_server/src/utils/yaadein_helpers.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given campus sample seeder', (sessionBuilder, _) {
    final session = sessionBuilder.build();

    test(
      'when seeding twice then idempotent and every sample memory is valid',
      () async {
        await seedCampusSampleData(session);
        final firstPlaces = await Place.db.find(session);
        final firstMemories = await Memory.db.find(
          session,
          where: (t) => t.isSample.equals(true),
        );

        // Running twice must not duplicate.
        await seedCampusSampleData(session);
        final secondPlaces = await Place.db.find(session);
        final secondMemories = await Memory.db.find(
          session,
          where: (t) => t.isSample.equals(true),
        );

        expect(secondPlaces.length, firstPlaces.length);
        expect(secondMemories.length, firstMemories.length);
        expect(secondMemories, isNotEmpty);

        // Verify every sample memory passes all validation rules.
        final hashtagCounts = <String, int>{
          for (final tag in kMemoryHashtags) tag: 0,
        };

        for (final m in secondMemories) {
          expect(m.isSample, isTrue);
          expect(m.sourceName, kSampleSourceLabel);
          expect(m.permission, MemoryPermission.publicShare);
          expect(m.title.trim().length, inInclusiveRange(3, 120));
          expect(m.body.trim().length, inInclusiveRange(10, 2000));
          expect(m.hashtags, isNotNull);
          expect(m.hashtags!.length, inInclusiveRange(1, 3));
          for (final tag in m.hashtags!) {
            expect(kMemoryHashtags, contains(tag));
            hashtagCounts[tag] = (hashtagCounts[tag] ?? 0) + 1;
          }
          expect(
            m.originalLanguage,
            detectLanguageFromScript('${m.title} ${m.body}'),
          );
        }

        // Every one of the 11 hashtags has at least 2 sample memories (good + bad).
        for (final tag in kMemoryHashtags) {
          expect(
            hashtagCounts[tag],
            greaterThanOrEqualTo(2),
            reason: 'Expected at least 2 sample memories for #$tag',
          );
        }

        // Verify deleteAllSampleMemories removes all sample rows in one step.
        final deletedCount = await deleteAllSampleMemories(session);
        expect(deletedCount, secondMemories.length);

        final remaining = await Memory.db.find(
          session,
          where: (t) => t.isSample.equals(true),
        );
        expect(remaining, isEmpty);
      },
    );
  });
}
