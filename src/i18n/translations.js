/**
 * Scamora Multilingual Translation Structure (English, Tamil, Hindi)
 */

export const SUPPORTED_LANGUAGES = {
  en: 'English',
  ta: 'தமிழ்',
  hi: 'हिन्दी',
};

export const translations = {
  en: {
    appName: 'SCAMORA',
    tagline: 'Stay Alert. Stay Safe. Stop Scams.',
    welcomePrefix: 'Welcome',
    searchPlaceholder: 'Search scams, rights, or resources...',
    statsTitle: 'Scam Awareness Statistics',
    categoriesTitle: 'Category Shortcuts',
    dailyTipTitle: 'Daily Safety Tip',
    emergencyHelp: 'Emergency Help',
    resourcesTitle: 'Safety Resources',
    resourcesSearchPlaceholder: 'Search awareness portals, links, or guidelines...',
    noResults: 'No matching results found.',
  },
  ta: {
    appName: 'SCAMORA',
    tagline: 'விழிப்புடன் இருங்கள். பாதுகாப்பாக இருங்கள். மோசடிகளை தடுக்கவும்.',
    welcomePrefix: 'வணக்கம்',
    searchPlaceholder: 'மோசடிகள், உரிமைகள் அல்லது வளங்களைத் தேடுங்கள்...',
    statsTitle: 'மோசடி விழிப்புணர்வு புள்ளிவிவரங்கள்',
    categoriesTitle: 'வகை குறுக்குவழிகள்',
    dailyTipTitle: 'தினசரி பாதுகாப்பு குறிப்பு',
    emergencyHelp: 'அவசர உதவி',
    resourcesTitle: 'பாதுகாப்பு வளங்கள்',
    resourcesSearchPlaceholder: 'விழிப்புணர்வு தளங்கள், இணைப்புகள் அல்லது வழிகாட்டிகளைத் தேடுங்கள்...',
    noResults: 'பொருந்தும் முடிவுகள் எதுவும் இல்லை.',
  },
  hi: {
    appName: 'SCAMORA',
    tagline: 'सतर्क रहें। सुरक्षित रहें। घोटालों को रोकें।',
    welcomePrefix: 'स्वागत है',
    searchPlaceholder: 'घोटाले, अधिकार या संसाधन खोजें...',
    statsTitle: 'घोटाला जागरूकता आँकड़े',
    categoriesTitle: 'श्रेणी शॉर्टकट',
    dailyTipTitle: 'दैनिक सुरक्षा सुझाव',
    emergencyHelp: 'आपातकालीन सहायता',
    resourcesTitle: 'सुरक्षा संसाधन',
    resourcesSearchPlaceholder: 'जागरूकता पोर्टल, लिंक या दिशानिर्देश खोजें...',
    noResults: 'कोई मेल खाने वाला परिणाम नहीं मिला।',
  },
};

export function translate(language, key) {
  const table = translations[language] || translations.en;
  return table[key] || translations.en[key] || key;
}

export default translations;
