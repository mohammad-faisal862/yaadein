import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'campus_sample_seed.dart';

/// Seeds well-known, verifiable Hyderabad places and sourced memories.
/// Safe to run on every server start: existing slugs are skipped cleanly.
Future<void> seedYaadeinData(Session session) async {
  final seeds = _hyderabadSeeds();

  for (final seed in seeds) {
    var place = await Place.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(seed.place.slug),
    );

    if (place == null) {
      place = await Place.db.insertRow(session, seed.place);
      session.log('Seeded place: ${place.nameEn}');
    } else if (place.photoAssetPath != seed.place.photoAssetPath ||
        place.isDemoImage != seed.place.isDemoImage) {
      place = await Place.db.updateRow(
        session,
        place.copyWith(
          photoAssetPath: seed.place.photoAssetPath,
          photoAuthor: seed.place.photoAuthor,
          photoLicense: seed.place.photoLicense,
          photoSourceUrl: seed.place.photoSourceUrl,
          isDemoImage: seed.place.isDemoImage,
        ),
      );
    }

    final placeId = place.id;
    if (placeId == null) continue;

    final existingMemories = await Memory.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
    );
    for (final memSeed in seed.memories) {
      final existing = existingMemories.where((m) => m.title == memSeed.title);
      if (existing.isNotEmpty) {
        final cur = existing.first;
        if (cur.hashtags == null || cur.hashtags!.isEmpty) {
          await Memory.db.updateRow(
            session,
            cur.copyWith(hashtags: memSeed.hashtags),
          );
        }
        continue;
      }

      final inserted = await Memory.db.insertRow(
        session,
        Memory(
          placeId: placeId,
          authorLabel: memSeed.authorLabel,
          category: memSeed.category,
          originalLanguage: memSeed.originalLanguage,
          title: memSeed.title,
          body: memSeed.body,
          sourceName: memSeed.sourceName,
          sourceUrl: memSeed.sourceUrl,
          permission: MemoryPermission.publicShare,
          tags: memSeed.tags,
          hashtags: memSeed.hashtags,
          isSeeded: true,
        ),
      );

      final memoryId = inserted.id;
      if (memoryId == null) continue;

      for (final tr in memSeed.translations) {
        await MemoryTranslation.db.insertRow(
          session,
          MemoryTranslation(
            memoryId: memoryId,
            language: tr.language,
            title: tr.title,
            body: tr.body,
          ),
        );
      }
    }

    if (seed.thenNow != null) {
      final existingThen = await ThenNowPhoto.db.findFirstRow(
        session,
        where: (t) => t.placeId.equals(placeId),
      );
      if (existingThen == null) {
        await ThenNowPhoto.db.insertRow(
          session,
          ThenNowPhoto(
            placeId: placeId,
            thenImage: seed.thenNow!.thenImage,
            thenYearLabel: seed.thenNow!.thenYearLabel,
            thenAuthor: seed.thenNow!.thenAuthor,
            thenLicence: seed.thenNow!.thenLicence,
            thenSourceUrl: seed.thenNow!.thenSourceUrl,
            permissionConfirmed: true,
          ),
        );
      } else if (existingThen.thenAuthor != seed.thenNow!.thenAuthor ||
          existingThen.thenYearLabel != seed.thenNow!.thenYearLabel ||
          existingThen.thenLicence != seed.thenNow!.thenLicence) {
        await ThenNowPhoto.db.updateRow(
          session,
          existingThen.copyWith(
            thenAuthor: seed.thenNow!.thenAuthor,
            thenYearLabel: seed.thenNow!.thenYearLabel,
            thenLicence: seed.thenNow!.thenLicence,
            thenSourceUrl: seed.thenNow!.thenSourceUrl,
          ),
        );
      }
    }
  }

  await seedCampusSampleData(session);
}

class _SeedThenNow {
  final String thenImage;
  final String thenYearLabel;
  final String thenAuthor;
  final String thenLicence;
  final String thenSourceUrl;

  const _SeedThenNow({
    required this.thenImage,
    required this.thenYearLabel,
    required this.thenAuthor,
    required this.thenLicence,
    required this.thenSourceUrl,
  });
}

class _SeedPlace {
  final Place place;
  final List<_SeedMemory> memories;
  final _SeedThenNow? thenNow;

  const _SeedPlace({
    required this.place,
    required this.memories,
    this.thenNow,
  });
}

class _SeedMemory {
  final String authorLabel;
  final MemoryCategory category;
  final AppLanguage originalLanguage;
  final String title;
  final String body;
  final String sourceName;
  final String sourceUrl;
  final List<String> tags;
  final List<String> hashtags;
  final List<_SeedTranslation> translations;

  const _SeedMemory({
    required this.authorLabel,
    required this.category,
    required this.originalLanguage,
    required this.title,
    required this.body,
    required this.sourceName,
    required this.sourceUrl,
    required this.tags,
    this.hashtags = const ['enjoy'],
    this.translations = const [],
  });
}

class _SeedTranslation {
  final AppLanguage language;
  final String title;
  final String body;

  const _SeedTranslation({
    required this.language,
    required this.title,
    required this.body,
  });
}

List<_SeedPlace> _hyderabadSeeds() => [
  _SeedPlace(
    thenNow: const _SeedThenNow(
      thenImage: 'assets/then/charminar_then.jpg',
      thenYearLabel: 'c. 1903',
      thenAuthor: 'PaperJewels',
      thenLicence: 'CC BY 4.0',
      thenSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Charminar-hyderabad.jpg',
    ),
    place: Place(
      slug: 'charminar-hyderabad',
      nameEn: 'Charminar',
      nameHi: 'चारमीनार',
      nameTe: 'చార్మినార్',
      shortDescEn:
          'Monument and mosque built in 1591 by Muhammad Quli Qutb Shah, fifth sultan of the Qutb Shahi dynasty.',
      shortDescHi:
          '1591 में कुतुब शाही वंश के पांचवें सुल्तान मुहम्मद कुली कुतुब शाह द्वारा निर्मित ऐतिहासिक स्मारक और मस्जिद।',
      shortDescTe:
          '1591లో కుతుబ్ షాహీ వంశంలోని ఐదవ సుల్తాన్ ముహమ్మద్ కులీ కుతుబ్ షా నిర్మించిన చారిత్రక స్మారకం మరియు మసీదు.',
      areaLabel: 'Old City, Hyderabad',
      latitude: 17.3616,
      longitude: 78.4747,
      tags: ['historical', 'culture'],
      thenYearLabel: '1591',
      thenSourceName: 'Wikipedia — Charminar',
      thenSourceUrl: 'https://en.wikipedia.org/wiki/Charminar',
      photoAssetPath: 'assets/places/charminar.jpg',
      photoAuthor: 'Gopikrishna Narla',
      photoLicense: 'CC BY-SA 3.0',
      photoSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Charminar-Pride_of_Hyderabad.jpg',
      isDemoImage: false,
      isSeeded: true,
    ),
    memories: [
      _SeedMemory(
        authorLabel: 'Archival Note',
        category: MemoryCategory.heritage,
        originalLanguage: AppLanguage.en,
        title: 'Founded in 1591 as Hyderabad’s centrepiece',
        body:
            'Charminar was constructed in 1591 by Muhammad Quli Qutb Shah, the fifth sultan of the Qutb Shahi dynasty and founder of Hyderabad. Its name combines the Urdu words for "four" and "minaret", referencing its four ornate towers.',
        sourceName: 'Wikipedia — Charminar',
        sourceUrl: 'https://en.wikipedia.org/wiki/Charminar',
        tags: ['historical'],
        hashtags: ['study', 'enjoy'],
        translations: [
          _SeedTranslation(
            language: AppLanguage.hi,
            title: '1591 में हैदराबाद के केंद्र के रूप में निर्माण',
            body:
                'चारमीनार का निर्माण 1591 में कुतुब शाही वंश के पांचवें सुल्तान और हैदराबाद के संस्थापक मुहम्मद कुली कुतुब शाह ने करवाया था। इसका नाम इसकी चार मीनारों को दर्शाता है।',
          ),
          _SeedTranslation(
            language: AppLanguage.te,
            title: '1591లో హైదరాబాద్ కేంద్రంగా నిర్మాణం',
            body:
                'చార్మినార్‌ను 1591లో కుతుబ్ షాహీ వంశంలోని ఐదవ సుల్తాన్, హైదరాబాద్ వ్యవస్థాపకుడు ముహమ్మద్ కులీ కుతుబ్ షా నిర్మించారు. దీని పేరు నాలుగు మినార్లను సూచిస్తుంది.',
          ),
        ],
      ),
      _SeedMemory(
        authorLabel: 'Reference Entry',
        category: MemoryCategory.architecture,
        originalLanguage: AppLanguage.en,
        title: 'Crossroads of four historic quarters',
        body:
            'Britannica notes that Charminar sits at the intersection of four roads leading outward from the Old City, serving both as a gateway monument and an upper-floor mosque.',
        sourceName: 'Encyclopaedia Britannica — Charminar',
        sourceUrl: 'https://www.britannica.com/topic/Charminar',
        tags: ['historical', 'culture'],
      ),
    ],
  ),
  _SeedPlace(
    thenNow: const _SeedThenNow(
      thenImage: 'assets/then/laad_bazaar_then.jpg',
      thenYearLabel: 'c. 1907',
      thenAuthor: 'Unknown Publisher (Collotype)',
      thenLicence: 'Public domain',
      thenSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Bara-bazaar_0.jpg',
    ),
    place: Place(
      slug: 'laad-bazaar-hyderabad',
      nameEn: 'Laad Bazaar',
      nameHi: 'लाड़ बाज़ार',
      nameTe: 'లాడ్ బజార్',
      shortDescEn:
          'Historic market street west of Charminar, famous for lacquer bangles and bridal craft since the Qutb Shahi era.',
      shortDescHi:
          'चारमीनार के पश्चिम में स्थित ऐतिहासिक बाज़ार, जो कुतुब शाही काल से लाख की चूड़ियों और पारंपरिक शिल्प के लिए प्रसिद्ध है।',
      shortDescTe:
          'చార్మినార్‌కు పశ్చిమాన ఉన్న ఈ పురాతన మార్కెట్ కుతుబ్ షాహీ కాలం నుండి లక్క గాజులు మరియు సంప్రదాయ కళలకు ప్రసిద్ధి.',
      areaLabel: 'Charminar West, Hyderabad',
      latitude: 17.3619,
      longitude: 78.4728,
      tags: ['culture', 'historical'],
      thenYearLabel: 'Qutb Shahi Era',
      thenSourceName: 'Wikipedia — Laad Bazaar',
      thenSourceUrl: 'https://en.wikipedia.org/wiki/Laad_Bazaar',
      photoAssetPath: 'assets/places/laad_bazaar.jpg',
      photoAuthor: 'Julia Gross',
      photoLicense: 'CC BY 2.0',
      photoSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Bangle_shop_Laad_Bazaar_Hyderabad.jpg',
      isDemoImage: false,
      isSeeded: true,
    ),
    memories: [
      _SeedMemory(
        authorLabel: 'Archival Note',
        category: MemoryCategory.artsCraft,
        originalLanguage: AppLanguage.en,
        title: 'Why it is called Laad Bazaar',
        body:
            'Also known as Churi Bazaar, the market takes its name from "laad" (lacquer), used to craft traditional stone-studded bangles. It extends roughly one kilometre along one of the four arterial roads branching west from Charminar.',
        sourceName: 'Wikipedia — Laad Bazaar',
        sourceUrl: 'https://en.wikipedia.org/wiki/Laad_Bazaar',
        tags: ['culture', 'historical'],
        translations: [
          _SeedTranslation(
            language: AppLanguage.hi,
            title: 'इसका नाम लाड़ बाज़ार क्यों पड़ा',
            body:
                'चूड़ी बाज़ार के नाम से भी प्रसिद्ध इस बाज़ार का नाम "लाड़" (लाख) से आया है, जिसका उपयोग नग-जड़ी पारंपरिक चूड़ियाँ बनाने में होता है। यह चारमीनार से पश्चिम की ओर लगभग एक किलोमीटर तक फैला है।',
          ),
          _SeedTranslation(
            language: AppLanguage.te,
            title: 'లాడ్ బజార్ అనే పేరు ఎలా వచ్చింది',
            body:
                'చూరీ బజార్ అని కూడా పిలిచే ఈ మార్కెట్‌కు గాజుల తయారీలో వాడే "లాడ్" (లక్క) నుండి ఈ పేరు వచ్చింది. ఇది చార్మినార్ పశ్చిమ రహదారి వెంబడి సుమారు ఒక కిలోమీటరు విస్తరించి ఉంది.',
          ),
        ],
      ),
    ],
  ),
  _SeedPlace(
    place: Place(
      slug: 'nimrah-chai-quarter',
      nameEn: 'Irani Chai & Osmania Corner (Nimrah)',
      nameHi: 'ईरानी चाय और उस्मानिया कॉर्नर (निमराह)',
      nameTe: 'ఇరానీ చాయ్ & ఉస్మానియా కార్నర్ (నిమ్రా)',
      shortDescEn:
          'Opposite Charminar: famous spot for Hyderabad’s Irani chai and sweet-salty Osmania biscuits.',
      shortDescHi:
          'चारमीनार के सामने स्थित, हैदराबाद की ईरानी चाय और मीठे-नमकीन उस्मानिया बिस्कुट के लिए प्रसिद्ध।',
      shortDescTe:
          'చార్మినార్ ఎదురుగా ఉన్న ఈ ప్రదేశం హైదరాబాద్ ఇరానీ చాయ్ మరియు ఉస్మానియా బిస్కెట్లకు ప్రసిద్ధి.',
      areaLabel: 'Charminar Precinct, Hyderabad',
      latitude: 17.3618,
      longitude: 78.4742,
      tags: ['food', 'culture'],
      thenYearLabel: '1993',
      thenSourceName: 'The Hindu — Irani chai tradition',
      thenSourceUrl: 'https://en.wikipedia.org/wiki/Osmania_biscuit',
      photoAssetPath: 'assets/places/irani_chai.jpg',
      photoAuthor: 'manojkumar chidambaram',
      photoLicense: 'CC BY-SA 4.0',
      photoSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Irani_chai_and_osmania_biscuits.jpg',
      isDemoImage: false,
      isSeeded: true,
    ),
    memories: [
      _SeedMemory(
        authorLabel: 'Food Archive',
        category: MemoryCategory.streetFood,
        originalLanguage: AppLanguage.en,
        title: 'How Osmania biscuits got their name',
        body:
            'Osmania biscuits are named after Mir Osman Ali Khan, the last Nizam of Hyderabad. They were baked to balance sweet and salty flavours and became the classic accompaniment to slow-brewed Irani chai.',
        sourceName: 'Wikipedia — Osmania biscuit',
        sourceUrl: 'https://en.wikipedia.org/wiki/Osmania_biscuit',
        tags: ['food', 'historical'],
        hashtags: ['food', 'enjoy'],
      ),
      _SeedMemory(
        authorLabel: 'Culinary Note',
        category: MemoryCategory.tradition,
        originalLanguage: AppLanguage.en,
        title: 'Irani chai heritage in Hyderabad',
        body:
            'Irani cafés were introduced to India—including Mumbai, Pune, and Hyderabad—by Persian Zoroastrian immigrants in the 19th and early 20th centuries. Unlike standard tea, the tea decoction is brewed separately and combined with thickened, slow-reduced milk.',
        sourceName: 'Wikipedia — Irani café',
        sourceUrl: 'https://en.wikipedia.org/wiki/Irani_caf%C3%A9',
        tags: ['food', 'culture'],
        hashtags: ['food', 'college'],
        translations: [
          _SeedTranslation(
            language: AppLanguage.hi,
            title: 'हैदराबाद में ईरानी चाय की परंपरा',
            body:
                'ईरानी कैफ़े की परंपरा 19वीं और 20वीं सदी की शुरुआत में पारसी-ईरानी प्रवासियों द्वारा भारत आई। ईरानी चाय में चाय का काढ़ा अलग उबालकर गाढ़े दूध के साथ मिलाया जाता है।',
          ),
        ],
      ),
    ],
  ),
  _SeedPlace(
    thenNow: const _SeedThenNow(
      thenImage: 'assets/then/salar_jung_then.jpg',
      thenYearLabel: '1951',
      thenAuthor: 'Unknown author',
      thenLicence: 'Public domain',
      thenSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Inaugration_of_the_Salar_Jung_Museum_by_Prime_Minister_Jawaharlal_Nehru,_c._1951.jpg',
    ),
    place: Place(
      slug: 'salar-jung-museum',
      nameEn: 'Salar Jung Museum',
      nameHi: 'सालार जंग संग्रहालय',
      nameTe: 'సాలార్ జంగ్ మ్యూజియం',
      shortDescEn:
          'Public art museum inaugurated in 1951 housing the collection of Nawab Mir Yousuf Ali Khan, Salar Jung III.',
      shortDescHi:
          '1951 में उद्घाटित संग्रहालय, जिसमें नवाब मीर यूसुफ अली खान (सालार जंग तृतीय) का निजी कला संग्रह है।',
      shortDescTe:
          'నవాబ్ మీర్ యూసుఫ్ అలీ ఖాన్ (సాలార్ జంగ్ III) సేకరించిన కళాఖండాలతో 1951లో ప్రారంభమైన మ్యూజియం.',
      areaLabel: 'Dar-ul-Shifa, Musi Bank',
      latitude: 17.3714,
      longitude: 78.4803,
      tags: ['culture', 'historical'],
      thenYearLabel: '1951',
      thenSourceName: 'Wikipedia — Salar Jung Museum',
      thenSourceUrl: 'https://en.wikipedia.org/wiki/Salar_Jung_Museum',
      photoAssetPath: 'assets/places/salar_jung.jpg',
      photoAuthor: 'Omer123hussain',
      photoLicense: 'CC BY-SA 4.0',
      photoSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Salar_Jung_Museum,_Hyderabad,_India.jpg',
      isDemoImage: false,
      isSeeded: true,
    ),
    memories: [
      _SeedMemory(
        authorLabel: 'Museum Archive',
        category: MemoryCategory.heritage,
        originalLanguage: AppLanguage.en,
        title: 'Inaugurated in 1951, moved to Musi Bank in 1968',
        body:
            'Built around the collection of Nawab Mir Yousuf Ali Khan (Salar Jung III), the museum was opened to the public on 16 December 1951 by Prime Minister Jawaharlal Nehru at Diwan Devdi, and relocated to Dar-ul-Shifa on the southern bank of the Musi River in 1968.',
        sourceName: 'Wikipedia — Salar Jung Museum',
        sourceUrl: 'https://en.wikipedia.org/wiki/Salar_Jung_Museum',
        tags: ['historical', 'culture'],
        translations: [
          _SeedTranslation(
            language: AppLanguage.hi,
            title: '1951 में उद्घाटन, 1968 में मूसी तट पर स्थानांतरण',
            body:
                'सालार जंग तृतीय के निजी संग्रह पर आधारित इस संग्रहालय का उद्घाटन 16 दिसंबर 1951 को दीवान देवड़ी में हुआ था, और 1968 में यह मूसी नदी के दक्षिणी तट पर दार-उल-शिफ़ा में स्थानांतरित हुआ।',
          ),
          _SeedTranslation(
            language: AppLanguage.te,
            title: '1951లో ప్రారంభం, 1968లో మూసీ తీరానికి మార్పు',
            body:
                'సాలార్ జంగ్ III సేకరణతో ఈ మ్యూజియం 16 డిసెంబర్ 1951న దివాన్ దేవిడీలో ప్రారంభించబడి, 1968లో మూసీ నది దక్షిణ ఒడ్డున ఉన్న దారుల్‌షిఫాకు తరలించబడింది.',
          ),
        ],
      ),
      _SeedMemory(
        authorLabel: 'Art Reference',
        category: MemoryCategory.artsCraft,
        originalLanguage: AppLanguage.en,
        title: 'The Veiled Rebecca (1863)',
        body:
            'One of the museum’s best-known exhibits is "The Veiled Rebecca", an 1863 marble sculpture by Italian artist Giovanni Maria Benzoni, acquired by the Salar Jung family in Rome.',
        sourceName: 'Wikipedia — The Veiled Rebecca',
        sourceUrl: 'https://en.wikipedia.org/wiki/The_Veiled_Rebecca',
        tags: ['culture'],
      ),
    ],
  ),
  _SeedPlace(
    thenNow: const _SeedThenNow(
      thenImage: 'assets/then/golconda_then.jpg',
      thenYearLabel: '1887',
      thenAuthor: 'Lala Deen Dayal',
      thenLicence: 'CC0',
      thenSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Golcondaf.jpg',
    ),
    place: Place(
      slug: 'golconda-fort',
      nameEn: 'Golconda Fort',
      nameHi: 'गोलकोंडा क़िला',
      nameTe: 'గోల్కొండ కోట',
      shortDescEn:
          'Granite citadel dating back to Kakatiya mud fortifications, later capital of the Qutb Shahi dynasty.',
      shortDescHi:
          'काकतीय काल के मिट्टी के किले से विकसित और बाद में कुतुब शाही वंश की राजधानी रहा ऐतिहासिक ग्रेनाइट दुर्ग।',
      shortDescTe:
          'కాకతీయ కాలం నాటి మట్టి కోట నుండి విస్తరించి, తరువాత కుతుబ్ షాహీ వంశ రాజధానిగా నిలిచిన గ్రానైట్ కోట.',
      areaLabel: 'Western Hyderabad',
      latitude: 17.3833,
      longitude: 78.4011,
      tags: ['historical', 'fun'],
      thenYearLabel: '11th–17th c.',
      thenSourceName: 'Wikipedia — Golconda',
      thenSourceUrl: 'https://en.wikipedia.org/wiki/Golconda',
      photoAssetPath: 'assets/places/golconda.jpg',
      photoAuthor: 'iMahesh',
      photoLicense: 'CC BY-SA 4.0',
      photoSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Golconda_Fort_and_Hyderabad_city.jpg',
      isDemoImage: false,
      isSeeded: true,
    ),
    memories: [
      _SeedMemory(
        authorLabel: 'Archival Note',
        category: MemoryCategory.heritage,
        originalLanguage: AppLanguage.en,
        title: 'From Kakatiya hill fort to Qutb Shahi capital',
        body:
            'Golconda began as a mud fortification under the Kakatiya dynasty between the 11th and 13th centuries. After passing through the Bahmani Sultanate, it was expanded in granite during the 16th and 17th centuries as the capital of the Qutb Shahi dynasty.',
        sourceName: 'Wikipedia — Golconda',
        sourceUrl: 'https://en.wikipedia.org/wiki/Golconda',
        tags: ['historical'],
        translations: [
          _SeedTranslation(
            language: AppLanguage.hi,
            title: 'काकतीय दुर्ग से कुतुब शाही राजधानी तक',
            body:
                'गोलकोंडा की शुरुआत 11वीं से 13वीं सदी के बीच काकतीय वंश के मिट्टी के किले के रूप में हुई थी। बाद में 16वीं–17वीं सदी में कुतुब शाही शासकों ने इसे विशाल ग्रेनाइट किले में बदला।',
          ),
          _SeedTranslation(
            language: AppLanguage.te,
            title: 'కాకతీయ కొండకోట నుండి కుతుబ్ షాహీ రాజధాని వరకు',
            body:
                'గోల్కొండ 11–13వ శతాబ్దాల మధ్య కాకతీయుల మట్టి కోటగా మొదలైంది. తరువాత 16–17వ శతాబ్దాలలో కుతుబ్ షాహీ పాలకులు దీనిని భారీ గ్రానైట్ కోటగా విస్తరించారు.',
          ),
        ],
      ),
      _SeedMemory(
        authorLabel: 'Science & Wonder',
        category: MemoryCategory.localSpot,
        originalLanguage: AppLanguage.en,
        title: 'The acoustic clap at Fateh Darwaza',
        body:
            'Telangana Tourism notes that a hand clap under the entrance dome at Fateh Darwaza can be heard at the Bala Hissar pavilion atop the hill nearly a kilometre away, an acoustic feature designed to alert guards.',
        sourceName: 'Telangana Tourism — Golconda Fort',
        sourceUrl: 'https://en.wikipedia.org/wiki/Golconda',
        tags: ['fun', 'historical'],
        hashtags: ['mystery', 'study'],
      ),
    ],
  ),
  _SeedPlace(
    place: Place(
      slug: 'hussain-sagar-necklace-road',
      nameEn: 'Hussain Sagar & Necklace Road',
      nameHi: 'हुसैन सागर और नेकलेस रोड',
      nameTe: 'హుస్సేన్ సాగర్ & నెక్లెస్ రోడ్',
      shortDescEn:
          'Heart-shaped 1562 lake ringed by Tank Bund and PVNR Marg, with the 1992 monolithic Buddha statue at its centre.',
      shortDescHi:
          '1562 में निर्मित झील, जिसके मध्य 1992 में स्थापित एकाश्म बुद्ध प्रतिमा है और चारों ओर टैंक बंड व पीवीएनआर मार्ग है।',
      shortDescTe:
          '1562లో నిర్మించిన ఈ సరస్సు మధ్యలో 1992లో ఏర్పాటు చేసిన బుద్ధ విగ్రహం మరియు చుట్టూ ట్యాంక్ బండ్, పి.వి.ఎన్.ఆర్ మార్గ్ ఉన్నాయి.',
      areaLabel: 'Central Hyderabad',
      latitude: 17.4239,
      longitude: 78.4738,
      tags: ['nature', 'fun'],
      thenYearLabel: '1562 / 1992',
      thenSourceName: 'Wikipedia — Hussain Sagar',
      thenSourceUrl: 'https://en.wikipedia.org/wiki/Hussain_Sagar',
      photoAssetPath: 'assets/places/hussain_sagar.jpg',
      photoAuthor: 'iMahesh',
      photoLicense: 'CC BY-SA 4.0',
      photoSourceUrl:
          'https://commons.wikimedia.org/wiki/File:Panorama_of_Hussain_Sagar_Lake,_Hyderabad.jpg',
      isDemoImage: false,
      isSeeded: true,
    ),
    memories: [
      _SeedMemory(
        authorLabel: 'Archival Note',
        category: MemoryCategory.nature,
        originalLanguage: AppLanguage.en,
        title: 'Built in 1562, Buddha statue added in 1992',
        body:
            'Hussain Sagar Lake was built in 1562 during the reign of Ibrahim Quli Qutb Shah and named after Sufi saint Hazrat Hussain Shah Wali. In 1992, a monolithic white-granite statue of Gautama Buddha was erected on Gibraltar Rock at the centre of the lake.',
        sourceName: 'Wikipedia — Hussain Sagar',
        sourceUrl: 'https://en.wikipedia.org/wiki/Hussain_Sagar',
        tags: ['nature', 'historical'],
        translations: [
          _SeedTranslation(
            language: AppLanguage.hi,
            title: '1562 में निर्माण, 1992 में बुद्ध प्रतिमा की स्थापना',
            body:
                'हुसैन सागर झील 1562 में इब्राहिम कुली कुतुब शाह के शासनकाल में बनी और सूफी संत हज़रत हुसैन शाह वली के नाम पर जानी जाती है। 1992 में इसके मध्य स्थित जिब्राल्टर रॉक पर बुद्ध की एकाश्म प्रतिमा स्थापित हुई।',
          ),
          _SeedTranslation(
            language: AppLanguage.te,
            title: '1562లో నిర్మాణం, 1992లో బుద్ధ విగ్రహం ఏర్పాటు',
            body:
                'హుస్సేన్ సాగర్ సరస్సు 1562లో ఇబ్రహీం కులీ కుతుబ్ షా కాలంలో నిర్మించబడింది మరియు హజ్రత్ హుస్సేన్ షా వలీ పేరు మీద పిలువబడుతోంది. 1992లో మధ్యలోని శిలపై బుద్ధ విగ్రహం ఏర్పాటు చేయబడింది.',
          ),
        ],
      ),
      _SeedMemory(
        authorLabel: 'City Guide',
        category: MemoryCategory.localSpot,
        originalLanguage: AppLanguage.en,
        title: 'Necklace Road renamed PVNR Marg (2021)',
        body:
            'Running about 5.5 km along Hussain Sagar between Lumbini Park and Sanjeevaiah Park, Necklace Road was officially renamed P. V. Narasimha Rao Marg in May 2021. Together with Tank Bund, its illuminated loop resembles a necklace from above.',
        sourceName: 'Wikipedia — Necklace Road',
        sourceUrl: 'https://en.wikipedia.org/wiki/Necklace_Road',
        tags: ['fun', 'nature'],
      ),
    ],
  ),
  _SeedPlace(
    place: Place(
      slug: 'kbr-national-park',
      nameEn: 'KBR National Park',
      nameHi: 'केबीआर राष्ट्रीय उद्यान',
      nameTe: 'కేబీఆర్ జాతీయ ఉద్యానవనం',
      shortDescEn:
          'Urban green sanctuary covering roughly 390 acres around Jubilee Hills in central Hyderabad.',
      shortDescHi:
          'हैदराबाद के जुबली हिल्स क्षेत्र में लगभग 390 एकड़ में फैला शहरी हरित उद्यान।',
      shortDescTe:
          'హైదరాబాద్ జూబ్లీ హిల్స్ పరిసరాల్లో సుమారు 390 ఎకరాల విస్తీర్ణంలో ఉన్న పట్టణ పచ్చదనం.',
      areaLabel: 'Jubilee Hills, Hyderabad',
      latitude: 17.4206,
      longitude: 78.4193,
      tags: ['nature', 'fun'],
      thenYearLabel: 'National Park',
      thenSourceName: 'Wikipedia — KBR National Park',
      thenSourceUrl:
          'https://en.wikipedia.org/wiki/Kasu_Brahmananda_Reddy_National_Park',
      photoAssetPath: 'assets/places/kbr_park.jpg',
      photoAuthor: 'రహ్మానుద్దీన్',
      photoLicense: 'CC BY-SA 4.0',
      photoSourceUrl:
          'https://commons.wikimedia.org/wiki/File:A_bird%27s_view_of_KBR_Park_entrance.jpg',
      isDemoImage: false,
      isSeeded: true,
    ),
    memories: [
      _SeedMemory(
        authorLabel: 'Nature Archive',
        category: MemoryCategory.nature,
        originalLanguage: AppLanguage.en,
        title: 'A 390-acre urban forest oasis',
        body:
            'Kasu Brahmananda Reddy National Park spans approximately 390 acres (about 1.6 sq km) in Jubilee Hills, preserving dry deciduous forest inside one of India’s fastest-growing cities.',
        sourceName: 'Wikipedia — KBR National Park',
        sourceUrl:
            'https://en.wikipedia.org/wiki/Kasu_Brahmananda_Reddy_National_Park',
        tags: ['nature'],
      ),
    ],
  ),
];
