import 'package:material_ui/material_ui.dart';

enum AppLanguage {
  en,
  ta,
  hi,
}

extension AppLanguageX on AppLanguage {
  String get code => switch (this) {
        AppLanguage.en => 'EN',
        AppLanguage.ta => 'தமிழ்',
        AppLanguage.hi => 'हिन्दी',
      };

  String get displayName => switch (this) {
        AppLanguage.en => 'English',
        AppLanguage.ta => 'தமிழ் (Tamil)',
        AppLanguage.hi => 'हिन्दी (Hindi)',
      };
}

/// Consistent English, Tamil, and Hindi localization provider for Scamora.
class AppLocalizations extends ChangeNotifier {
  AppLocalizations._();

  static final AppLocalizations instance = AppLocalizations._();

  AppLanguage _language = AppLanguage.en;

  AppLanguage get language => _language;

  void setLanguage(AppLanguage language) {
    if (_language != language) {
      _language = language;
      notifyListeners();
    }
  }

  static const Map<AppLanguage, Map<String, String>> _strings = {
    AppLanguage.en: {
      'welcomePrefix': 'Welcome',
      'dashboardSubtitle':
          'Stay informed with structured legal awareness, rights, and scam defense.',
      'searchHint': 'Search scams, rights, or resources...',
      'statsTitle': 'Scam Awareness Statistics',
      'categoriesTitle': 'Category Shortcuts',
      'matchingResources': 'Matching Educational Resources',
      'dailyTipTitle': 'Daily Safety Tip',
      'emergencyHelp': 'Emergency Help',
      'resourcesTitle': 'Safety Resources',
      'resourcesHubTitle': 'Trusted Safety Hub',
      'resourcesHubSubtitle':
          'Verified cybersecurity awareness portals, reporting channels, and safety guidelines.',
      'resourcesSearchHint': 'Search awareness portals, links, or guidelines...',
      'noMatches': 'No matching results found.',
    },
    AppLanguage.ta: {
      'welcomePrefix': 'வணக்கம்',
      'dashboardSubtitle':
          'சட்ட விழிப்புணர்வு, உரிமைகள் மற்றும் மோசடி தடுப்பு தகவல்களை அறிந்து கொள்ளுங்கள்.',
      'searchHint': 'மோசடிகள், உரிமைகள் அல்லது வளங்களைத் தேடுங்கள்...',
      'statsTitle': 'மோசடி விழிப்புணர்வு புள்ளிவிவரங்கள்',
      'categoriesTitle': 'வகை குறுக்குவழிகள்',
      'matchingResources': 'பொருந்தும் கல்வி வளங்கள்',
      'dailyTipTitle': 'தினசரி பாதுகாப்பு குறிப்பு',
      'emergencyHelp': 'அவசர உதவி',
      'resourcesTitle': 'பாதுகாப்பு வளங்கள்',
      'resourcesHubTitle': 'நம்பகமான பாதுகாப்பு மையம்',
      'resourcesHubSubtitle':
          'சரிபார்க்கப்பட்ட இணைய பாதுகாப்பு விழிப்புணர்வு தளங்கள் மற்றும் வழிகாட்டிகள்.',
      'resourcesSearchHint':
          'விழிப்புணர்வு தளங்கள், இணைப்புகள் அல்லது வழிகாட்டிகளைத் தேடுங்கள்...',
      'noMatches': 'பொருந்தும் முடிவுகள் எதுவும் இல்லை.',
    },
    AppLanguage.hi: {
      'welcomePrefix': 'स्वागत है',
      'dashboardSubtitle':
          'कानूनी जागरूकता, अधिकारों और घोटाला सुरक्षा से अपडेट रहें।',
      'searchHint': 'घोटाले, अधिकार या संसाधन खोजें...',
      'statsTitle': 'घोटाला जागरूकता आँकड़े',
      'categoriesTitle': 'श्रेणी शॉर्टकट',
      'matchingResources': 'मिलते-जुलते शैक्षिक संसाधन',
      'dailyTipTitle': 'दैनिक सुरक्षा सुझाव',
      'emergencyHelp': 'आपातकालीन सहायता',
      'resourcesTitle': 'सुरक्षा संसाधन',
      'resourcesHubTitle': 'विश्वसनीय सुरक्षा केंद्र',
      'resourcesHubSubtitle':
          'सत्यापित साइबर सुरक्षा जागरूकता पोर्टल, रिपोर्टिंग चैनल और दिशानिर्देश।',
      'resourcesSearchHint': 'जागरूकता पोर्टल, लिंक या दिशानिर्देश खोजें...',
      'noMatches': 'कोई मेल खाने वाला परिणाम नहीं मिला।',
    },
  };

  String text(String key) {
    return _strings[_language]?[key] ?? _strings[AppLanguage.en]![key] ?? key;
  }

  @visibleForTesting
  void reset() {
    _language = AppLanguage.en;
    notifyListeners();
  }
}
