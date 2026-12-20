import 'package:yaadein_client/yaadein_client.dart';

/// Lightweight UI label strings for EN / HI / TE.
class AppStrings {
  const AppStrings._();

  static String languageShort(AppLanguage lang) {
    switch (lang) {
      case AppLanguage.en:
        return 'EN';
      case AppLanguage.hi:
        return 'हिं';
      case AppLanguage.te:
        return 'తె';
    }
  }

  static String languageName(AppLanguage lang) {
    switch (lang) {
      case AppLanguage.en:
        return 'English';
      case AppLanguage.hi:
        return 'हिन्दी (HI)';
      case AppLanguage.te:
        return 'తెలుగు (TE)';
    }
  }

  static String tagLabel(String tag, AppLanguage lang) {
    switch (tag.toLowerCase()) {
      case 'historical':
        return switch (lang) {
          AppLanguage.en => 'Historical',
          AppLanguage.hi => 'ऐतिहासिक',
          AppLanguage.te => 'చారిత్రక',
        };
      case 'food':
        return switch (lang) {
          AppLanguage.en => 'Food',
          AppLanguage.hi => 'खान-पान',
          AppLanguage.te => 'ఆహారం',
        };
      case 'nature':
        return switch (lang) {
          AppLanguage.en => 'Nature',
          AppLanguage.hi => 'प्रकृति',
          AppLanguage.te => 'ప్రకృతి',
        };
      case 'culture':
        return switch (lang) {
          AppLanguage.en => 'Culture',
          AppLanguage.hi => 'संस्कृति',
          AppLanguage.te => 'సంస్కృతి',
        };
      case 'fun':
        return switch (lang) {
          AppLanguage.en => 'Fun',
          AppLanguage.hi => 'मनोरंजन',
          AppLanguage.te => 'వినోదం',
        };
      default:
        return tag;
    }
  }

  static String categoryLabel(MemoryCategory category) {
    switch (category) {
      case MemoryCategory.heritage:
        return 'Heritage';
      case MemoryCategory.architecture:
        return 'Architecture';
      case MemoryCategory.streetFood:
        return 'Street Food';
      case MemoryCategory.nature:
        return 'Nature';
      case MemoryCategory.tradition:
        return 'Tradition';
      case MemoryCategory.artsCraft:
        return 'Arts & Craft';
      case MemoryCategory.localSpot:
        return 'Local Spot';
    }
  }

  static String permissionLabel(MemoryPermission permission) {
    switch (permission) {
      case MemoryPermission.publicShare:
        return 'Public share';
      case MemoryPermission.attributionOnly:
        return 'Attribution only';
      case MemoryPermission.privateDraft:
        return 'Private draft';
    }
  }

  static String placeName(Place place, AppLanguage lang) {
    switch (lang) {
      case AppLanguage.en:
        return place.nameEn;
      case AppLanguage.hi:
        return place.nameHi;
      case AppLanguage.te:
        return place.nameTe;
    }
  }

  static String placeDesc(Place place, AppLanguage lang) {
    switch (lang) {
      case AppLanguage.en:
        return place.shortDescEn;
      case AppLanguage.hi:
        return place.shortDescHi;
      case AppLanguage.te:
        return place.shortDescTe;
    }
  }

  static String allLabel(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'All',
    AppLanguage.hi => 'सभी',
    AppLanguage.te => 'అన్నీ',
  };

  static String listLabel(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'List',
    AppLanguage.hi => 'सूची',
    AppLanguage.te => 'జాబితా',
  };

  static String mapLabel(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Map',
    AppLanguage.hi => 'मानचित्र',
    AppLanguage.te => 'మ్యాప్',
  };

  static String memoriesHeading(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Sourced Memories',
    AppLanguage.hi => 'स्रोत-सहित यादें',
    AppLanguage.te => 'ఆధారాలతో కూడిన జ్ఞాపకాలు',
  };

  static String storyCount(int count, AppLanguage lang) => switch (lang) {
    AppLanguage.en => count == 1 ? '1 sourced story' : '$count sourced stories',
    AppLanguage.hi => '$count प्रमाणित कहानियाँ',
    AppLanguage.te => '$count ఆధార కథలు',
  };

  static String originalLanguageNotice(AppLanguage originalLang) =>
      'Original · ${languageName(originalLang)}';

  static String translatedLabel(AppLanguage targetLang) =>
      'Translated · ${languageShort(targetLang)}';

  static String navExplore(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Explore',
    AppLanguage.hi => 'खोजें',
    AppLanguage.te => 'అన్వేషించు',
  };

  static String navMyLocation(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'My Location',
    AppLanguage.hi => 'मेरा स्थान',
    AppLanguage.te => 'నా స్థానం',
  };

  static String navPin(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Pin Memory',
    AppLanguage.hi => 'याद जोड़ें',
    AppLanguage.te => 'జ్ఞాపకం పిన్',
  };

  static String navProfile(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Profile',
    AppLanguage.hi => 'प्रोफ़ाइल',
    AppLanguage.te => 'ప్రొఫైల్',
  };

  static String exitTitle(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Exit Yaadein?',
    AppLanguage.hi => 'यादें से बाहर निकलें?',
    AppLanguage.te => 'యాదేన్ నుండి నిష్క్రమించాలా?',
  };

  static String exitBody(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Are you sure you want to close the app?',
    AppLanguage.hi => 'क्या आप वाकई ऐप बंद करना चाहते हैं?',
    AppLanguage.te => 'మీరు ఖచ్చితంగా యాప్‌ను మూసివేయాలనుకుంటున్నారా?',
  };

  static String stayLabel(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Stay',
    AppLanguage.hi => 'रुकें',
    AppLanguage.te => 'ఉండండి',
  };

  static String exitLabel(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Exit',
    AppLanguage.hi => 'बाहर निकलें',
    AppLanguage.te => 'నిష్క్రమించు',
  };

  static String logOutLabel(AppLanguage lang) => switch (lang) {
    AppLanguage.en => 'Log out',
    AppLanguage.hi => 'लॉग आउट',
    AppLanguage.te => 'లాగ్ అవుట్',
  };

  static String famousForPrompt(String tag, AppLanguage lang) {
    final label = tagLabel(tag, lang).toLowerCase();
    return switch (lang) {
      AppLanguage.en => 'This place is famous for $label',
      AppLanguage.hi => 'यह स्थान $label के लिए प्रसिद्ध है',
      AppLanguage.te => 'ఈ ప్రదేశం $label కు ప్రసిద్ధి',
    };
  }
}
