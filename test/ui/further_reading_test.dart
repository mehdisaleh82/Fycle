import 'package:flutter_test/flutter_test.dart';
import 'package:fycle/domain/calendar_day.dart';
import 'package:fycle/domain/further_reading.dart';
import 'package:fycle/domain/kiosk.dart';
import 'package:fycle/l10n/app_localizations.dart';
import 'package:fycle/ui/guides_screen.dart';
import 'package:fycle/ui/kiosk_screen.dart';
import 'package:fycle/ui/links.dart';
import 'package:material_ui/material_ui.dart';

import 'harness.dart';

/// The sites the app may send her to: public health sites and general
/// media. Never a competitor (CLAUDE.md, rule 8), never a shop.
const allowedHosts = {
  'www.nhs.uk',
  'www.brook.org.uk',
  'www.who.int',
  'www.ameli.fr',
  'www.sante.fr',
  'www.procreation-medicale.fr',
  'questionsexualite.fr',
  'www.slate.fr',
  'www.brut.media',
  'www.parismatch.be',
  'www.rtbf.be',
  'www.lalibre.be',
};

void main() {
  Finder key(String name) => find.byKey(ValueKey(name));

  test('a line that is not a secure address with a title is left out', () {
    final links = parseReadingLinks(
      'Periods|NHS|https://www.nhs.uk/conditions/periods/\n'
      'No address|NHS\n'
      'Not secure|NHS|http://www.nhs.uk/\n'
      '|NHS|https://www.nhs.uk/\n',
    );
    expect(links, hasLength(1));
    expect(links.single.title, 'Periods');
    expect(links.single.source, 'NHS');
    expect(links.single.address.host, 'www.nhs.uk');
    expect(parseReadingLinks(''), isEmpty);
  });

  test('every link goes to a site of the list, in both languages', () {
    for (final code in ['en', 'fr']) {
      final l10n = lookupAppLocalizations(Locale(code));
      var count = 0;
      for (final topic in ReadingTopic.values) {
        for (final link in readingLinks(l10n, topic)) {
          count++;
          expect(
            allowedHosts,
            contains(link.address.host),
            reason: '$code ${topic.name} ${link.address}',
          );
          // Nothing of hers is carried in the address.
          expect(link.address.hasQuery, isFalse, reason: '${link.address}');
        }
      }
      expect(count, greaterThan(8), reason: code);
    }
  });

  testWidgets('a link is handed to the system, nothing more', (tester) async {
    final opened = <Uri>[];
    final before = openLink;
    openLink = (address) async => opened.add(address);
    addTearDown(() => openLink = before);

    final harness = Harness(tester);
    await harness.seed(days: periodFrom(CalendarDay(2026, 2, 28)));
    await harness.pumpApp();
    await openReview(tester);
    await tapVisible(tester, key('open-guides'));

    await tester.scrollUntilVisible(
      key('link-sexuality-2'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tapVisible(tester, key('link-sexuality-2'));
    expect(opened, [Uri.parse('https://www.brook.org.uk/your-life/anal-sex/')]);
  });

  test('the kiosk has a page per language, and nothing of hers in it', () {
    expect(
      kioskAddress(languageCode: 'fr', intimacy: false).path,
      endsWith('/fr/index.html'),
    );
    // One kiosk: with intimacy, the page that holds every topic.
    expect(
      kioskAddress(languageCode: 'fr', intimacy: true).path,
      endsWith('/fr/all.html'),
    );
    // A language the kiosk is not written in gets English.
    expect(
      kioskAddress(languageCode: 'ar', intimacy: false).path,
      endsWith('/en/index.html'),
    );
    // Her country has pages of its own, made of its own media.
    expect(
      kioskAddress(languageCode: 'fr', countryCode: 'BE', intimacy: false).path,
      endsWith('/fr/be/index.html'),
    );
    expect(
      kioskAddress(languageCode: 'en', countryCode: 'GB', intimacy: true).path,
      endsWith('/en/gb/all.html'),
    );
    // A country without pages of its own, or one that does not go with
    // the language, gets the pages of the language.
    expect(
      kioskAddress(languageCode: 'fr', countryCode: 'LU', intimacy: false).path,
      endsWith('/fr/index.html'),
    );
    expect(
      kioskAddress(languageCode: 'fr', countryCode: 'US', intimacy: false).path,
      endsWith('/fr/index.html'),
    );
    for (final intimacy in [true, false]) {
      final address = kioskAddress(languageCode: 'en', intimacy: intimacy);
      expect(address.scheme, 'https');
      expect(address.hasQuery, isFalse);
      expect(address.hasFragment, isFalse);
      expect(isKioskPage(address), isTrue);
    }
  });

  test('the screen of the kiosk loads the kiosk and nothing else', () {
    final page = kioskAddress(languageCode: 'fr', intimacy: true);
    expect(isKioskPage(page), isTrue);
    // An article, a look-alike, an address that carries something.
    for (final other in [
      'https://www.example.org/article',
      'http://${page.host}${page.path}',
      'https://${page.host}/another-site/fr/all.html',
      'https://${page.host}.example.org${page.path}',
      '$page?who=her',
      'https://someone@${page.host}${page.path}',
    ]) {
      expect(isKioskPage(Uri.parse(other)), isFalse, reason: other);
    }
  });

  /// Opens the tab of the kiosk, with a page that loads nothing.
  Future<List<Uri>> openKiosk(
    WidgetTester tester, {
    int? birthYear,
    String locale = 'en',
  }) async {
    final shown = <Uri>[];
    final harness = Harness(tester);
    final before = buildKioskPage;
    buildKioskPage = (address, {required onFailed}) {
      shown.add(address);
      return TextButton(
        key: const ValueKey('fake-page-fails'),
        onPressed: onFailed,
        child: const Text('page'),
      );
    };
    addTearDown(() => buildKioskPage = before);

    await harness.seed(
      days: periodFrom(CalendarDay(2026, 2, 28)),
      birthYear: birthYear,
    );
    await harness.pumpApp(locale: locale);
    // Nothing is loaded before she opens the tab.
    expect(shown, isEmpty);
    await openKioskTab(tester);
    await tester.pumpAndSettle();
    return shown;
  }

  testWidgets('the kiosk is a tab of its own, in her language', (tester) async {
    final opened = <Uri>[];
    final before = openLink;
    openLink = (address) async => opened.add(address);
    addTearDown(() => openLink = before);

    // A phone set to Belgium.
    tester.platformDispatcher.localeTestValue = const Locale('fr', 'BE');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    final shown = await openKiosk(tester, locale: 'fr');

    expect(find.byType(KioskTab), findsOneWidget);
    // The page says by itself how it was made: the app adds no sentence.
    expect(key('kiosk-note'), findsNothing);
    expect(shown.toSet(), {
      kioskAddress(languageCode: 'fr', countryCode: 'BE', intimacy: true),
    });
    expect(shown.first.path, endsWith('/fr/be/all.html'));
    // Nothing is handed to the browser to show it.
    expect(opened, isEmpty);

    // It is no longer among the guides.
    await openReview(tester);
    await tapVisible(tester, key('open-guides'));
    await tester.scrollUntilVisible(
      key('links-fertility'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(key('open-kiosk'), findsNothing);
  });

  testWidgets('the kiosk says so when the page cannot be loaded', (
    tester,
  ) async {
    await openKiosk(tester);
    await tester.tap(key('fake-page-fails'));
    await tester.pumpAndSettle();
    expect(key('kiosk-offline'), findsOneWidget);
    expect(key('fake-page-fails'), findsNothing);

    await tester.tap(key('kiosk-retry'));
    await tester.pumpAndSettle();
    expect(key('kiosk-offline'), findsNothing);
    expect(key('fake-page-fails'), findsOneWidget);
  });

  testWidgets('the kiosk of a minor holds nothing about intimacy', (
    tester,
  ) async {
    final shown = await openKiosk(tester, birthYear: 2011);
    expect(shown.first.path, endsWith('/index.html'));
    expect(shown.toSet(), hasLength(1));
    await openReview(tester);
    await tapVisible(tester, key('open-guides'));
    // Nor the outside pages about sex.
    await tester.scrollUntilVisible(
      key('links-fertility'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(key('links-sexuality'), findsNothing);
  });

  testWidgets('nothing about sex is listed once she turned it off', (
    tester,
  ) async {
    final harness = Harness(tester);
    await harness.seed(days: periodFrom(CalendarDay(2026, 2, 28)));
    await harness.read((store) => store.database.sexLifeVisible = false);
    await harness.pumpApp();
    await openReview(tester);
    await tapVisible(tester, key('open-guides'));

    await tester.scrollUntilVisible(
      key('links-fertility'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(key('links-sexuality'), findsNothing);
    expect(key('links-contraception'), findsNothing);
  });
}
