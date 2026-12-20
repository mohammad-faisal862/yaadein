import 'dart:io';
import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../utils/yaadein_helpers.dart';

const String kSampleSourceLabel = 'Sample story for demo';

/// Deletes all sample demo memories in one step, leaving real/curated
/// memories untouched. Returns the number of deleted rows.
Future<int> deleteAllSampleMemories(Session session) async {
  final deleted = await Memory.db.deleteWhere(
    session,
    where: (t) => t.isSample.equals(true),
  );
  session.log('Deleted ${deleted.length} sample memories.');
  return deleted.length;
}

/// Idempotently seeds 5 campus places around CMR Technical Campus
/// (Kandlakoya, Medchal, Telangana: 17.5971, 78.4862) and playful,
/// mixed-opinion sample memories for all 11 hashtags, attaching processed
/// files from `seed_media/` when present.
Future<void> seedCampusSampleData(Session session) async {
  final placeIdBySlug = <String, int>{};

  for (final placeSeed in _campusPlaces) {
    var place = await Place.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(placeSeed.slug),
    );
    if (place == null) {
      place = await Place.db.insertRow(session, placeSeed);
      session.log('Seeded campus place: ${place.nameEn}');
    }
    if (place.id != null) {
      placeIdBySlug[place.slug] = place.id!;
    }
  }

  final mediaIndex = _indexSeedMediaByLowerName();

  for (final item in _campusMemories) {
    final placeId = placeIdBySlug[item.placeSlug];
    if (placeId == null) continue;

    final resolved = await _resolveNamedMedia(
      session,
      mediaIndex,
      item.mediaFileName,
    );

    final existing = await Memory.db.findFirstRow(
      session,
      where: (t) =>
          t.placeId.equals(placeId) &
          t.title.equals(item.title) &
          t.isSample.equals(true),
    );

    if (existing != null) {
      // If media files were added to seed_media/ after initial text seed,
      // attach them idempotently without duplicating the memory.
      if (existing.mediaPath == null && resolved != null) {
        await Memory.db.updateRow(
          session,
          existing.copyWith(
            mediaType: resolved.type,
            mediaPath: resolved.path,
            photoPath: resolved.type == MemoryMediaType.photo
                ? resolved.path
                : null,
          ),
        );
      }
      continue;
    }

    final detectedLang = detectLanguageFromScript('${item.title} ${item.body}');
    final primaryTag = primaryTagForCategory(item.category);

    await Memory.db.insertRow(
      session,
      Memory(
        placeId: placeId,
        authorLabel: item.nickname,
        category: item.category,
        originalLanguage: detectedLang,
        title: item.title,
        body: item.body,
        sourceName: kSampleSourceLabel,
        permission: MemoryPermission.publicShare,
        tags: [primaryTag],
        hashtags: item.hashtags,
        photoPath: resolved?.type == MemoryMediaType.photo
            ? resolved?.path
            : null,
        mediaType: resolved?.type ?? MemoryMediaType.text,
        mediaPath: resolved?.path,
        isSeeded: false,
        isSample: true,
      ),
    );
  }
}

class _ResolvedSeedMedia {
  final MemoryMediaType type;
  final String path;

  const _ResolvedSeedMedia({required this.type, required this.path});
}

Map<String, File> _indexSeedMediaByLowerName() {
  final map = <String, File>{};

  // Local-only fallback first, then overwrite with the bundled
  // yaadein_server/assets/sample_media/ directory so deployed assets take priority.
  final fallbackCandidates = [
    Directory('seed_media'),
    Directory('../seed_media'),
  ];
  for (final d in fallbackCandidates) {
    if (d.existsSync()) {
      for (final entity in d.listSync(recursive: true).whereType<File>()) {
        final name = entity.uri.pathSegments.last.toLowerCase();
        map[name] = entity;
      }
      break;
    }
  }

  final bundledCandidates = [
    Directory('assets/sample_media'),
    Directory('yaadein_server/assets/sample_media'),
  ];
  for (final d in bundledCandidates) {
    if (d.existsSync()) {
      for (final entity in d.listSync(recursive: true).whereType<File>()) {
        final name = entity.uri.pathSegments.last.toLowerCase();
        map[name] = entity;
      }
      break;
    }
  }

  return map;
}

Future<_ResolvedSeedMedia?> _resolveNamedMedia(
  Session session,
  Map<String, File> mediaIndex,
  String? requestedFileName,
) async {
  if (requestedFileName == null || requestedFileName.trim().isEmpty) {
    return null;
  }

  final lower = requestedFileName.toLowerCase();
  File? file = mediaIndex[lower];

  // Allow .jpeg and .jpg interchangeably for photos.
  if (file == null && lower.endsWith('.jpeg')) {
    file = mediaIndex['${lower.substring(0, lower.length - 5)}.jpg'];
  } else if (file == null && lower.endsWith('.jpg')) {
    file = mediaIndex['${lower.substring(0, lower.length - 4)}.jpeg'];
  }

  if (file == null) {
    session.log(
      'Seed media warning: "$requestedFileName" not found in assets/sample_media/ or seed_media/; keeping memory text-only.',
      level: LogLevel.warning,
    );
    return null;
  }

  try {
    final rawBytes = await file.readAsBytes();
    final isVideo =
        lower.endsWith('.mp4') ||
        lower.endsWith('.webm') ||
        lower.endsWith('.mov');

    if (isVideo) {
      if (rawBytes.isEmpty || rawBytes.lengthInBytes > kMaxMemoryVideoBytes) {
        session.log(
          'Seed media warning: video "$requestedFileName" exceeds limits or is empty; keeping memory text-only.',
          level: LogLevel.warning,
        );
        return null;
      }
      final storagePath = 'sample/memories/$lower';
      final exists = await session.storage.fileExists(
        storageId: 'public',
        path: storagePath,
      );
      if (!exists) {
        await session.storage.storeFile(
          storageId: 'public',
          path: storagePath,
          byteData: ByteData.sublistView(rawBytes),
        );
      }
      return _ResolvedSeedMedia(
        type: MemoryMediaType.video,
        path: storagePath,
      );
    }

    // Photo: decode, resize to max 1200 px wide, and re-encode as JPEG to
    // strip all EXIF / GPS location metadata.
    final decoded = img.decodeImage(rawBytes);
    if (decoded == null) {
      session.log(
        'Seed media warning: could not decode "$requestedFileName"; keeping memory text-only.',
        level: LogLevel.warning,
      );
      return null;
    }

    final processed = decoded.width > 1200
        ? img.copyResize(decoded, width: 1200)
        : decoded;
    final cleanBytes = Uint8List.fromList(
      img.encodeJpg(processed, quality: 85),
    );
    if (cleanBytes.isEmpty || cleanBytes.lengthInBytes > kMaxMemoryPhotoBytes) {
      session.log(
        'Seed media warning: photo "$requestedFileName" exceeds size limits; keeping memory text-only.',
        level: LogLevel.warning,
      );
      return null;
    }

    final baseName = lower.replaceAll(RegExp(r'\.[^.]+$'), '');
    final storagePath = 'sample/memories/$baseName.jpg';
    final exists = await session.storage.fileExists(
      storageId: 'public',
      path: storagePath,
    );
    if (!exists) {
      await session.storage.storeFile(
        storageId: 'public',
        path: storagePath,
        byteData: ByteData.sublistView(cleanBytes),
      );
    }
    return _ResolvedSeedMedia(
      type: MemoryMediaType.photo,
      path: storagePath,
    );
  } catch (e) {
    session.log(
      'Seed media warning ($requestedFileName): $e',
      level: LogLevel.warning,
    );
    return null;
  }
}

// 5 campus places around CMR Technical Campus (17.5971, 78.4862).
final List<Place> _campusPlaces = [
  Place(
    slug: 'cmr-main-canteen',
    nameEn: 'Main Canteen (CMRTC)',
    nameHi: 'मुख्य कैंटीन (CMRTC)',
    nameTe: 'ప్రధాన క్యాంటీన్ (CMRTC)',
    shortDescEn:
        'Sample campus hangout near CMR Technical Campus for biryani, chai, and post-lab breaks.',
    shortDescHi:
        'कैंपस के मुख्य कैंटीन क्षेत्र में चाय, बिरयानी और ब्रेक का अड्डा (डेमो स्थान)।',
    shortDescTe:
        'క్యాంపస్ ప్రధాన క్యాంటీన్ వద్ద చాయ్ మరియు బిర్యానీ విరామ స్థలం (డెమో).',
    areaLabel: 'CMR Technical Campus, Kandlakoya',
    latitude: 17.5971,
    longitude: 78.4862,
    tags: const ['food', 'fun'],
    isDemoImage: true,
    isSeeded: false,
  ),
  Place(
    slug: 'cmr-cricket-ground',
    nameEn: 'Campus Cricket Ground',
    nameHi: 'कैंपस क्रिकेट मैदान',
    nameTe: 'క్యాంపస్ క్రికెట్ గ్రౌండ్',
    shortDescEn:
        'Sample open ground beside campus for evening cricket, athletics, and inter-branch matches.',
    shortDescHi:
        'शाम के क्रिकेट और खेलकूद के लिए कैंपस का खुला मैदान (डेमो स्थान)।',
    shortDescTe: 'సాయంత్రం క్రికెట్ మరియు ఆటల కోసం క్యాంపస్ మైదానం (డెమో).',
    areaLabel: 'CMR Technical Campus, Kandlakoya',
    latitude: 17.5975,
    longitude: 78.4867,
    tags: const ['fun', 'nature'],
    isDemoImage: true,
    isSeeded: false,
  ),
  Place(
    slug: 'cmr-central-library',
    nameEn: 'Campus Library',
    nameHi: 'कैंपस पुस्तकालय',
    nameTe: 'క్యాంపస్ లైబ్రరీ',
    shortDescEn:
        'Sample quiet study zone for exam prep, project sprints, and last-minute notes.',
    shortDescHi:
        'परीक्षा की तैयारी और शांत अध्ययन के लिए कैंपस पुस्तकालय (डेमो स्थान)।',
    shortDescTe:
        'పరీక్షల తయారీ మరియు నిశ్శబ్ద పఠనం కోసం క్యాంపస్ లైబ్రరీ (డెమో).',
    areaLabel: 'CMR Technical Campus, Kandlakoya',
    latitude: 17.5968,
    longitude: 78.4859,
    tags: const ['culture', 'historical'],
    isDemoImage: true,
    isSeeded: false,
  ),
  Place(
    slug: 'cmr-auditorium',
    nameEn: 'Auditorium & Seminar Hall',
    nameHi: 'सभागार और सेमिनार हॉल',
    nameTe: 'ఆడిటోరియం & సెమినార్ హాల్',
    shortDescEn:
        'Sample campus venue for fests, dance practices, short-film screenings, and music.',
    shortDescHi:
        'सांस्कृतिक कार्यक्रम, नृत्य अभ्यास और संगीत के लिए सभागार (डेमो स्थान)।',
    shortDescTe: 'సాంస్కృతిక వేడుకలు, డ్యాన్స్ మరియు పాటల వేదిక (డెమో).',
    areaLabel: 'CMR Technical Campus, Kandlakoya',
    latitude: 17.5973,
    longitude: 78.4857,
    tags: const ['culture', 'fun'],
    isDemoImage: true,
    isSeeded: false,
  ),
  Place(
    slug: 'cmr-back-side',
    nameEn: 'Back Side of Campus',
    nameHi: 'कैंपस का पिछला हिस्सा',
    nameTe: 'క్యాంపస్ వెనుక భాగం',
    shortDescEn:
        'Sample quiet perimeter road behind the blocks where evening breeze meets late-night legends.',
    shortDescHi:
        'शाम की हवा और कैंपस की कहानियों वाला शांत पिछला हिस्सा (डेमो स्थान)।',
    shortDescTe:
        'సాయంత్రం చల్లని గాలి మరియు క్యాంపస్ కథలు వినిపించే ప్రశాంత ప్రాంతం (డెమో).',
    areaLabel: 'CMR Technical Campus, Kandlakoya',
    latitude: 17.5965,
    longitude: 78.4866,
    tags: const ['nature', 'fun'],
    isDemoImage: true,
    isSeeded: false,
  ),
];

class _CampusMemorySeed {
  final String placeSlug;
  final String nickname;
  final MemoryCategory category;
  final String title;
  final String body;
  final List<String> hashtags;
  final String? mediaFileName;

  const _CampusMemorySeed({
    required this.placeSlug,
    required this.nickname,
    required this.category,
    required this.title,
    required this.body,
    required this.hashtags,
    this.mediaFileName,
  });
}

// Mixed positive/negative/disagreeing sample memories across all 11 hashtags.
const List<_CampusMemorySeed> _campusMemories = [
  // --- FOOD (good, bad, Hindi, Telugu) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-main-canteen',
    nickname: 'ChaiLover99',
    category: MemoryCategory.streetFood,
    title: '11 AM samosas hit different',
    body:
        'Catching the first 11 AM tray of hot samosas with ginger chai after two back-to-back lectures is genuinely the highlight of the day.',
    hashtags: ['food'],
    mediaFileName: 'food.jpeg',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-main-canteen',
    nickname: 'HostelChef',
    category: MemoryCategory.streetFood,
    title: 'Biryani after 2 PM is a gamble',
    body:
        'Lunch biryani is decent at 12:30, but if your lab runs late and you reach at 2:15 PM, it feels lukewarm and slightly overpriced for the portion.',
    hashtags: ['food', 'college'],
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-main-canteen',
    nickname: 'MaggiCritic',
    category: MemoryCategory.streetFood,
    title: 'बारिश में कैंटीन की चाय सबसे अच्छी',
    body:
        'बारिश के मौसम में दोस्तों के साथ कैंटीन की गरम चाय पीना पूरे सेमेस्टर की सबसे अच्छी याद बन जाती है।',
    hashtags: ['food', 'college'],
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-main-canteen',
    nickname: 'SpiceTester',
    category: MemoryCategory.streetFood,
    title: 'మధ్యాహ్నం ఫ్రైడ్ రైస్ బాగుంటుంది',
    body:
        'కొందరికి మసాలా ఎక్కువ అనిపించవచ్చు కానీ నాకైతే ఫ్రైడ్ రైస్ ధర తగినట్లుగానే ఉంది.',
    hashtags: ['food'],
  ),

  // --- MYSTERY & HORROR (spooky + disagreeing + critique) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-back-side',
    nickname: 'NightOwl_CE',
    category: MemoryCategory.localSpot,
    title: 'Quiet back lane after 7 PM',
    body:
        'People say the back lane gets super eerie once the lights flicker, and seniors always mention nearby graveyard rumours whenever someone walks past alone at night.',
    hashtags: ['horror'],
    mediaFileName: 'night.jpeg',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-back-side',
    nickname: 'SkepticSenior',
    category: MemoryCategory.nature,
    title: 'Just dark, not haunted',
    body:
        'Honestly it is just dark behind the blocks—every batch exaggerates the ghost stories when it is really only wind in the dry leaves and a dim bulb.',
    hashtags: ['horror', 'mystery'],
    mediaFileName: 'horror.jpeg',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-back-side',
    nickname: 'EchoFinder',
    category: MemoryCategory.localSpot,
    title: 'Strange echo near the generator shed',
    body:
        'Walk past the back corridor when nobody is around and your footsteps bounce off the tin roof half a second late—feels spooky until you spot the shed.',
    hashtags: ['mystery'],
    mediaFileName: 'mystry.jpeg',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-central-library',
    nickname: 'MidnightReader',
    category: MemoryCategory.heritage,
    title: 'पुस्तकालय की आखिरी शेल्फ का मज़ाक',
    body:
        'परीक्षा के दिनों में लोग कहते हैं कि आखिरी कोने वाली मेज़ पर बैठो तो अचानक ठंडी हवा आती है—शायद बस एसी का वेंट वहीं है!',
    hashtags: ['mystery', 'study'],
  ),

  // --- ENJOY (good, bad, mixed, sleepy) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-main-canteen',
    nickname: 'SemesterSurvivor',
    category: MemoryCategory.tradition,
    title: 'Last exam celebration table',
    body:
        'The corner table turns into pure joy after the final exam—loud laughter, cold drinks, and everyone forgetting attendance stress for a day.',
    hashtags: ['enjoy', 'college'],
    mediaFileName: 'enjoy.mp4',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-main-canteen',
    nickname: 'QueueWatcher',
    category: MemoryCategory.localSpot,
    title: 'Break-time token queue tests patience',
    body:
        'Trying to enjoy a 15-minute break when 60 people crowd the token counter is tough—by the time you get your plate, the bell rings.',
    hashtags: ['enjoy'],
    mediaFileName: 'enjoy1.mp4',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-back-side',
    nickname: 'BreezeChaser',
    category: MemoryCategory.nature,
    title: 'Evening breeze vs. 4 PM bus rush',
    body:
        'Walking out at sunset feels super relaxing, though sprinting across the lot so you do not miss the 4:45 bus ruins the chill vibe fast.',
    hashtags: ['enjoy'],
    mediaFileName: 'enjoy2.mp4',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-auditorium',
    nickname: 'BackBenchNap',
    category: MemoryCategory.localSpot,
    title: '2 PM post-lunch lecture naps',
    body:
        'Nothing tests willpower like a 2 PM theory class right after heavy canteen biryani—half the row fights to keep their eyes open.',
    hashtags: ['enjoy', 'college'],
    mediaFileName: 'sleep.jpeg',
  ),

  // --- CRICKET (text-only: good, bad, Telugu) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-cricket-ground',
    nickname: 'BoundaryHitter',
    category: MemoryCategory.localSpot,
    title: 'Best 5 PM tennis-ball matches',
    body:
        'Clearing the boundary toward the trees right before sunset is pure therapy after long coding labs.',
    hashtags: ['cricket'],
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-cricket-ground',
    nickname: 'YorkerCheck',
    category: MemoryCategory.localSpot,
    title: 'Missing stumps and uneven bounce',
    body:
        'Matches are fun, but half the time we use a plastic chair as stumps and the far side bounce is wildly unpredictable.',
    hashtags: ['cricket'],
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-cricket-ground',
    nickname: 'KeeperGloves',
    category: MemoryCategory.localSpot,
    title: 'సాయంత్రం క్రికెట్ మ్యాచ్ ఉత్సాహం',
    body:
        'చివరి ఓవర్లో సిక్స్ కొడితే గ్రౌండ్ అంతా కేకలతో నిండిపోతుంది, ఫ్రెండ్స్‌తో ఆడటం చాలా బాగుంటుంది.',
    hashtags: ['cricket'],
  ),

  // --- SPORTS (good, bad, Hindi) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-cricket-ground',
    nickname: 'SprintKid',
    category: MemoryCategory.nature,
    title: 'Morning track laps & volleyball',
    body:
        'The side court stays lively early morning before classes start—great energy if you want a quick volleyball game with friends.',
    hashtags: ['sports'],
    mediaFileName: 'games.mp4',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-cricket-ground',
    nickname: 'SpinBowler22',
    category: MemoryCategory.localSpot,
    title: 'Outfield gets dusty in summer',
    body:
        'Love the tournament spirit, though the ground kicks up a lot of dust in April unless someone waters the track first.',
    hashtags: ['sports'],
    mediaFileName: 'game.mp4',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-cricket-ground',
    nickname: 'CourtCaptain',
    category: MemoryCategory.localSpot,
    title: 'शाम का वॉलीबॉल मैच',
    body:
        'कक्षाओं के बाद वॉलीबॉल कोर्ट पर दोस्त मिलकर खेलते हैं, बस शाम को थोड़ी और लाइट होती तो और अच्छा होता।',
    hashtags: ['sports'],
  ),

  // --- STUDY (good, bad) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-central-library',
    nickname: 'FocusMode',
    category: MemoryCategory.architecture,
    title: 'Second row near the window',
    body:
        'Best quiet corner on campus for finishing lab records with natural light and cool air.',
    hashtags: ['study'],
    mediaFileName: 'study.jpeg',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-central-library',
    nickname: 'CoffeeAndCode',
    category: MemoryCategory.localSpot,
    title: 'Plugs and Wi-Fi fill up before internals',
    body:
        'Great place to study, but power sockets are scarce and Wi-Fi slows to a crawl when 80 students stream lectures at once.',
    hashtags: ['study', 'college'],
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-central-library',
    nickname: 'LastMinuteNotes',
    category: MemoryCategory.tradition,
    title: 'Good reference shelves, strict closing bell',
    body:
        'Reference books are super helpful, though the librarian starts flashing the lights ten minutes before closing.',
    hashtags: ['study'],
  ),

  // --- MOVIE (text-only: good, bad, mixed) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-auditorium',
    nickname: 'ReelReviewer',
    category: MemoryCategory.artsCraft,
    title: 'Short-film fest stole the show',
    body:
        'Watched three student-made short films here last semester—clever editing and huge cheers from the back rows.',
    hashtags: ['movie'],
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-auditorium',
    nickname: 'PopcornFan',
    category: MemoryCategory.localSpot,
    title: 'Projector is bright, seats squeak a bit',
    body:
        'Movie club screenings are super fun, though a few middle-row chairs squeak loudly during quiet suspense scenes.',
    hashtags: ['movie'],
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-main-canteen',
    nickname: 'TrailerBuff',
    category: MemoryCategory.tradition,
    title: 'First-day-first-show debates over chai',
    body:
        'Every Friday release turns the canteen tables into a loud film-critic panel debating cinematography and background scores.',
    hashtags: ['movie'],
  ),

  // --- SONGS (good, bad, mixed) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-auditorium',
    nickname: 'AcousticStrings',
    category: MemoryCategory.artsCraft,
    title: 'Unplugged guitar jam after classes',
    body:
        'When the acoustic club sets up near the steps, twenty strangers end up singing the chorus together. Best way to unwind.',
    hashtags: ['songs'],
    mediaFileName: 'song.mp4',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-auditorium',
    nickname: 'MicCheck',
    category: MemoryCategory.tradition,
    title: 'Soundcheck needs fewer feedback squeals',
    body:
        'The singing talent at annual day is awesome, though the stage monitors always whistle for the first five minutes of soundcheck.',
    hashtags: ['songs'],
    mediaFileName: 'song1.mp4',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-back-side',
    nickname: 'MelodyWalk',
    category: MemoryCategory.nature,
    title: 'Evening playlist walks along the fence',
    body:
        'Putting on earphones and walking the quiet back stretch at sunset clears my head faster than anything else.',
    hashtags: ['songs'],
  ),

  // --- DANCE (good, bad, Hindi) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-auditorium',
    nickname: 'BeatDropper',
    category: MemoryCategory.artsCraft,
    title: 'Fest flash-mob rehearsals',
    body:
        'Seeing 40 people nail the hook step in sync right before the annual fest makes all the sweaty evening rehearsals worth it.',
    hashtags: ['dance'],
    mediaFileName: 'dance.mp4',
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-auditorium',
    nickname: 'StepCounter',
    category: MemoryCategory.tradition,
    title: 'Need a bigger mirror in the practice corner',
    body:
        'Dance crew energy is unmatched, even if we constantly squeeze into the side lobby because the main hall is booked for seminars.',
    hashtags: ['dance'],
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-auditorium',
    nickname: 'RhythmNote',
    category: MemoryCategory.artsCraft,
    title: 'वार्षिक उत्सव का ग्रुप डांस',
    body:
        'स्टेज लाइट्स ऑन होते ही पूरा हॉल तालियों से गूंज उठता है—हफ़्तों की प्रैक्टिस एक पल में सफल लगती है।',
    hashtags: ['dance'],
  ),

  // --- COLLEGE (text-only: good, bad) ---
  _CampusMemorySeed(
    placeSlug: 'cmr-central-library',
    nickname: 'SeniorMentor',
    category: MemoryCategory.tradition,
    title: 'Senior-junior project notes swap',
    body:
        'Randomly getting lab manuals and hackathon tips from seniors outside the library saves so much trial and error.',
    hashtags: ['college'],
  ),
  _CampusMemorySeed(
    placeSlug: 'cmr-back-side',
    nickname: 'GateRunner',
    category: MemoryCategory.localSpot,
    title: '8:55 AM gate rush is pure cardio',
    body:
        'Nothing bonds a batch faster than sprinting from the main gate to the third-floor block at 8:58 AM with attendance on the line.',
    hashtags: ['college'],
  ),
];
