/// The kiosk: a small web site of recent articles from the press, rebuilt
/// every day outside the app, in a repository of its own. The app shows
/// one of its pages in a screen of its own, and nothing else from the web
/// (lib/ui/kiosk_screen.dart). See docs/DECISIONS.md, decisions 169, 175
/// and 186.
library;

const String _kioskRoot = 'https://mehdisaleh82.github.io/fycle-kiosk/';

/// The countries with pages of their own, by language the kiosk is written
/// in. A page of a country lists the media of that country only, however
/// few articles that makes. The same list is in the kiosk, which builds
/// the pages: the two change together.
const Map<String, Set<String>> kioskCountries = {
  'en': {'gb', 'us'},
  'fr': {'be', 'ca', 'ch', 'fr'},
};

/// The page of the kiosk for a language and the country of the phone: the
/// one with every topic, intimacy included, or the general one, which
/// says nothing of sex and links to no page that does.
///
/// A language the kiosk is not written in gets English. A country without
/// pages of its own gets the pages of the language, which mix its media
/// from everywhere.
///
/// Nothing of hers is carried in the address: only the language and the
/// region the phone is set to, as any web page she opens is told.
Uri kioskAddress({
  required String languageCode,
  required bool intimacy,
  String? countryCode,
}) {
  final language = kioskCountries.containsKey(languageCode)
      ? languageCode
      : 'en';
  final country = countryCode?.toLowerCase();
  final folder = kioskCountries[language]!.contains(country)
      ? '$language/$country'
      : language;
  final page = intimacy ? 'all.html' : 'index.html';
  return Uri.parse('$_kioskRoot$folder/$page');
}

/// Whether an address is a page of the kiosk itself: the only thing the
/// screen of the kiosk loads. Anything else goes to the browser of the
/// phone.
bool isKioskPage(Uri address) =>
    address.scheme == 'https' &&
    !address.hasQuery &&
    address.userInfo.isEmpty &&
    address.toString().startsWith(_kioskRoot);
