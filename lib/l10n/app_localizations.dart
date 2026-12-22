import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// Name of the app, shown in the title bar.
  ///
  /// In en, this message translates to:
  /// **'Fycle'**
  String get appTitle;

  /// Mandatory notice, shown at first launch, on the home screen and in the settings.
  ///
  /// In en, this message translates to:
  /// **'Fycle informs. Not medical advice, not contraception.'**
  String get disclaimer;

  /// No description provided for @privacyLine.
  ///
  /// In en, this message translates to:
  /// **'No account. Nothing leaves this phone.'**
  String get privacyLine;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Nothing was changed.'**
  String get errorGeneric;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show the password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide the password'**
  String get hidePassword;

  /// Read by the screen reader while the local database opens.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get openingLabel;

  /// No description provided for @unreadableTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data cannot be read'**
  String get unreadableTitle;

  /// No description provided for @unreadableBody.
  ///
  /// In en, this message translates to:
  /// **'This phone holds Fycle data, but the key that protects it is missing. This happens when a phone is restored from a backup: the key never leaves the original phone. This data cannot be recovered.'**
  String get unreadableBody;

  /// No description provided for @unreadableStartFresh.
  ///
  /// In en, this message translates to:
  /// **'Start fresh'**
  String get unreadableStartFresh;

  /// No description provided for @unreadableRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore from a backup file'**
  String get unreadableRestore;

  /// No description provided for @unreadableConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Erase the unreadable data?'**
  String get unreadableConfirmTitle;

  /// No description provided for @unreadableConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The unreadable data will be erased from this phone. This cannot be undone.'**
  String get unreadableConfirmBody;

  /// No description provided for @erase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get erase;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Fycle'**
  String get onboardingTitle;

  /// No description provided for @onboardingLastPeriodQuestion.
  ///
  /// In en, this message translates to:
  /// **'When did your last period start?'**
  String get onboardingLastPeriodQuestion;

  /// No description provided for @onboardingCycleLengthQuestion.
  ///
  /// In en, this message translates to:
  /// **'How long is your cycle usually?'**
  String get onboardingCycleLengthQuestion;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get onboardingStart;

  /// No description provided for @onboardingRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore my backup'**
  String get onboardingRestore;

  /// No description provided for @cycleLengthFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Days (optional)'**
  String get cycleLengthFieldLabel;

  /// No description provided for @cycleLengthHelper.
  ///
  /// In en, this message translates to:
  /// **'From the first day of one period to the first day of the next. Leave empty if you don\'t know.'**
  String get cycleLengthHelper;

  /// No description provided for @cycleLengthError.
  ///
  /// In en, this message translates to:
  /// **'Enter a number between {min} and {max}.'**
  String cycleLengthError(int min, int max);

  /// No description provided for @homeLogToday.
  ///
  /// In en, this message translates to:
  /// **'Log today'**
  String get homeLogToday;

  /// Title of the card of the home screen where one tap on an intensity logs today's period.
  ///
  /// In en, this message translates to:
  /// **'Period today'**
  String get todayCardTitle;

  /// No description provided for @todayCardHint.
  ///
  /// In en, this message translates to:
  /// **'One tap saves. Tap again to undo.'**
  String get todayCardHint;

  /// Discreet count of consecutive days with an entry. A plain fact: no praise, no reward.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Logged 1 day in a row} other{Logged {days} days in a row}}'**
  String loggingStreak(int days);

  /// No description provided for @settingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTooltip;

  /// No description provided for @statusNoDataTitle.
  ///
  /// In en, this message translates to:
  /// **'No estimate yet'**
  String get statusNoDataTitle;

  /// No description provided for @statusNoDataBody.
  ///
  /// In en, this message translates to:
  /// **'Log the first day of your period to get an estimate.'**
  String get statusNoDataBody;

  /// No description provided for @statusOngoing.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of your period'**
  String statusOngoing(int day);

  /// Always a range of dates, never a single date.
  ///
  /// In en, this message translates to:
  /// **'Next period expected between {start} and {end}'**
  String statusNextRange(String start, String end);

  /// Always a range of dates, never a single date.
  ///
  /// In en, this message translates to:
  /// **'Period expected between {start} and {end}'**
  String statusExpectedRange(String start, String end);

  /// No description provided for @statusExpectedIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{This range starts tomorrow.} other{This range starts in {days} days.}}'**
  String statusExpectedIn(int days);

  /// No description provided for @statusDue.
  ///
  /// In en, this message translates to:
  /// **'Today is within this range.'**
  String get statusDue;

  /// No description provided for @statusLate.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day past this range.} other{{days} days past this range.}}'**
  String statusLate(int days);

  /// No description provided for @statusLateNote.
  ///
  /// In en, this message translates to:
  /// **'Cycles vary from one month to the next. This is only an estimate.'**
  String get statusLateNote;

  /// No description provided for @statusOutdatedTitle.
  ///
  /// In en, this message translates to:
  /// **'No recent entry'**
  String get statusOutdatedTitle;

  /// No description provided for @statusOutdatedBody.
  ///
  /// In en, this message translates to:
  /// **'Log your period to get a new estimate.'**
  String get statusOutdatedBody;

  /// No description provided for @estimateBasisCycles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Estimate based on your last cycle.} other{Estimate based on your last {count} cycles.}}'**
  String estimateBasisCycles(int count);

  /// No description provided for @estimateBasisDeclared.
  ///
  /// In en, this message translates to:
  /// **'Estimate based on the usual length you gave ({days} days). It will adjust as you log.'**
  String estimateBasisDeclared(int days);

  /// No description provided for @estimateBasisDefault.
  ///
  /// In en, this message translates to:
  /// **'Estimate based on a cycle of {days} days. It will adjust as you log.'**
  String estimateBasisDefault(int days);

  /// No description provided for @confidenceLow.
  ///
  /// In en, this message translates to:
  /// **'Confidence: low'**
  String get confidenceLow;

  /// No description provided for @confidenceMedium.
  ///
  /// In en, this message translates to:
  /// **'Confidence: medium'**
  String get confidenceMedium;

  /// No description provided for @confidenceHigh.
  ///
  /// In en, this message translates to:
  /// **'Confidence: high'**
  String get confidenceHigh;

  /// No description provided for @calendarPreviousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get calendarPreviousMonth;

  /// No description provided for @calendarNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get calendarNextMonth;

  /// No description provided for @legendPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get legendPeriod;

  /// No description provided for @legendExpected.
  ///
  /// In en, this message translates to:
  /// **'Expected period (estimate)'**
  String get legendExpected;

  /// No description provided for @legendEntry.
  ///
  /// In en, this message translates to:
  /// **'Other entry'**
  String get legendEntry;

  /// No description provided for @calendarDayToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get calendarDayToday;

  /// No description provided for @calendarDayPeriod.
  ///
  /// In en, this message translates to:
  /// **'period logged'**
  String get calendarDayPeriod;

  /// No description provided for @calendarDaySpotting.
  ///
  /// In en, this message translates to:
  /// **'spotting logged'**
  String get calendarDaySpotting;

  /// No description provided for @calendarDayExpected.
  ///
  /// In en, this message translates to:
  /// **'period expected, estimate'**
  String get calendarDayExpected;

  /// No description provided for @calendarDayEntry.
  ///
  /// In en, this message translates to:
  /// **'entry logged'**
  String get calendarDayEntry;

  /// No description provided for @dayFlowTitle.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get dayFlowTitle;

  /// No description provided for @dayPainTitle.
  ///
  /// In en, this message translates to:
  /// **'Pain'**
  String get dayPainTitle;

  /// No description provided for @dayMoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get dayMoodTitle;

  /// No description provided for @daySymptomsTitle.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get daySymptomsTitle;

  /// No description provided for @daySleepTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get daySleepTitle;

  /// No description provided for @dayLibidoTitle.
  ///
  /// In en, this message translates to:
  /// **'Libido'**
  String get dayLibidoTitle;

  /// No description provided for @sleepPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get sleepPoor;

  /// No description provided for @sleepFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get sleepFair;

  /// No description provided for @sleepGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get sleepGood;

  /// No description provided for @libidoLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get libidoLow;

  /// No description provided for @libidoMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get libidoMedium;

  /// No description provided for @libidoHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get libidoHigh;

  /// No description provided for @dayNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get dayNoteLabel;

  /// No description provided for @dayNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Anything you want to remember'**
  String get dayNoteHint;

  /// No description provided for @daySavedHint.
  ///
  /// In en, this message translates to:
  /// **'Saved automatically, on this phone only.'**
  String get daySavedHint;

  /// No description provided for @flowSpotting.
  ///
  /// In en, this message translates to:
  /// **'Spotting'**
  String get flowSpotting;

  /// No description provided for @flowLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get flowLight;

  /// No description provided for @flowMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get flowMedium;

  /// No description provided for @flowHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy'**
  String get flowHeavy;

  /// No description provided for @painNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get painNone;

  /// No description provided for @painMild.
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get painMild;

  /// No description provided for @painModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get painModerate;

  /// No description provided for @painSevere.
  ///
  /// In en, this message translates to:
  /// **'Severe'**
  String get painSevere;

  /// No description provided for @moodHappy.
  ///
  /// In en, this message translates to:
  /// **'Happy'**
  String get moodHappy;

  /// No description provided for @moodCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get moodCalm;

  /// No description provided for @moodSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get moodSad;

  /// No description provided for @moodAnxious.
  ///
  /// In en, this message translates to:
  /// **'Anxious'**
  String get moodAnxious;

  /// No description provided for @moodIrritable.
  ///
  /// In en, this message translates to:
  /// **'Irritable'**
  String get moodIrritable;

  /// No description provided for @symptomCramps.
  ///
  /// In en, this message translates to:
  /// **'Cramps'**
  String get symptomCramps;

  /// No description provided for @symptomHeadache.
  ///
  /// In en, this message translates to:
  /// **'Headache'**
  String get symptomHeadache;

  /// No description provided for @symptomBackPain.
  ///
  /// In en, this message translates to:
  /// **'Back pain'**
  String get symptomBackPain;

  /// No description provided for @symptomBreastTenderness.
  ///
  /// In en, this message translates to:
  /// **'Breast tenderness'**
  String get symptomBreastTenderness;

  /// No description provided for @symptomBloating.
  ///
  /// In en, this message translates to:
  /// **'Bloating'**
  String get symptomBloating;

  /// No description provided for @symptomNausea.
  ///
  /// In en, this message translates to:
  /// **'Nausea'**
  String get symptomNausea;

  /// No description provided for @symptomFatigue.
  ///
  /// In en, this message translates to:
  /// **'Fatigue'**
  String get symptomFatigue;

  /// No description provided for @symptomAcne.
  ///
  /// In en, this message translates to:
  /// **'Acne'**
  String get symptomAcne;

  /// No description provided for @symptomCravings.
  ///
  /// In en, this message translates to:
  /// **'Cravings'**
  String get symptomCravings;

  /// No description provided for @symptomInsomnia.
  ///
  /// In en, this message translates to:
  /// **'Insomnia'**
  String get symptomInsomnia;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsCycleSection.
  ///
  /// In en, this message translates to:
  /// **'Cycle'**
  String get settingsCycleSection;

  /// No description provided for @settingsCycleLength.
  ///
  /// In en, this message translates to:
  /// **'Usual cycle length'**
  String get settingsCycleLength;

  /// No description provided for @settingsCycleLengthValue.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String settingsCycleLengthValue(int days);

  /// No description provided for @settingsCycleLengthUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get settingsCycleLengthUnknown;

  /// No description provided for @settingsDataSection.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get settingsDataSection;

  /// No description provided for @settingsExport.
  ///
  /// In en, this message translates to:
  /// **'Save a protected backup'**
  String get settingsExport;

  /// No description provided for @settingsExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A file protected by a password, to keep wherever you want.'**
  String get settingsExportSubtitle;

  /// No description provided for @settingsImport.
  ///
  /// In en, this message translates to:
  /// **'Restore a backup'**
  String get settingsImport;

  /// No description provided for @settingsImportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Replaces everything in Fycle on this phone.'**
  String get settingsImportSubtitle;

  /// No description provided for @settingsCsv.
  ///
  /// In en, this message translates to:
  /// **'Export as a spreadsheet (CSV)'**
  String get settingsCsv;

  /// No description provided for @settingsCsvSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A readable file, without a password.'**
  String get settingsCsvSubtitle;

  /// No description provided for @settingsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get settingsDelete;

  /// No description provided for @settingsDeleteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Erases all your data from this phone.'**
  String get settingsDeleteSubtitle;

  /// No description provided for @settingsAboutSection.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAboutSection;

  /// No description provided for @exportTitle.
  ///
  /// In en, this message translates to:
  /// **'Protected backup'**
  String get exportTitle;

  /// No description provided for @exportWarning.
  ///
  /// In en, this message translates to:
  /// **'If you forget this password, nobody can open the file, ever. There is no way to recover it. Write the password down somewhere safe.'**
  String get exportWarning;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat the password'**
  String get passwordConfirmLabel;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'At least {min} characters.'**
  String passwordTooShort(int min);

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two passwords are different.'**
  String get passwordMismatch;

  /// No description provided for @exportAction.
  ///
  /// In en, this message translates to:
  /// **'Create the file'**
  String get exportAction;

  /// No description provided for @exportDone.
  ///
  /// In en, this message translates to:
  /// **'Backup saved.'**
  String get exportDone;

  /// No description provided for @importReplaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace everything?'**
  String get importReplaceTitle;

  /// No description provided for @importReplaceBody.
  ///
  /// In en, this message translates to:
  /// **'Restoring a backup replaces everything currently in Fycle on this phone.'**
  String get importReplaceBody;

  /// No description provided for @importReplaceAction.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get importReplaceAction;

  /// No description provided for @importPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Password of the backup'**
  String get importPasswordTitle;

  /// No description provided for @importAction.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get importAction;

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'Backup restored.'**
  String get importDone;

  /// No description provided for @importErrorNotBackup.
  ///
  /// In en, this message translates to:
  /// **'This file is not a Fycle backup. Nothing was changed.'**
  String get importErrorNotBackup;

  /// No description provided for @importErrorVersion.
  ///
  /// In en, this message translates to:
  /// **'This backup comes from a newer version of Fycle. Update the app and try again.'**
  String get importErrorVersion;

  /// No description provided for @importErrorWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong password, or damaged file. Nothing was changed.'**
  String get importErrorWrong;

  /// No description provided for @csvWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Unprotected file'**
  String get csvWarningTitle;

  /// No description provided for @csvWarningBody.
  ///
  /// In en, this message translates to:
  /// **'This file is not protected: anyone who gets it can read it. Keep it in a place you trust.'**
  String get csvWarningBody;

  /// No description provided for @csvAction.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get csvAction;

  /// No description provided for @csvDone.
  ///
  /// In en, this message translates to:
  /// **'File saved.'**
  String get csvDone;

  /// No description provided for @csvDateHeader.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get csvDateHeader;

  /// No description provided for @deleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get deleteTitle;

  /// No description provided for @deleteBody.
  ///
  /// In en, this message translates to:
  /// **'All your data will be erased from this phone, permanently. To keep a copy, save a backup first.'**
  String get deleteBody;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get deleteAction;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @settingsRemindersSection.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsRemindersSection;

  /// No description provided for @reminderPeriodTitle.
  ///
  /// In en, this message translates to:
  /// **'Period approaching'**
  String get reminderPeriodTitle;

  /// No description provided for @reminderPeriodSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One notification a few days before the estimated range.'**
  String get reminderPeriodSubtitle;

  /// No description provided for @reminderDaysBeforeTitle.
  ///
  /// In en, this message translates to:
  /// **'How long before'**
  String get reminderDaysBeforeTitle;

  /// No description provided for @reminderDaysBefore.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day before} other{{days} days before}}'**
  String reminderDaysBefore(int days);

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get reminderTime;

  /// No description provided for @reminderDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily entry reminder'**
  String get reminderDailyTitle;

  /// No description provided for @reminderDailySubtitle.
  ///
  /// In en, this message translates to:
  /// **'One notification a day, skipped when the day is already logged.'**
  String get reminderDailySubtitle;

  /// No description provided for @reminderDailyAgainTitle.
  ///
  /// In en, this message translates to:
  /// **'Second reminder'**
  String get reminderDailyAgainTitle;

  /// No description provided for @reminderDailyAgainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'At {time}, only if the day is still not logged.'**
  String reminderDailyAgainSubtitle(String time);

  /// No description provided for @reminderDailyAgainTooLate.
  ///
  /// In en, this message translates to:
  /// **'Your reminder is too late in the evening for a second one the same day.'**
  String get reminderDailyAgainTooLate;

  /// No description provided for @notificationDailyAgainBody.
  ///
  /// In en, this message translates to:
  /// **'Your day, in a few seconds?'**
  String get notificationDailyAgainBody;

  /// No description provided for @reminderDiscreetNote.
  ///
  /// In en, this message translates to:
  /// **'Notifications stay discreet: they never mention your cycle. They are scheduled on this phone, without any server.'**
  String get reminderDiscreetNote;

  /// No description provided for @reminderPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off'**
  String get reminderPermissionTitle;

  /// No description provided for @reminderPermissionBody.
  ///
  /// In en, this message translates to:
  /// **'Fycle is not allowed to show notifications. You can allow them in the settings of your phone, then turn this reminder on.'**
  String get reminderPermissionBody;

  /// Text of a notification, visible on the lock screen. Must stay neutral: no mention of periods, cycles or health.
  ///
  /// In en, this message translates to:
  /// **'A look at your calendar?'**
  String get notificationPeriodBody;

  /// Text of a notification, visible on the lock screen. Must stay neutral: no mention of periods, cycles or health.
  ///
  /// In en, this message translates to:
  /// **'A moment to note your day?'**
  String get notificationDailyBody;

  /// No description provided for @notificationChannelName.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get notificationChannelName;

  /// No description provided for @settingsPrivacySection.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacySection;

  /// No description provided for @lockTitle.
  ///
  /// In en, this message translates to:
  /// **'Lock Fycle'**
  String get lockTitle;

  /// No description provided for @lockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Face ID, fingerprint or passcode, each time it opens.'**
  String get lockSubtitle;

  /// No description provided for @lockUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'No passcode on this phone'**
  String get lockUnavailableTitle;

  /// No description provided for @lockUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Fycle relies on the lock of your phone. Set a passcode in the settings of your phone first.'**
  String get lockUnavailableBody;

  /// Sentence shown in the Face ID / fingerprint / passcode prompt of the system.
  ///
  /// In en, this message translates to:
  /// **'Unlock Fycle'**
  String get lockReason;

  /// No description provided for @lockScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Fycle is locked'**
  String get lockScreenTitle;

  /// No description provided for @lockScreenUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get lockScreenUnlock;

  /// No description provided for @settingsAppearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearanceSection;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsAppearance;

  /// No description provided for @appearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appearanceLight;

  /// No description provided for @appearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceDark;

  /// No description provided for @appearanceSystem.
  ///
  /// In en, this message translates to:
  /// **'Same as the phone'**
  String get appearanceSystem;

  /// No description provided for @insightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get insightsTitle;

  /// No description provided for @insightsCyclesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cycles'**
  String get insightsCyclesTitle;

  /// No description provided for @insightsAverageCycle.
  ///
  /// In en, this message translates to:
  /// **'Average cycle: {days} days'**
  String insightsAverageCycle(String days);

  /// No description provided for @insightsAveragePeriod.
  ///
  /// In en, this message translates to:
  /// **'Average period: {days} days'**
  String insightsAveragePeriod(String days);

  /// No description provided for @insightsAverageBasis.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Counted on your last complete cycle.} other{Counted on your last {count} complete cycles.}}'**
  String insightsAverageBasis(int count);

  /// No description provided for @insightsNoCycleYet.
  ///
  /// In en, this message translates to:
  /// **'Averages appear once a second period is logged.'**
  String get insightsNoCycleYet;

  /// No description provided for @insightsTrendsTitle.
  ///
  /// In en, this message translates to:
  /// **'What comes back'**
  String get insightsTrendsTitle;

  /// No description provided for @insightsTrendsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show yet. A line appears here when the same thing is logged at the same moment in at least two complete cycles.'**
  String get insightsTrendsEmpty;

  /// No description provided for @insightsTrendsNote.
  ///
  /// In en, this message translates to:
  /// **'These lines count what you logged. They are observations, not a medical interpretation.'**
  String get insightsTrendsNote;

  /// No description provided for @trendDuringPeriod.
  ///
  /// In en, this message translates to:
  /// **'During your period, in {count} of your last {total} cycles'**
  String trendDuringPeriod(int count, int total);

  /// No description provided for @trendBeforePeriod.
  ///
  /// In en, this message translates to:
  /// **'In the week before your period, in {count} of your last {total} cycles'**
  String trendBeforePeriod(int count, int total);

  /// No description provided for @trendRest.
  ///
  /// In en, this message translates to:
  /// **'In the rest of the cycle, in {count} of your last {total} cycles'**
  String trendRest(int count, int total);

  /// No description provided for @signWithKind.
  ///
  /// In en, this message translates to:
  /// **'{kind}: {value}'**
  String signWithKind(String kind, String value);

  /// No description provided for @insightsHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get insightsHistoryTitle;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No period logged yet.'**
  String get historyEmpty;

  /// No description provided for @historyCycleRange.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String historyCycleRange(String start, String end);

  /// No description provided for @historyCycleDetail.
  ///
  /// In en, this message translates to:
  /// **'{period, plural, =1{{days} days · period of 1 day} other{{days} days · period of {period} days}}'**
  String historyCycleDetail(int days, int period);

  /// No description provided for @historyCurrent.
  ///
  /// In en, this message translates to:
  /// **'In progress since {start}'**
  String historyCurrent(String start);

  /// No description provided for @historyUnusual.
  ///
  /// In en, this message translates to:
  /// **'Unusual length, left out of the averages.'**
  String get historyUnusual;

  /// No description provided for @summaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your last cycle'**
  String get summaryTitle;

  /// No description provided for @summaryLength.
  ///
  /// In en, this message translates to:
  /// **'It lasted {days} days.'**
  String summaryLength(int days);

  /// No description provided for @summaryLonger.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day longer than your cycles before.} other{{days} days longer than your cycles before.}}'**
  String summaryLonger(int days);

  /// No description provided for @summaryShorter.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day shorter than your cycles before.} other{{days} days shorter than your cycles before.}}'**
  String summaryShorter(int days);

  /// No description provided for @summarySame.
  ///
  /// In en, this message translates to:
  /// **'The same as your cycles before.'**
  String get summarySame;

  /// No description provided for @summaryMostLogged.
  ///
  /// In en, this message translates to:
  /// **'Logged most: {symptoms}.'**
  String summaryMostLogged(String symptoms);

  /// No description provided for @listSeparator.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get listSeparator;

  /// No description provided for @summarySeeTrends.
  ///
  /// In en, this message translates to:
  /// **'See trends'**
  String get summarySeeTrends;

  /// No description provided for @summaryClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get summaryClose;

  /// No description provided for @fertilitySettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Ovulation estimate'**
  String get fertilitySettingTitle;

  /// No description provided for @fertilitySettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shows an estimated fertile window on the home screen and in the calendar.'**
  String get fertilitySettingSubtitle;

  /// No description provided for @fertilityWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'An estimate, nothing more'**
  String get fertilityWarningTitle;

  /// Medical wording: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'This estimate is calculated from the dates of your periods only. It is not a method of contraception and not a diagnosis. It cannot tell which days are without risk: ovulation may fall outside the days shown.'**
  String get fertilityWarning;

  /// No description provided for @fertilityTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get fertilityTurnOn;

  /// No description provided for @fertilityCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated fertile window'**
  String get fertilityCardTitle;

  /// No description provided for @fertilityWindowRange.
  ///
  /// In en, this message translates to:
  /// **'Between {start} and {end}'**
  String fertilityWindowRange(String start, String end);

  /// No description provided for @fertilityOvulationRange.
  ///
  /// In en, this message translates to:
  /// **'Ovulation estimated between {start} and {end}'**
  String fertilityOvulationRange(String start, String end);

  /// No description provided for @fertilityLowConfidence.
  ///
  /// In en, this message translates to:
  /// **'Your cycles vary a lot: this estimate is not reliable.'**
  String get fertilityLowConfidence;

  /// No description provided for @fertilityNotEnough.
  ///
  /// In en, this message translates to:
  /// **'The estimate appears once two complete cycles are logged.'**
  String get fertilityNotEnough;

  /// No description provided for @fertilityHow.
  ///
  /// In en, this message translates to:
  /// **'How it is calculated'**
  String get fertilityHow;

  /// Medical wording: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'Fycle starts from the estimate of your next period and counts back about 13 days, with 3 days of margin on each side, to place ovulation. The window covers the 5 days before and the day after. Cycles differ from one person to another and from one month to the next: these are averages, not measurements of your body.'**
  String get fertilityHowBody;

  /// No description provided for @legendFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile window (estimate)'**
  String get legendFertile;

  /// No description provided for @calendarDayFertile.
  ///
  /// In en, this message translates to:
  /// **'fertile window, estimate'**
  String get calendarDayFertile;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get tabCalendar;

  /// No description provided for @tabReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get tabReview;

  /// No description provided for @homeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get homeTooltip;

  /// No description provided for @cycleDayCaption.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get cycleDayCaption;

  /// No description provided for @cycleDaySemantics.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of your cycle'**
  String cycleDaySemantics(int day);

  /// No description provided for @countdownRange.
  ///
  /// In en, this message translates to:
  /// **'Period in {min} to {max} days'**
  String countdownRange(int min, int max);

  /// No description provided for @countdownDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Period expected from today} =1{Period expected from tomorrow} other{Period in {days} days}}'**
  String countdownDays(int days);

  /// No description provided for @countdownDue.
  ///
  /// In en, this message translates to:
  /// **'Period expected around now'**
  String get countdownDue;

  /// No description provided for @figuresTitle.
  ///
  /// In en, this message translates to:
  /// **'Your figures'**
  String get figuresTitle;

  /// No description provided for @figureCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle'**
  String get figureCycle;

  /// No description provided for @figurePeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get figurePeriod;

  /// No description provided for @figureLogged.
  ///
  /// In en, this message translates to:
  /// **'Days logged'**
  String get figureLogged;

  /// No description provided for @figureDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day} other{{days} days}}'**
  String figureDays(int days);

  /// No description provided for @figureUnknown.
  ///
  /// In en, this message translates to:
  /// **'–'**
  String get figureUnknown;

  /// No description provided for @sourceLogged.
  ///
  /// In en, this message translates to:
  /// **'from your entries'**
  String get sourceLogged;

  /// No description provided for @sourceDeclared.
  ///
  /// In en, this message translates to:
  /// **'as you indicated'**
  String get sourceDeclared;

  /// No description provided for @sourceAssumed.
  ///
  /// In en, this message translates to:
  /// **'estimate for now'**
  String get sourceAssumed;

  /// No description provided for @sourceCurrent.
  ///
  /// In en, this message translates to:
  /// **'so far'**
  String get sourceCurrent;

  /// No description provided for @sourceCycles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no complete cycle yet} =1{1 complete cycle} other{{count} complete cycles}}'**
  String sourceCycles(int count);

  /// No description provided for @usualTitle.
  ///
  /// In en, this message translates to:
  /// **'Usually around this day'**
  String get usualTitle;

  /// No description provided for @usualLine.
  ///
  /// In en, this message translates to:
  /// **'{sign}: in {count} of your last {total} cycles'**
  String usualLine(String sign, int count, int total);

  /// No description provided for @unlockTitle.
  ///
  /// In en, this message translates to:
  /// **'The more you log, the more you see'**
  String get unlockTitle;

  /// No description provided for @unlockIntro.
  ///
  /// In en, this message translates to:
  /// **'Fycle calculates everything from what you log. Each entry makes your figures more accurate.'**
  String get unlockIntro;

  /// No description provided for @unlockEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate of your next period'**
  String get unlockEstimate;

  /// No description provided for @unlockEstimateNeed.
  ///
  /// In en, this message translates to:
  /// **'From your first logged period'**
  String get unlockEstimateNeed;

  /// No description provided for @unlockAverages.
  ///
  /// In en, this message translates to:
  /// **'Average lengths of your cycle and period'**
  String get unlockAverages;

  /// No description provided for @unlockAveragesNeed.
  ///
  /// In en, this message translates to:
  /// **'After one complete cycle'**
  String get unlockAveragesNeed;

  /// No description provided for @unlockTrends.
  ///
  /// In en, this message translates to:
  /// **'What comes back, and the ovulation estimate'**
  String get unlockTrends;

  /// No description provided for @unlockTrendsNeed.
  ///
  /// In en, this message translates to:
  /// **'After two complete cycles'**
  String get unlockTrendsNeed;

  /// No description provided for @unlockReliable.
  ///
  /// In en, this message translates to:
  /// **'A narrower, more reliable estimate'**
  String get unlockReliable;

  /// No description provided for @unlockReliableNeed.
  ///
  /// In en, this message translates to:
  /// **'With four regular cycles or more'**
  String get unlockReliableNeed;

  /// No description provided for @unlockProgress.
  ///
  /// In en, this message translates to:
  /// **'{have} of {need}'**
  String unlockProgress(int have, int need);

  /// No description provided for @unlockReached.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get unlockReached;

  /// No description provided for @unlockOverall.
  ///
  /// In en, this message translates to:
  /// **'{reached} of {total} available'**
  String unlockOverall(int reached, int total);

  /// No description provided for @todayEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'My journal today'**
  String get todayEntryTitle;

  /// No description provided for @homeOpenJournal.
  ///
  /// In en, this message translates to:
  /// **'Fill in my journal'**
  String get homeOpenJournal;

  /// No description provided for @todayEntryProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} sections filled in today'**
  String todayEntryProgress(int done, int total);

  /// No description provided for @calendarHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to log it or correct it.'**
  String get calendarHint;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'This cycle'**
  String get reportTitle;

  /// No description provided for @reportStarted.
  ///
  /// In en, this message translates to:
  /// **'Started on {date}'**
  String reportStarted(String date);

  /// No description provided for @reportPeriod.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Period: 1 day} other{Period: {days} days}}'**
  String reportPeriod(int days);

  /// No description provided for @reportLogged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing logged yet in this cycle} =1{1 day logged in this cycle} other{{count} days logged in this cycle}}'**
  String reportLogged(int count);

  /// No description provided for @reportPainDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Pain on 1 day} other{Pain on {count} days}}'**
  String reportPainDays(int count);

  /// No description provided for @reportPoorSleep.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Poor sleep on 1 night} other{Poor sleep on {count} nights}}'**
  String reportPoorSleep(int count);

  /// No description provided for @reportEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log the first day of your period to start your review.'**
  String get reportEmpty;

  /// No description provided for @onboardingIntro1.
  ///
  /// In en, this message translates to:
  /// **'Log your period and how you feel, in a few taps.'**
  String get onboardingIntro1;

  /// No description provided for @onboardingIntro2.
  ///
  /// In en, this message translates to:
  /// **'See your figures: day of the cycle, estimate of the next period, what comes back.'**
  String get onboardingIntro2;

  /// No description provided for @onboardingIntro3.
  ///
  /// In en, this message translates to:
  /// **'The more you log, the more accurate it gets.'**
  String get onboardingIntro3;

  /// No description provided for @onboardingEarlierTitle.
  ///
  /// In en, this message translates to:
  /// **'Earlier periods (optional)'**
  String get onboardingEarlierTitle;

  /// No description provided for @onboardingEarlierHint.
  ///
  /// In en, this message translates to:
  /// **'Add the first day of one or two earlier periods: your averages and trends come sooner.'**
  String get onboardingEarlierHint;

  /// No description provided for @onboardingAddEarlier.
  ///
  /// In en, this message translates to:
  /// **'Add an earlier period'**
  String get onboardingAddEarlier;

  /// No description provided for @onboardingRemoveDate.
  ///
  /// In en, this message translates to:
  /// **'Remove {date}'**
  String onboardingRemoveDate(String date);

  /// No description provided for @tabJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get tabJournal;

  /// No description provided for @tabHomeHint.
  ///
  /// In en, this message translates to:
  /// **'Your figures today, and a quick entry.'**
  String get tabHomeHint;

  /// No description provided for @tabJournalHint.
  ///
  /// In en, this message translates to:
  /// **'Your calendar and your pages, day after day.'**
  String get tabJournalHint;

  /// No description provided for @tabReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Your averages, what comes back, and your history.'**
  String get tabReviewHint;

  /// No description provided for @tabSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Reminders, privacy, backup and your data.'**
  String get tabSettingsHint;

  /// No description provided for @journalPagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your latest pages'**
  String get journalPagesTitle;

  /// No description provided for @journalEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing written yet. Your first page starts with today.'**
  String get journalEmpty;

  /// No description provided for @todayNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Your note'**
  String get todayNoteTitle;

  /// No description provided for @fertilityShortWarning.
  ///
  /// In en, this message translates to:
  /// **'An estimate: neither contraception nor a diagnosis.'**
  String get fertilityShortWarning;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get homeGreeting;

  /// No description provided for @homeReassurance.
  ///
  /// In en, this message translates to:
  /// **'Your journal is private. It stays on this phone, and nobody else can read it.'**
  String get homeReassurance;

  /// No description provided for @figureReference.
  ///
  /// In en, this message translates to:
  /// **'reference: {days} days'**
  String figureReference(int days);

  /// Reference values: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'Shown for now: a reference cycle of {cycle} days, with a period of {period} days. Your own dates will replace it.'**
  String referenceLine(int cycle, int period);

  /// No description provided for @referenceCaption.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get referenceCaption;

  /// No description provided for @studyCardTitle.
  ///
  /// In en, this message translates to:
  /// **'What the studies say'**
  String get studyCardTitle;

  /// Medical wording drawn from a published study: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'Only about 13% of cycles last exactly 28 days.'**
  String get factExactly28;

  /// Medical wording drawn from a published study: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'For about 4 women in 10, the length of the cycle varies by more than 7 days from one cycle to another.'**
  String get factVariesMoreThan7;

  /// Medical wording drawn from a published study: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'95% of the cycles measured lasted between 22 and 36 days.'**
  String get factRange22to36;

  /// Medical wording drawn from a published study: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'Between 25 and 45, the cycle shortens by about 0.18 day a year.'**
  String get factShortensWithAge;

  /// Medical wording drawn from a published study: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'The first part of the cycle, before ovulation, is the one that varies most. The second hardly moves.'**
  String get factFirstPartVaries;

  /// Medical wording drawn from a published study: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'Conception was observed only in the six days ending on the day of ovulation.'**
  String get factSixDayWindow;

  /// Medical wording drawn from a published study: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'A cycle of 24 to 38 days and a period of up to 8 days are within the usual range used by gynaecologists.'**
  String get factFigoRanges;

  /// No description provided for @youMeanCycle.
  ///
  /// In en, this message translates to:
  /// **'Your average cycle: {days} days.'**
  String youMeanCycle(String days);

  /// No description provided for @youVariation.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Yours: your cycles all had the same length.} =1{Yours: 1 day between your shortest and your longest cycle.} other{Yours: {days} days between your shortest and your longest cycle.}}'**
  String youVariation(int days);

  /// No description provided for @youAgeReference.
  ///
  /// In en, this message translates to:
  /// **'At {age}, the reference cycle is {days} days.'**
  String youAgeReference(int age, int days);

  /// No description provided for @youAgeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Give your year of birth in the settings to start from a reference closer to your age.'**
  String get youAgeUnknown;

  /// No description provided for @youFollicular.
  ///
  /// In en, this message translates to:
  /// **'Yours is estimated at {min} to {max} days.'**
  String youFollicular(int min, int max);

  /// No description provided for @youWindow.
  ///
  /// In en, this message translates to:
  /// **'Your estimated window: {start} to {end}.'**
  String youWindow(String start, String end);

  /// No description provided for @youFigo.
  ///
  /// In en, this message translates to:
  /// **'Your cycle: {cycle} days. Your period: {period} days.'**
  String youFigo(String cycle, String period);

  /// No description provided for @youNotYet.
  ///
  /// In en, this message translates to:
  /// **'Log two periods to see where you stand.'**
  String get youNotYet;

  /// No description provided for @sourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sourcesTitle;

  /// No description provided for @sourcesIntro.
  ///
  /// In en, this message translates to:
  /// **'The reference figures come from these published studies. They describe groups of women, not you: your own entries always take over.'**
  String get sourcesIntro;

  /// No description provided for @sourceBull2019.
  ///
  /// In en, this message translates to:
  /// **'Bull et al., npj Digital Medicine, 2019. 612,613 cycles.'**
  String get sourceBull2019;

  /// No description provided for @sourceFehring2006.
  ///
  /// In en, this message translates to:
  /// **'Fehring, Schneider and Raviele, 2006. 1,060 cycles.'**
  String get sourceFehring2006;

  /// No description provided for @sourceWilcox1995.
  ///
  /// In en, this message translates to:
  /// **'Wilcox, Weinberg and Baird, New England Journal of Medicine, 1995.'**
  String get sourceWilcox1995;

  /// No description provided for @sourceFigo2018.
  ///
  /// In en, this message translates to:
  /// **'Munro, Critchley and Fraser for FIGO, International Journal of Gynecology & Obstetrics, 2018.'**
  String get sourceFigo2018;

  /// No description provided for @clinicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinical sheet'**
  String get clinicalTitle;

  /// No description provided for @clinicalIntro.
  ///
  /// In en, this message translates to:
  /// **'Your log, read with the four parameters gynaecologists use.'**
  String get clinicalIntro;

  /// No description provided for @clinicalBasis.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Based on 1 complete cycle over the last 12 months.} other{Based on {count} complete cycles over the last 12 months.}}'**
  String clinicalBasis(int count);

  /// No description provided for @clinicalEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your own figures come in once a first cycle has ended.'**
  String get clinicalEmpty;

  /// No description provided for @clinicalFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get clinicalFrequency;

  /// No description provided for @clinicalFrequencyValue.
  ///
  /// In en, this message translates to:
  /// **'A cycle of {days} days on average'**
  String clinicalFrequencyValue(String days);

  /// No description provided for @clinicalFrequencyRef.
  ///
  /// In en, this message translates to:
  /// **'Usual range: 24 to 38 days'**
  String get clinicalFrequencyRef;

  /// No description provided for @clinicalRegularity.
  ///
  /// In en, this message translates to:
  /// **'Regularity'**
  String get clinicalRegularity;

  /// No description provided for @clinicalRegularityValue.
  ///
  /// In en, this message translates to:
  /// **'{variation, plural, =0{Cycles of {min} days, all the same length} =1{Cycles of {min} to {max} days, 1 day apart} other{Cycles of {min} to {max} days, {variation} days apart}}'**
  String clinicalRegularityValue(int min, int max, int variation);

  /// No description provided for @clinicalRegularityRef.
  ///
  /// In en, this message translates to:
  /// **'Usual: up to {limit} days apart'**
  String clinicalRegularityRef(int limit);

  /// No description provided for @clinicalRegularityTooFew.
  ///
  /// In en, this message translates to:
  /// **'Three complete cycles are needed to tell.'**
  String get clinicalRegularityTooFew;

  /// No description provided for @clinicalDuration.
  ///
  /// In en, this message translates to:
  /// **'Period length'**
  String get clinicalDuration;

  /// No description provided for @clinicalDurationValue.
  ///
  /// In en, this message translates to:
  /// **'{days} days on average, {max} at most'**
  String clinicalDurationValue(String days, int max);

  /// No description provided for @clinicalDurationRef.
  ///
  /// In en, this message translates to:
  /// **'Usual: up to 8 days'**
  String get clinicalDurationRef;

  /// No description provided for @clinicalVolume.
  ///
  /// In en, this message translates to:
  /// **'Flow'**
  String get clinicalVolume;

  /// No description provided for @clinicalVolumeLight.
  ///
  /// In en, this message translates to:
  /// **'Light, as you logged it'**
  String get clinicalVolumeLight;

  /// No description provided for @clinicalVolumeModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate, as you logged it'**
  String get clinicalVolumeModerate;

  /// No description provided for @clinicalVolumeHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy, as you logged it'**
  String get clinicalVolumeHeavy;

  /// No description provided for @clinicalPhases.
  ///
  /// In en, this message translates to:
  /// **'Two parts of the cycle (estimate)'**
  String get clinicalPhases;

  /// No description provided for @clinicalPhasesValue.
  ///
  /// In en, this message translates to:
  /// **'Before ovulation: {min} to {max} days. After: about {luteal} days.'**
  String clinicalPhasesValue(int min, int max, int luteal);

  /// No description provided for @clinicalSpotting.
  ///
  /// In en, this message translates to:
  /// **'Spotting between periods'**
  String get clinicalSpotting;

  /// No description provided for @clinicalSpottingValue.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{None logged} =1{1 day logged} other{{days} days logged}}'**
  String clinicalSpottingValue(int days);

  /// No description provided for @statusWithin.
  ///
  /// In en, this message translates to:
  /// **'Within the usual range'**
  String get statusWithin;

  /// No description provided for @statusOutside.
  ///
  /// In en, this message translates to:
  /// **'Outside the usual range'**
  String get statusOutside;

  /// Medical wording drawn from a published study: to be reviewed by a health professional before any release outside private testing.
  ///
  /// In en, this message translates to:
  /// **'A value outside the usual range is not a diagnosis. This sheet is worth showing to a doctor.'**
  String get clinicalOutsideNote;

  /// No description provided for @clinicalSource.
  ///
  /// In en, this message translates to:
  /// **'Reference ranges: FIGO, 2018.'**
  String get clinicalSource;

  /// No description provided for @birthYearLabel.
  ///
  /// In en, this message translates to:
  /// **'Year of birth (optional)'**
  String get birthYearLabel;

  /// No description provided for @birthYearHelper.
  ///
  /// In en, this message translates to:
  /// **'Used to start from a reference cycle closer to your age. It stays on this phone.'**
  String get birthYearHelper;

  /// No description provided for @birthYearError.
  ///
  /// In en, this message translates to:
  /// **'Enter a year between {min} and {max}.'**
  String birthYearError(int min, int max);

  /// No description provided for @settingsBirthYear.
  ///
  /// In en, this message translates to:
  /// **'Year of birth'**
  String get settingsBirthYear;

  /// No description provided for @sourceAssumedAge.
  ///
  /// In en, this message translates to:
  /// **'reference for your age, to adjust'**
  String get sourceAssumedAge;

  /// No description provided for @settingsBirthYearUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not given'**
  String get settingsBirthYearUnknown;

  /// No description provided for @doctorReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report for your doctor'**
  String get doctorReportTitle;

  /// No description provided for @doctorReportIntro.
  ///
  /// In en, this message translates to:
  /// **'Drawn up on {date} from what you logged. It describes and compares; it is not a diagnosis.'**
  String doctorReportIntro(String date);

  /// No description provided for @doctorReportAge.
  ///
  /// In en, this message translates to:
  /// **'Age: {age}'**
  String doctorReportAge(int age);

  /// No description provided for @clinicalToFill.
  ///
  /// In en, this message translates to:
  /// **'Your figure will replace this line'**
  String get clinicalToFill;

  /// No description provided for @clinicalRegularityRefAny.
  ///
  /// In en, this message translates to:
  /// **'Usual: up to 7 to 9 days apart, depending on age'**
  String get clinicalRegularityRefAny;

  /// No description provided for @periodStartsToday.
  ///
  /// In en, this message translates to:
  /// **'My period starts today'**
  String get periodStartsToday;

  /// No description provided for @comparisonTitle.
  ///
  /// In en, this message translates to:
  /// **'This cycle and the one before'**
  String get comparisonTitle;

  /// No description provided for @comparisonIntro.
  ///
  /// In en, this message translates to:
  /// **'{day, plural, =1{Both taken on their first day.} other{Both taken over their first {day} days.}}'**
  String comparisonIntro(int day);

  /// No description provided for @comparisonPrevious.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get comparisonPrevious;

  /// No description provided for @comparisonPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period days'**
  String get comparisonPeriod;

  /// No description provided for @comparisonPain.
  ///
  /// In en, this message translates to:
  /// **'Days with pain'**
  String get comparisonPain;

  /// No description provided for @comparisonSleep.
  ///
  /// In en, this message translates to:
  /// **'Poor nights'**
  String get comparisonSleep;

  /// No description provided for @comparisonLogged.
  ///
  /// In en, this message translates to:
  /// **'Days logged'**
  String get comparisonLogged;

  /// No description provided for @comparisonRow.
  ///
  /// In en, this message translates to:
  /// **'{label}: {current} in this cycle, {previous} in the one before'**
  String comparisonRow(String label, int current, int previous);

  /// No description provided for @monthsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your history, month by month'**
  String get monthsTitle;

  /// No description provided for @monthsIntro.
  ///
  /// In en, this message translates to:
  /// **'Everything rests on it: the fuller your months, the more accurate your estimates.'**
  String get monthsIntro;

  /// No description provided for @monthLogged.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Nothing logged} =1{1 day logged} other{{days} days logged}}'**
  String monthLogged(int days);

  /// No description provided for @monthPeriod.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 period day} other{{days} period days}}'**
  String monthPeriod(int days);

  /// No description provided for @ringShowDay.
  ///
  /// In en, this message translates to:
  /// **'Show the day of the cycle'**
  String get ringShowDay;

  /// No description provided for @ringShowTimeline.
  ///
  /// In en, this message translates to:
  /// **'Show the cycle as a line, with its steps'**
  String get ringShowTimeline;

  /// No description provided for @stepPeriodStarted.
  ///
  /// In en, this message translates to:
  /// **'Period started on {date}'**
  String stepPeriodStarted(String date);

  /// No description provided for @stepFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile window, estimate: {start} to {end}'**
  String stepFertile(String start, String end);

  /// No description provided for @widgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Home-screen widget'**
  String get widgetTitle;

  /// No description provided for @widgetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The cycle ring on the home screen of this phone, with no word about periods. Add it from the home screen: touch and hold an empty area, then the + button.'**
  String get widgetSubtitle;

  /// No description provided for @lockTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'This phone no longer has a passcode: the lock of Fycle was turned off.'**
  String get lockTurnedOff;

  /// No description provided for @ringShowUsual.
  ///
  /// In en, this message translates to:
  /// **'Show what usually comes around this day'**
  String get ringShowUsual;

  /// No description provided for @ringHint.
  ///
  /// In en, this message translates to:
  /// **'Slide along the ring to go through your cycle.'**
  String get ringHint;

  /// No description provided for @ringExploreValue.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of your cycle, {date}'**
  String ringExploreValue(int day, String date);

  /// No description provided for @exploreToday.
  ///
  /// In en, this message translates to:
  /// **'{date} · today'**
  String exploreToday(String date);

  /// No description provided for @exploreLogged.
  ///
  /// In en, this message translates to:
  /// **'Logged: {facts}'**
  String exploreLogged(String facts);

  /// No description provided for @exploreNothingLogged.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged on that day.'**
  String get exploreNothingLogged;

  /// No description provided for @exploreExpected.
  ///
  /// In en, this message translates to:
  /// **'Within the range where your next period is estimated.'**
  String get exploreExpected;

  /// No description provided for @exploreFertile.
  ///
  /// In en, this message translates to:
  /// **'Within your estimated fertile window. An estimate: neither contraception nor a diagnosis.'**
  String get exploreFertile;

  /// No description provided for @exploreUsual.
  ///
  /// In en, this message translates to:
  /// **'Usually around this day: {signs}'**
  String exploreUsual(String signs);

  /// No description provided for @exploreNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing stands out around this day in your past cycles yet.'**
  String get exploreNothing;

  /// No description provided for @exploreOpen.
  ///
  /// In en, this message translates to:
  /// **'Open this page'**
  String get exploreOpen;

  /// No description provided for @exploreBack.
  ///
  /// In en, this message translates to:
  /// **'Back to today'**
  String get exploreBack;

  /// No description provided for @periodEndRange.
  ///
  /// In en, this message translates to:
  /// **'About {from} to {to} more days, going by your past periods'**
  String periodEndRange(int from, int to);

  /// No description provided for @periodEndDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{About 1 more day, going by your past periods} other{About {count} more days, going by your past periods}}'**
  String periodEndDays(int count);

  /// No description provided for @periodEndToday.
  ///
  /// In en, this message translates to:
  /// **'Likely the last day, going by your past periods'**
  String get periodEndToday;

  /// No description provided for @reviewSeeDetail.
  ///
  /// In en, this message translates to:
  /// **'See the detail'**
  String get reviewSeeDetail;

  /// No description provided for @reviewDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'The detail'**
  String get reviewDetailTitle;

  /// No description provided for @remindersAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remindersAskTitle;

  /// No description provided for @remindersAskBody.
  ///
  /// In en, this message translates to:
  /// **'Fycle can tell you a few days before your period, and remind you of your journal each day. Nothing leaves this phone. Turn both reminders on?'**
  String get remindersAskBody;

  /// No description provided for @remindersAskBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off for Fycle in the settings of this phone. Without them, Fycle cannot tell you before your period or remind you of your journal. You can allow them in the settings of the phone.'**
  String get remindersAskBlockedBody;

  /// No description provided for @remindersAskLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get remindersAskLater;

  /// No description provided for @setupBegin.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get setupBegin;

  /// No description provided for @setupSkipAll.
  ///
  /// In en, this message translates to:
  /// **'Skip the setup'**
  String get setupSkipAll;

  /// No description provided for @setupSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get setupSkip;

  /// No description provided for @setupNext.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get setupNext;

  /// No description provided for @setupBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get setupBack;

  /// No description provided for @setupProgress.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String setupProgress(int step, int total);

  /// No description provided for @setupNameTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your first name?'**
  String get setupNameTitle;

  /// No description provided for @setupNameHint.
  ///
  /// In en, this message translates to:
  /// **'Optional.'**
  String get setupNameHint;

  /// No description provided for @setupNameLabel.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get setupNameLabel;

  /// No description provided for @setupBirthTitle.
  ///
  /// In en, this message translates to:
  /// **'What year were you born?'**
  String get setupBirthTitle;

  /// No description provided for @setupBirthHint.
  ///
  /// In en, this message translates to:
  /// **'For your first estimate.'**
  String get setupBirthHint;

  /// No description provided for @setupGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'What brings you here?'**
  String get setupGoalsTitle;

  /// No description provided for @setupGoalsHint.
  ///
  /// In en, this message translates to:
  /// **'Several answers are possible.'**
  String get setupGoalsHint;

  /// No description provided for @goalTrackPeriods.
  ///
  /// In en, this message translates to:
  /// **'Track my periods'**
  String get goalTrackPeriods;

  /// No description provided for @goalUnderstandBody.
  ///
  /// In en, this message translates to:
  /// **'Understand my body better'**
  String get goalUnderstandBody;

  /// No description provided for @goalConceive.
  ///
  /// In en, this message translates to:
  /// **'Conceive a child'**
  String get goalConceive;

  /// No description provided for @goalPerimenopause.
  ///
  /// In en, this message translates to:
  /// **'Follow a perimenopause'**
  String get goalPerimenopause;

  /// No description provided for @setupRegularTitle.
  ///
  /// In en, this message translates to:
  /// **'Are your periods regular?'**
  String get setupRegularTitle;

  /// No description provided for @setupRegularHint.
  ///
  /// In en, this message translates to:
  /// **'About the same gap between two periods.'**
  String get setupRegularHint;

  /// No description provided for @regularYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get regularYes;

  /// No description provided for @regularNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get regularNo;

  /// No description provided for @regularUnknown.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know'**
  String get regularUnknown;

  /// No description provided for @regularNoPeriods.
  ///
  /// In en, this message translates to:
  /// **'I don\'t have periods'**
  String get regularNoPeriods;

  /// No description provided for @setupLengthsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cycle and your period, in days'**
  String get setupLengthsTitle;

  /// No description provided for @setupLengthsHint.
  ///
  /// In en, this message translates to:
  /// **'Roughly is fine. Or skip.'**
  String get setupLengthsHint;

  /// No description provided for @setupCycleLength.
  ///
  /// In en, this message translates to:
  /// **'Length of your cycle'**
  String get setupCycleLength;

  /// No description provided for @setupCycleLengthHelper.
  ///
  /// In en, this message translates to:
  /// **'From day 1 of a period to the next.'**
  String get setupCycleLengthHelper;

  /// No description provided for @setupPeriodLength.
  ///
  /// In en, this message translates to:
  /// **'Length of your period'**
  String get setupPeriodLength;

  /// No description provided for @setupPeriodLengthHelper.
  ///
  /// In en, this message translates to:
  /// **'Days of bleeding.'**
  String get setupPeriodLengthHelper;

  /// No description provided for @setupDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String setupDays(int count);

  /// No description provided for @setupFewer.
  ///
  /// In en, this message translates to:
  /// **'One day fewer'**
  String get setupFewer;

  /// No description provided for @setupMore.
  ///
  /// In en, this message translates to:
  /// **'One day more'**
  String get setupMore;

  /// No description provided for @setupChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Have your periods changed lately?'**
  String get setupChangesTitle;

  /// No description provided for @setupChangesHint.
  ///
  /// In en, this message translates to:
  /// **'Worried by a change? Talk to a doctor.'**
  String get setupChangesHint;

  /// No description provided for @changeHeavier.
  ///
  /// In en, this message translates to:
  /// **'My flow is heavier'**
  String get changeHeavier;

  /// No description provided for @changeLighter.
  ///
  /// In en, this message translates to:
  /// **'My flow is lighter'**
  String get changeLighter;

  /// No description provided for @changeLessRegular.
  ///
  /// In en, this message translates to:
  /// **'My periods are less regular'**
  String get changeLessRegular;

  /// No description provided for @changeLength.
  ///
  /// In en, this message translates to:
  /// **'The length of my periods has changed'**
  String get changeLength;

  /// No description provided for @changeNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing has changed'**
  String get changeNothing;

  /// No description provided for @setupLastHint.
  ///
  /// In en, this message translates to:
  /// **'Touch the day, even roughly.'**
  String get setupLastHint;

  /// No description provided for @setupRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you want reminders?'**
  String get setupRemindersTitle;

  /// No description provided for @setupLockTitle.
  ///
  /// In en, this message translates to:
  /// **'For your eyes only'**
  String get setupLockTitle;

  /// No description provided for @setupLockHint.
  ///
  /// In en, this message translates to:
  /// **'Nobody opens the app without you.'**
  String get setupLockHint;

  /// No description provided for @setupReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'All set'**
  String get setupReadyTitle;

  /// No description provided for @setupReadyTitleName.
  ///
  /// In en, this message translates to:
  /// **'All set, {name}'**
  String setupReadyTitleName(String name);

  /// No description provided for @setupReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Log your period from the first day.'**
  String get setupReadyBody;

  /// No description provided for @settingsAnswers.
  ///
  /// In en, this message translates to:
  /// **'My answers'**
  String get settingsAnswers;

  /// No description provided for @settingsAnswersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'First name, goals, regularity, usual lengths.'**
  String get settingsAnswersSubtitle;

  /// No description provided for @periodEndDeclaredDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{About 1 more day, going by what you said} other{About {count} more days, going by what you said}}'**
  String periodEndDeclaredDays(int count);

  /// No description provided for @periodEndDeclaredToday.
  ///
  /// In en, this message translates to:
  /// **'Probably the last day, going by what you said'**
  String get periodEndDeclaredToday;

  /// No description provided for @symptomHotFlashes.
  ///
  /// In en, this message translates to:
  /// **'Hot flashes'**
  String get symptomHotFlashes;

  /// No description provided for @symptomNightSweats.
  ///
  /// In en, this message translates to:
  /// **'Night sweats'**
  String get symptomNightSweats;

  /// No description provided for @changeTitle.
  ///
  /// In en, this message translates to:
  /// **'What is changing'**
  String get changeTitle;

  /// No description provided for @changeIntro.
  ///
  /// In en, this message translates to:
  /// **'What your dates show from one cycle to the next. An observation, not a diagnosis.'**
  String get changeIntro;

  /// No description provided for @changeTooFew.
  ///
  /// In en, this message translates to:
  /// **'Two complete cycles are needed to compare one with the next.'**
  String get changeTooFew;

  /// No description provided for @changeNoDifference.
  ///
  /// In en, this message translates to:
  /// **'{cycles, plural, =1{Your last cycle is within 7 days of the one before.} other{Over your last {cycles} cycles, none differs from the one before by 7 days or more.}}'**
  String changeNoDifference(int cycles);

  /// No description provided for @changeDifferences.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Once over your last {cycles} cycles, the length changed by 7 days or more from one cycle to the next.} other{{count} times over your last {cycles} cycles, the length changed by 7 days or more from one cycle to the next.}}'**
  String changeDifferences(int count, int cycles);

  /// No description provided for @changeLongInterval.
  ///
  /// In en, this message translates to:
  /// **'One cycle lasted {days} days: 60 days or more between two periods.'**
  String changeLongInterval(int days);

  /// No description provided for @changeSinceLast.
  ///
  /// In en, this message translates to:
  /// **'{days} days since your last period started: 60 days or more without a period.'**
  String changeSinceLast(int days);

  /// No description provided for @changeNoSigns.
  ///
  /// In en, this message translates to:
  /// **'None of the signs to follow was logged in the last 90 days. You can tick them in your journal.'**
  String get changeNoSigns;

  /// No description provided for @changeSaid.
  ///
  /// In en, this message translates to:
  /// **'When you set the app up, you said: {changes}.'**
  String changeSaid(String changes);

  /// No description provided for @changeSaidHeavier.
  ///
  /// In en, this message translates to:
  /// **'heavier flow'**
  String get changeSaidHeavier;

  /// No description provided for @changeSaidLighter.
  ///
  /// In en, this message translates to:
  /// **'lighter flow'**
  String get changeSaidLighter;

  /// No description provided for @changeSaidLessRegular.
  ///
  /// In en, this message translates to:
  /// **'less regular periods'**
  String get changeSaidLessRegular;

  /// No description provided for @changeSaidLength.
  ///
  /// In en, this message translates to:
  /// **'periods of a different length'**
  String get changeSaidLength;

  /// No description provided for @changeToReport.
  ///
  /// In en, this message translates to:
  /// **'Worth telling a doctor or a midwife about: many things can move a cycle, and only a health professional can say what this means.'**
  String get changeToReport;

  /// No description provided for @changeFooter.
  ///
  /// In en, this message translates to:
  /// **'Many things can move a cycle. Only a health professional can say what a change means.'**
  String get changeFooter;

  /// No description provided for @setupPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on your phone'**
  String get setupPrivacyTitle;

  /// No description provided for @privacyNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No account to create.'**
  String get privacyNoAccount;

  /// No description provided for @privacyOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on your phone, protected.'**
  String get privacyOnPhone;

  /// No description provided for @privacyBackup.
  ///
  /// In en, this message translates to:
  /// **'Nothing is sent over the Internet.'**
  String get privacyBackup;

  /// No description provided for @privacyNoAds.
  ///
  /// In en, this message translates to:
  /// **'No advertising, no subscription.'**
  String get privacyNoAds;

  /// No description provided for @setupGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}.'**
  String setupGreeting(String name);

  /// No description provided for @setupWishesTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you want from Fycle?'**
  String get setupWishesTitle;

  /// No description provided for @setupWishesHint.
  ///
  /// In en, this message translates to:
  /// **'Pick as many as you like.'**
  String get setupWishesHint;

  /// No description provided for @wishKnowWhen.
  ///
  /// In en, this message translates to:
  /// **'Predict my period'**
  String get wishKnowWhen;

  /// No description provided for @wishKnowUsualRanges.
  ///
  /// In en, this message translates to:
  /// **'Compare with the usual ranges'**
  String get wishKnowUsualRanges;

  /// No description provided for @wishFertileWindow.
  ///
  /// In en, this message translates to:
  /// **'See my estimated fertile window'**
  String get wishFertileWindow;

  /// No description provided for @wishAfterContraception.
  ///
  /// In en, this message translates to:
  /// **'Understand my cycle after contraception'**
  String get wishAfterContraception;

  /// No description provided for @wishWhatComesBack.
  ///
  /// In en, this message translates to:
  /// **'See what comes back'**
  String get wishWhatComesBack;

  /// No description provided for @setupUsualTitle.
  ///
  /// In en, this message translates to:
  /// **'What are your periods usually like?'**
  String get setupUsualTitle;

  /// No description provided for @setupUsualFlow.
  ///
  /// In en, this message translates to:
  /// **'Flow'**
  String get setupUsualFlow;

  /// No description provided for @setupUsualPain.
  ///
  /// In en, this message translates to:
  /// **'Pain'**
  String get setupUsualPain;

  /// No description provided for @setupContraceptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you use contraception?'**
  String get setupContraceptionTitle;

  /// No description provided for @setupContraceptionHint.
  ///
  /// In en, this message translates to:
  /// **'Fycle gives no advice on contraception.'**
  String get setupContraceptionHint;

  /// No description provided for @contraceptionNone.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get contraceptionNone;

  /// No description provided for @contraceptionHormonal.
  ///
  /// In en, this message translates to:
  /// **'Yes, hormonal'**
  String get contraceptionHormonal;

  /// No description provided for @contraceptionNonHormonal.
  ///
  /// In en, this message translates to:
  /// **'Yes, without hormones'**
  String get contraceptionNonHormonal;

  /// No description provided for @setupSignsTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you get these signs during your cycle?'**
  String get setupSignsTitle;

  /// No description provided for @setupSignsHint.
  ///
  /// In en, this message translates to:
  /// **'Tick the ones you have.'**
  String get setupSignsHint;

  /// No description provided for @symptomVaginalDryness.
  ///
  /// In en, this message translates to:
  /// **'Vaginal dryness'**
  String get symptomVaginalDryness;

  /// No description provided for @symptomJointPain.
  ///
  /// In en, this message translates to:
  /// **'Joint pain'**
  String get symptomJointPain;

  /// No description provided for @symptomBrainFog.
  ///
  /// In en, this message translates to:
  /// **'Trouble concentrating'**
  String get symptomBrainFog;

  /// No description provided for @symptomPalpitations.
  ///
  /// In en, this message translates to:
  /// **'Palpitations'**
  String get symptomPalpitations;

  /// No description provided for @setupEarlierTitle.
  ///
  /// In en, this message translates to:
  /// **'And the periods before?'**
  String get setupEarlierTitle;

  /// No description provided for @setupEarlierHint.
  ///
  /// In en, this message translates to:
  /// **'Touch their first day, three at most.'**
  String get setupEarlierHint;

  /// No description provided for @setupTrackedTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you want to log each day?'**
  String get setupTrackedTitle;

  /// No description provided for @setupTrackedHint.
  ///
  /// In en, this message translates to:
  /// **'Tick what matters to you.'**
  String get setupTrackedHint;

  /// No description provided for @trackedPain.
  ///
  /// In en, this message translates to:
  /// **'Pain'**
  String get trackedPain;

  /// No description provided for @trackedMood.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get trackedMood;

  /// No description provided for @trackedSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get trackedSleep;

  /// No description provided for @trackedLibido.
  ///
  /// In en, this message translates to:
  /// **'Libido'**
  String get trackedLibido;

  /// No description provided for @trackedSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get trackedSymptoms;

  /// No description provided for @recapTitle.
  ///
  /// In en, this message translates to:
  /// **'Your settings'**
  String get recapTitle;

  /// No description provided for @recapCycleOwn.
  ///
  /// In en, this message translates to:
  /// **'A {days}-day cycle, from your dates.'**
  String recapCycleOwn(int days);

  /// No description provided for @recapCycleDeclared.
  ///
  /// In en, this message translates to:
  /// **'A {days}-day cycle, as you said.'**
  String recapCycleDeclared(int days);

  /// No description provided for @recapCycleAge.
  ///
  /// In en, this message translates to:
  /// **'A {days}-day cycle, the average at your age.'**
  String recapCycleAge(int days);

  /// No description provided for @recapCycleDefault.
  ///
  /// In en, this message translates to:
  /// **'A {days}-day cycle to start with.'**
  String recapCycleDefault(int days);

  /// No description provided for @recapRange.
  ///
  /// In en, this message translates to:
  /// **'A range of {days} days, which narrows.'**
  String recapRange(int days);

  /// No description provided for @recapNoDate.
  ///
  /// In en, this message translates to:
  /// **'An estimate once you log a period.'**
  String get recapNoDate;

  /// No description provided for @recapFertilityOn.
  ///
  /// In en, this message translates to:
  /// **'Estimated fertile window shown. Neither contraception nor a diagnosis.'**
  String get recapFertilityOn;

  /// No description provided for @recapFertilityHormonal.
  ///
  /// In en, this message translates to:
  /// **'Ovulation estimate hidden (hormonal contraception).'**
  String get recapFertilityHormonal;

  /// No description provided for @recapFertilityOff.
  ///
  /// In en, this message translates to:
  /// **'Fertile window hidden.'**
  String get recapFertilityOff;

  /// No description provided for @recapJournal.
  ///
  /// In en, this message translates to:
  /// **'Your journal: {items}.'**
  String recapJournal(String items);

  /// No description provided for @recapChanges.
  ///
  /// In en, this message translates to:
  /// **'A review of changes from cycle to cycle.'**
  String get recapChanges;

  /// No description provided for @recapRemindersOn.
  ///
  /// In en, this message translates to:
  /// **'Reminders on.'**
  String get recapRemindersOn;

  /// No description provided for @recapRemindersOff.
  ///
  /// In en, this message translates to:
  /// **'Reminders off.'**
  String get recapRemindersOff;

  /// No description provided for @recapLockOn.
  ///
  /// In en, this message translates to:
  /// **'App locked when it opens.'**
  String get recapLockOn;

  /// No description provided for @changeSignsList.
  ///
  /// In en, this message translates to:
  /// **'In the last 90 days: {signs}.'**
  String changeSignsList(String signs);

  /// No description provided for @changeSignDays.
  ///
  /// In en, this message translates to:
  /// **'{sign} ({days, plural, =1{1 day} other{{days} days}})'**
  String changeSignDays(String sign, int days);

  /// No description provided for @changeStartSigns.
  ///
  /// In en, this message translates to:
  /// **'Signs you named when you set the app up: {signs}.'**
  String changeStartSigns(String signs);

  /// No description provided for @followTitle.
  ///
  /// In en, this message translates to:
  /// **'Your tracking'**
  String get followTitle;

  /// No description provided for @followRow.
  ///
  /// In en, this message translates to:
  /// **'{name}: {days, plural, =0{no day} =1{1 day} other{{days} days}} out of the last 7'**
  String followRow(String name, int days);

  /// No description provided for @followWeek.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{No day logged out of the last 7} =1{1 day logged out of the last 7} other{{days} days logged out of the last 7}}'**
  String followWeek(int days);

  /// No description provided for @followMonth.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{This month: no day logged out of {total}} =1{This month: 1 day logged out of {total}} other{This month: {days} days logged out of {total}}}'**
  String followMonth(int days, int total);

  /// No description provided for @figureGoodNights.
  ///
  /// In en, this message translates to:
  /// **'Good nights'**
  String get figureGoodNights;

  /// No description provided for @figurePainDays.
  ///
  /// In en, this message translates to:
  /// **'Days with pain'**
  String get figurePainDays;

  /// No description provided for @reliabilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Reliability of the estimate'**
  String get reliabilityTitle;

  /// No description provided for @reliabilityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get reliabilityLow;

  /// No description provided for @reliabilityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get reliabilityMedium;

  /// No description provided for @reliabilityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get reliabilityHigh;

  /// No description provided for @reliabilityNone.
  ///
  /// In en, this message translates to:
  /// **'Log the first day of a period to get an estimate.'**
  String get reliabilityNone;

  /// No description provided for @reliabilityToMedium.
  ///
  /// In en, this message translates to:
  /// **'{cycles, plural, =1{1 more logged cycle before it can reach medium.} other{{cycles} more logged cycles before it can reach medium.}}'**
  String reliabilityToMedium(int cycles);

  /// No description provided for @reliabilityToHigh.
  ///
  /// In en, this message translates to:
  /// **'{cycles, plural, =1{1 more logged cycle before it can reach high.} other{{cycles} more logged cycles before it can reach high.}}'**
  String reliabilityToHigh(int cycles);

  /// No description provided for @reliabilityHeldByVariation.
  ///
  /// In en, this message translates to:
  /// **'Your cycles differ from one another: it will rise if they come closer. Nothing to do with how you log.'**
  String get reliabilityHeldByVariation;

  /// No description provided for @reliabilityAtTop.
  ///
  /// In en, this message translates to:
  /// **'The highest level: it holds as long as your cycles stay alike.'**
  String get reliabilityAtTop;

  /// No description provided for @setupNotGiven.
  ///
  /// In en, this message translates to:
  /// **'Not given'**
  String get setupNotGiven;

  /// No description provided for @changeMoreRegular.
  ///
  /// In en, this message translates to:
  /// **'My periods are more regular'**
  String get changeMoreRegular;

  /// No description provided for @changeLonger.
  ///
  /// In en, this message translates to:
  /// **'My periods last longer'**
  String get changeLonger;

  /// No description provided for @changeShorter.
  ///
  /// In en, this message translates to:
  /// **'My periods are shorter'**
  String get changeShorter;

  /// No description provided for @changeMorePainful.
  ///
  /// In en, this message translates to:
  /// **'My periods are more painful'**
  String get changeMorePainful;

  /// No description provided for @changeLessPainful.
  ///
  /// In en, this message translates to:
  /// **'My periods are less painful'**
  String get changeLessPainful;

  /// No description provided for @changeSaidMoreRegular.
  ///
  /// In en, this message translates to:
  /// **'more regular periods'**
  String get changeSaidMoreRegular;

  /// No description provided for @changeSaidLonger.
  ///
  /// In en, this message translates to:
  /// **'longer periods'**
  String get changeSaidLonger;

  /// No description provided for @changeSaidShorter.
  ///
  /// In en, this message translates to:
  /// **'shorter periods'**
  String get changeSaidShorter;

  /// No description provided for @changeSaidMorePainful.
  ///
  /// In en, this message translates to:
  /// **'more painful periods'**
  String get changeSaidMorePainful;

  /// No description provided for @changeSaidLessPainful.
  ///
  /// In en, this message translates to:
  /// **'less painful periods'**
  String get changeSaidLessPainful;

  /// No description provided for @symptomMigraine.
  ///
  /// In en, this message translates to:
  /// **'Migraine'**
  String get symptomMigraine;

  /// No description provided for @symptomMoodSwings.
  ///
  /// In en, this message translates to:
  /// **'Mood swings'**
  String get symptomMoodSwings;

  /// No description provided for @setupRemindersHint.
  ///
  /// In en, this message translates to:
  /// **'Discreet: never the word \"period\".'**
  String get setupRemindersHint;

  /// No description provided for @setupPeriodReminder.
  ///
  /// In en, this message translates to:
  /// **'Tell me before my period'**
  String get setupPeriodReminder;

  /// No description provided for @setupPeriodReminderHint.
  ///
  /// In en, this message translates to:
  /// **'A few days before the estimated date.'**
  String get setupPeriodReminderHint;

  /// No description provided for @setupDailyReminder.
  ///
  /// In en, this message translates to:
  /// **'Remind me to log my day'**
  String get setupDailyReminder;

  /// No description provided for @setupDailyReminderHint.
  ///
  /// In en, this message translates to:
  /// **'Once a day, only if you logged nothing.'**
  String get setupDailyReminderHint;

  /// No description provided for @cycleFirstHalf.
  ///
  /// In en, this message translates to:
  /// **'You are in the first half of your cycle.'**
  String get cycleFirstHalf;

  /// No description provided for @cycleSecondHalf.
  ///
  /// In en, this message translates to:
  /// **'You are in the second half of your cycle.'**
  String get cycleSecondHalf;

  /// No description provided for @legendToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get legendToday;

  /// No description provided for @kpiWeek.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get kpiWeek;

  /// No description provided for @kpiWeekCaption.
  ///
  /// In en, this message translates to:
  /// **'days logged'**
  String get kpiWeekCaption;

  /// No description provided for @kpiCycle.
  ///
  /// In en, this message translates to:
  /// **'This cycle'**
  String get kpiCycle;

  /// No description provided for @kpiCycleCaption.
  ///
  /// In en, this message translates to:
  /// **'days logged out of {days}'**
  String kpiCycleCaption(int days);

  /// No description provided for @kpiThisCycle.
  ///
  /// In en, this message translates to:
  /// **'this cycle'**
  String get kpiThisCycle;

  /// No description provided for @kpiPrevious.
  ///
  /// In en, this message translates to:
  /// **'previous cycle: {value}'**
  String kpiPrevious(String value);

  /// No description provided for @kpiMostFrequent.
  ///
  /// In en, this message translates to:
  /// **'most frequent this cycle'**
  String get kpiMostFrequent;

  /// No description provided for @weekTitle.
  ///
  /// In en, this message translates to:
  /// **'Your last 7 days'**
  String get weekTitle;

  /// No description provided for @weekIntro.
  ///
  /// In en, this message translates to:
  /// **'A full dot: logged that day.'**
  String get weekIntro;

  /// No description provided for @weekAnyNote.
  ///
  /// In en, this message translates to:
  /// **'The day'**
  String get weekAnyNote;

  /// No description provided for @setupProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Where are you at?'**
  String get setupProfileTitle;

  /// No description provided for @profileDiscovering.
  ///
  /// In en, this message translates to:
  /// **'I am discovering my cycle'**
  String get profileDiscovering;

  /// No description provided for @profileDiscoveringDetail.
  ///
  /// In en, this message translates to:
  /// **'I\'m starting out'**
  String get profileDiscoveringDetail;

  /// No description provided for @profileTracking.
  ///
  /// In en, this message translates to:
  /// **'I track my periods'**
  String get profileTracking;

  /// No description provided for @profileTrackingDetail.
  ///
  /// In en, this message translates to:
  /// **'Predict and log'**
  String get profileTrackingDetail;

  /// No description provided for @profileConceiving.
  ///
  /// In en, this message translates to:
  /// **'I am trying to conceive'**
  String get profileConceiving;

  /// No description provided for @profileConceivingDetail.
  ///
  /// In en, this message translates to:
  /// **'Estimated fertile window'**
  String get profileConceivingDetail;

  /// No description provided for @profilePregnant.
  ///
  /// In en, this message translates to:
  /// **'I am pregnant'**
  String get profilePregnant;

  /// No description provided for @profilePregnantDetail.
  ///
  /// In en, this message translates to:
  /// **'Count the weeks'**
  String get profilePregnantDetail;

  /// No description provided for @profilePostpartum.
  ///
  /// In en, this message translates to:
  /// **'I gave birth'**
  String get profilePostpartum;

  /// No description provided for @profilePostpartumDetail.
  ///
  /// In en, this message translates to:
  /// **'Until my period returns'**
  String get profilePostpartumDetail;

  /// No description provided for @profilePerimenopause.
  ///
  /// In en, this message translates to:
  /// **'My cycle is changing'**
  String get profilePerimenopause;

  /// No description provided for @profilePerimenopauseDetail.
  ///
  /// In en, this message translates to:
  /// **'Perimenopause'**
  String get profilePerimenopauseDetail;

  /// No description provided for @setupPregnancyDateHint.
  ///
  /// In en, this message translates to:
  /// **'The weeks are counted from that day.'**
  String get setupPregnancyDateHint;

  /// No description provided for @setupBirthDateTitle.
  ///
  /// In en, this message translates to:
  /// **'When did you give birth?'**
  String get setupBirthDateTitle;

  /// No description provided for @setupBirthDateHint.
  ///
  /// In en, this message translates to:
  /// **'To count the weeks.'**
  String get setupBirthDateHint;

  /// No description provided for @setupChooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose the date'**
  String get setupChooseDate;

  /// No description provided for @changeDate.
  ///
  /// In en, this message translates to:
  /// **'Change the date'**
  String get changeDate;

  /// No description provided for @pregnancyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy'**
  String get pregnancyTitle;

  /// No description provided for @pregnancyWeeks.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =0{0 weeks} =1{1 week} other{{weeks} weeks}} and {days, plural, =0{0 days} =1{1 day} other{{days} days}}'**
  String pregnancyWeeks(int weeks, int days);

  /// No description provided for @pregnancyCounted.
  ///
  /// In en, this message translates to:
  /// **'counted from the first day of your last period'**
  String get pregnancyCounted;

  /// No description provided for @pregnancyTerm.
  ///
  /// In en, this message translates to:
  /// **'A birth at term is estimated between {from} and {to}.'**
  String pregnancyTerm(String from, String to);

  /// No description provided for @pregnancyNote.
  ///
  /// In en, this message translates to:
  /// **'An estimate: only a dating scan gives a reliable date.'**
  String get pregnancyNote;

  /// No description provided for @pregnancyNoDate.
  ///
  /// In en, this message translates to:
  /// **'Give the first day of your last period to count the weeks.'**
  String get pregnancyNoDate;

  /// No description provided for @pregnancyPast.
  ///
  /// In en, this message translates to:
  /// **'More than 42 weeks have gone by since that date. You can change the date or leave the pregnancy mode.'**
  String get pregnancyPast;

  /// No description provided for @pregnancyPaused.
  ///
  /// In en, this message translates to:
  /// **'The estimate of your periods is paused.'**
  String get pregnancyPaused;

  /// No description provided for @pregnancyLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave the pregnancy mode'**
  String get pregnancyLeave;

  /// No description provided for @leaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Where are you at now?'**
  String get leaveTitle;

  /// No description provided for @leaveGaveBirth.
  ///
  /// In en, this message translates to:
  /// **'I gave birth'**
  String get leaveGaveBirth;

  /// No description provided for @leaveBackToCycle.
  ///
  /// In en, this message translates to:
  /// **'Go back to tracking my cycle'**
  String get leaveBackToCycle;

  /// No description provided for @postpartumTitle.
  ///
  /// In en, this message translates to:
  /// **'After the birth'**
  String get postpartumTitle;

  /// No description provided for @postpartumWeeks.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =0{Less than a week} =1{1 week} other{{weeks} weeks}} since you gave birth'**
  String postpartumWeeks(int weeks);

  /// No description provided for @postpartumBody.
  ///
  /// In en, this message translates to:
  /// **'When periods come back varies a lot from one woman to another. Log their first day when they do: the estimate will start again from there.'**
  String get postpartumBody;

  /// No description provided for @postpartumNoDate.
  ///
  /// In en, this message translates to:
  /// **'Give the date of the birth to count the weeks.'**
  String get postpartumNoDate;

  /// No description provided for @recapPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy mode: weeks counted.'**
  String get recapPregnancy;

  /// No description provided for @recapPostpartum.
  ///
  /// In en, this message translates to:
  /// **'An estimate when your period returns.'**
  String get recapPostpartum;

  /// No description provided for @reminderContraceptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Contraception reminder'**
  String get reminderContraceptionTitle;

  /// No description provided for @reminderContraceptionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every day at the time you choose. A plain reminder: no advice, and nothing is checked.'**
  String get reminderContraceptionSubtitle;

  /// No description provided for @notificationContraceptionBody.
  ///
  /// In en, this message translates to:
  /// **'It is time.'**
  String get notificationContraceptionBody;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @migraineIntensity.
  ///
  /// In en, this message translates to:
  /// **'How strong is the migraine?'**
  String get migraineIntensity;

  /// No description provided for @migraineDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'How long did it last?'**
  String get migraineDurationTitle;

  /// No description provided for @migraineMedicationTitle.
  ///
  /// In en, this message translates to:
  /// **'Did you take a medication?'**
  String get migraineMedicationTitle;

  /// No description provided for @migraineHours.
  ///
  /// In en, this message translates to:
  /// **'A few hours'**
  String get migraineHours;

  /// No description provided for @migraineDay.
  ///
  /// In en, this message translates to:
  /// **'A day'**
  String get migraineDay;

  /// No description provided for @migraineLonger.
  ///
  /// In en, this message translates to:
  /// **'More than a day'**
  String get migraineLonger;

  /// No description provided for @migraineMedicationYes.
  ///
  /// In en, this message translates to:
  /// **'medication taken'**
  String get migraineMedicationYes;

  /// No description provided for @migraineMedicationNo.
  ///
  /// In en, this message translates to:
  /// **'no medication'**
  String get migraineMedicationNo;

  /// No description provided for @migraineSummaryDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day with a migraine in the last 90 days} other{{days} days with a migraine in the last 90 days}}'**
  String migraineSummaryDays(int days);

  /// No description provided for @migraineSummaryPeriod.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{None during your period or the two days before.} =1{1 of them during your period or the two days before.} other{{days} of them during your period or the two days before.}}'**
  String migraineSummaryPeriod(int days);

  /// No description provided for @migraineSummaryMedication.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{A medication noted on 1 day.} other{A medication noted on {days} days.}}'**
  String migraineSummaryMedication(int days);

  /// No description provided for @migraineSummaryIntensity.
  ///
  /// In en, this message translates to:
  /// **'Most often: {level}.'**
  String migraineSummaryIntensity(String level);

  /// No description provided for @migraineSummaryNote.
  ///
  /// In en, this message translates to:
  /// **'A count of what you ticked, to show a doctor. Nothing is said of causes or treatments.'**
  String get migraineSummaryNote;

  /// No description provided for @partnerShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite my partner'**
  String get partnerShareTitle;

  /// No description provided for @partnerShareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A code to scan. No server.'**
  String get partnerShareSubtitle;

  /// No description provided for @partnerShareIntro.
  ///
  /// In en, this message translates to:
  /// **'A file protected by a password, which you send the way you like.'**
  String get partnerShareIntro;

  /// No description provided for @partnerShareName.
  ///
  /// In en, this message translates to:
  /// **'Give my first name'**
  String get partnerShareName;

  /// No description provided for @partnerShareFertility.
  ///
  /// In en, this message translates to:
  /// **'Share my estimated fertile window'**
  String get partnerShareFertility;

  /// No description provided for @partnerFertilityNote.
  ///
  /// In en, this message translates to:
  /// **'An estimate: neither contraception nor a diagnosis.'**
  String get partnerFertilityNote;

  /// No description provided for @partnerPassword.
  ///
  /// In en, this message translates to:
  /// **'Password of the file'**
  String get partnerPassword;

  /// No description provided for @passwordRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat the password'**
  String get passwordRepeatLabel;

  /// No description provided for @partnerCreate.
  ///
  /// In en, this message translates to:
  /// **'Create the file'**
  String get partnerCreate;

  /// No description provided for @partnerSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'File created'**
  String get partnerSavedTitle;

  /// No description provided for @partnerSavedBody.
  ///
  /// In en, this message translates to:
  /// **'Send it to your partner, and tell them the password in person or by another way than the file.'**
  String get partnerSavedBody;

  /// No description provided for @partnerOpenEntry.
  ///
  /// In en, this message translates to:
  /// **'Open my partner\'s file'**
  String get partnerOpenEntry;

  /// No description provided for @partnerOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'File from a partner'**
  String get partnerOpenTitle;

  /// No description provided for @partnerOpenAction.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get partnerOpenAction;

  /// No description provided for @partnerOpenError.
  ///
  /// In en, this message translates to:
  /// **'This file could not be read: wrong password, or not a file made for a partner.'**
  String get partnerOpenError;

  /// No description provided for @partnerHeader.
  ///
  /// In en, this message translates to:
  /// **'Her cycle'**
  String get partnerHeader;

  /// No description provided for @partnerHeaderOf.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s cycle'**
  String partnerHeaderOf(String name);

  /// No description provided for @partnerReadOnly.
  ///
  /// In en, this message translates to:
  /// **'What she chose to share with you. Nothing here leaves your phone.'**
  String get partnerReadOnly;

  /// No description provided for @partnerDayOfCycle.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of her cycle'**
  String partnerDayOfCycle(int day);

  /// No description provided for @partnerPeriodOngoing.
  ///
  /// In en, this message translates to:
  /// **'Her period is going on'**
  String get partnerPeriodOngoing;

  /// No description provided for @partnerPeriodIn.
  ///
  /// In en, this message translates to:
  /// **'{from, plural, =1{Period in 1 to {to} days} other{Period in {from} to {to} days}}'**
  String partnerPeriodIn(int from, int to);

  /// No description provided for @partnerPeriodExpected.
  ///
  /// In en, this message translates to:
  /// **'Her period may come any day now'**
  String get partnerPeriodExpected;

  /// No description provided for @partnerRange.
  ///
  /// In en, this message translates to:
  /// **'Estimated between {from} and {to}.'**
  String partnerRange(String from, String to);

  /// No description provided for @partnerFertileWindow.
  ///
  /// In en, this message translates to:
  /// **'Estimated fertile window: {from} to {to}'**
  String partnerFertileWindow(String from, String to);

  /// No description provided for @partnerOutdatedTitle.
  ///
  /// In en, this message translates to:
  /// **'These dates are behind'**
  String get partnerOutdatedTitle;

  /// No description provided for @partnerOutdatedBody.
  ///
  /// In en, this message translates to:
  /// **'Ask her to show a new code.'**
  String get partnerOutdatedBody;

  /// No description provided for @partnerUnknownTitle.
  ///
  /// In en, this message translates to:
  /// **'No estimate yet'**
  String get partnerUnknownTitle;

  /// No description provided for @partnerUnknownBody.
  ///
  /// In en, this message translates to:
  /// **'She had not logged a period yet. Scan her code again later.'**
  String get partnerUnknownBody;

  /// No description provided for @partnerPregnant.
  ///
  /// In en, this message translates to:
  /// **'She is pregnant'**
  String get partnerPregnant;

  /// No description provided for @partnerPregnancyCounted.
  ///
  /// In en, this message translates to:
  /// **'counted from the first day of her last period'**
  String get partnerPregnancyCounted;

  /// No description provided for @partnerAfterBirth.
  ///
  /// In en, this message translates to:
  /// **'After the birth'**
  String get partnerAfterBirth;

  /// No description provided for @partnerWeeksSinceBirth.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =0{Less than a week since the birth} =1{1 week since the birth} other{{weeks} weeks since the birth}}'**
  String partnerWeeksSinceBirth(int weeks);

  /// No description provided for @partnerAfterBirthBody.
  ///
  /// In en, this message translates to:
  /// **'Her periods have not come back in her journal yet.'**
  String get partnerAfterBirthBody;

  /// No description provided for @partnerMadeOn.
  ///
  /// In en, this message translates to:
  /// **'Shared on {date}. Scan her code again now and then.'**
  String partnerMadeOn(String date);

  /// No description provided for @partnerReplace.
  ///
  /// In en, this message translates to:
  /// **'Open a file'**
  String get partnerReplace;

  /// No description provided for @partnerLeave.
  ///
  /// In en, this message translates to:
  /// **'Stop following'**
  String get partnerLeave;

  /// No description provided for @pdfSave.
  ///
  /// In en, this message translates to:
  /// **'Save as PDF'**
  String get pdfSave;

  /// No description provided for @pdfSaved.
  ///
  /// In en, this message translates to:
  /// **'Report saved.'**
  String get pdfSaved;

  /// No description provided for @pdfAveragesTitle.
  ///
  /// In en, this message translates to:
  /// **'Averages'**
  String get pdfAveragesTitle;

  /// No description provided for @pdfNoCycle.
  ///
  /// In en, this message translates to:
  /// **'No complete cycle logged yet.'**
  String get pdfNoCycle;

  /// No description provided for @pdfBasis.
  ///
  /// In en, this message translates to:
  /// **'{cycles, plural, =1{Over the last complete cycle.} other{Over the last {cycles} complete cycles.}}'**
  String pdfBasis(int cycles);

  /// No description provided for @pdfMeanCycle.
  ///
  /// In en, this message translates to:
  /// **'Mean cycle length: {days}'**
  String pdfMeanCycle(String days);

  /// No description provided for @pdfCycleRange.
  ///
  /// In en, this message translates to:
  /// **'Shortest cycle: {min} days. Longest: {max} days.'**
  String pdfCycleRange(int min, int max);

  /// No description provided for @pdfMeanPeriod.
  ///
  /// In en, this message translates to:
  /// **'Mean period length: {days}'**
  String pdfMeanPeriod(String days);

  /// No description provided for @pdfCyclesTitle.
  ///
  /// In en, this message translates to:
  /// **'Cycles'**
  String get pdfCyclesTitle;

  /// No description provided for @pdfCycleLine.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}: cycle of {length} days, period of {period} days'**
  String pdfCycleLine(String from, String to, int length, int period);

  /// No description provided for @pdfFooter.
  ///
  /// In en, this message translates to:
  /// **'Made on the phone from what the user logged herself. A list of dates and counts: not a diagnosis.'**
  String get pdfFooter;

  /// No description provided for @autoBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Automatic backup'**
  String get autoBackupTitle;

  /// No description provided for @autoBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Once a day, a file protected by your password is brought up to date in the Files app. Nothing is sent. The file is removed if you delete the app: keep a copy elsewhere too.'**
  String get autoBackupSubtitle;

  /// No description provided for @autoBackupPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Password of the automatic backup'**
  String get autoBackupPasswordTitle;

  /// No description provided for @autoBackupPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'You will need it to restore the backup. There is no way to find it again.'**
  String get autoBackupPasswordBody;

  /// No description provided for @todayBleedingTitle.
  ///
  /// In en, this message translates to:
  /// **'Bleeding today'**
  String get todayBleedingTitle;

  /// No description provided for @kpiFertile.
  ///
  /// In en, this message translates to:
  /// **'Estimated fertile window'**
  String get kpiFertile;

  /// No description provided for @kpiFertileRange.
  ///
  /// In en, this message translates to:
  /// **'{from} – {to}'**
  String kpiFertileRange(String from, String to);

  /// No description provided for @kpiFertileCaption.
  ///
  /// In en, this message translates to:
  /// **'an estimate, not a certainty'**
  String get kpiFertileCaption;

  /// No description provided for @learnTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cycle, in a few words'**
  String get learnTitle;

  /// No description provided for @learnCycle.
  ///
  /// In en, this message translates to:
  /// **'A cycle goes from the first day of your period to the first day of the next one.'**
  String get learnCycle;

  /// No description provided for @learnLength.
  ///
  /// In en, this message translates to:
  /// **'Its length differs from one woman to another, and from one cycle to the next: most often between 24 and 38 days.'**
  String get learnLength;

  /// No description provided for @learnFirstYears.
  ///
  /// In en, this message translates to:
  /// **'In the first years of having periods, irregular cycles are common.'**
  String get learnFirstYears;

  /// No description provided for @learnLogging.
  ///
  /// In en, this message translates to:
  /// **'The more you log, the more the estimate looks like you.'**
  String get learnLogging;

  /// No description provided for @healthImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import from Apple Health'**
  String get healthImportTitle;

  /// No description provided for @healthImportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Copies the period days you already logged there. Read on this phone; nothing is sent.'**
  String get healthImportSubtitle;

  /// No description provided for @healthImportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No period days could be read. You can allow it in the Health app, under Sharing, or log your periods here.'**
  String get healthImportUnavailable;

  /// No description provided for @healthImportDone.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Nothing new: the days found were already in your journal.} =1{1 day of period copied into your journal.} other{{days} days of period copied into your journal.}}'**
  String healthImportDone(int days);

  /// No description provided for @setupTagline.
  ///
  /// In en, this message translates to:
  /// **'See your cycle clearly.'**
  String get setupTagline;

  /// No description provided for @setupExisting.
  ///
  /// In en, this message translates to:
  /// **'I already use Fycle'**
  String get setupExisting;

  /// No description provided for @contraceptionHormonalDetail.
  ///
  /// In en, this message translates to:
  /// **'Pill, implant, hormonal IUD, ring, patch'**
  String get contraceptionHormonalDetail;

  /// No description provided for @contraceptionNonHormonalDetail.
  ///
  /// In en, this message translates to:
  /// **'Copper IUD, condoms, other'**
  String get contraceptionNonHormonalDetail;

  /// No description provided for @kpiRegularity.
  ///
  /// In en, this message translates to:
  /// **'Your cycle'**
  String get kpiRegularity;

  /// No description provided for @kpiRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get kpiRegular;

  /// No description provided for @kpiVariable.
  ///
  /// In en, this message translates to:
  /// **'Variable'**
  String get kpiVariable;

  /// No description provided for @kpiRegularitySoon.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get kpiRegularitySoon;

  /// No description provided for @kpiRegularityNeed.
  ///
  /// In en, this message translates to:
  /// **'from 3 full cycles'**
  String get kpiRegularityNeed;

  /// No description provided for @kpiRegularityGap.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{always the same length} =1{1 day apart} other{{days} days apart}}'**
  String kpiRegularityGap(int days);

  /// No description provided for @partnerInviteScan.
  ///
  /// In en, this message translates to:
  /// **'Scan with the phone camera'**
  String get partnerInviteScan;

  /// No description provided for @partnerInviteWhat.
  ///
  /// In en, this message translates to:
  /// **'Dates and estimates only. Fycle must be on their phone.'**
  String get partnerInviteWhat;

  /// No description provided for @partnerInviteFile.
  ///
  /// In en, this message translates to:
  /// **'Send a file instead'**
  String get partnerInviteFile;

  /// No description provided for @partnerQrLabel.
  ///
  /// In en, this message translates to:
  /// **'Code to scan'**
  String get partnerQrLabel;

  /// No description provided for @partnerLinkErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Unreadable code'**
  String get partnerLinkErrorTitle;

  /// No description provided for @partnerLinkErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Ask her to show a new code.'**
  String get partnerLinkErrorBody;

  /// No description provided for @partnerLinkBusyTitle.
  ///
  /// In en, this message translates to:
  /// **'This phone already follows a cycle'**
  String get partnerLinkBusyTitle;

  /// No description provided for @partnerLinkBusyBody.
  ///
  /// In en, this message translates to:
  /// **'The partner view opens on a phone where Fycle is not set up yet.'**
  String get partnerLinkBusyBody;

  /// No description provided for @comingTitleHers.
  ///
  /// In en, this message translates to:
  /// **'What comes back for you'**
  String get comingTitleHers;

  /// No description provided for @comingTitleCommon.
  ///
  /// In en, this message translates to:
  /// **'Before a period, in general'**
  String get comingTitleCommon;

  /// No description provided for @comingNow.
  ///
  /// In en, this message translates to:
  /// **'Around now'**
  String get comingNow;

  /// No description provided for @comingIn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{In about 1 day} other{In about {days} days}}'**
  String comingIn(int days);

  /// No description provided for @comingDaysBefore.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{the day before} other{{days} days before}}'**
  String comingDaysBefore(int days);

  /// No description provided for @comingDaysRange.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to} days before'**
  String comingDaysRange(int from, int to);

  /// No description provided for @comingLoggedLine.
  ///
  /// In en, this message translates to:
  /// **'{when} · {count} of {total} cycles'**
  String comingLoggedLine(String when, int count, int total);

  /// No description provided for @comingDeclared.
  ///
  /// In en, this message translates to:
  /// **'From what you said'**
  String get comingDeclared;

  /// No description provided for @comingCommonBody.
  ///
  /// In en, this message translates to:
  /// **'Often reported: {signs}.'**
  String comingCommonBody(String signs);

  /// No description provided for @comingCommonHint.
  ///
  /// In en, this message translates to:
  /// **'A general benchmark. Log your signs to see your own.'**
  String get comingCommonHint;

  /// No description provided for @comingLogToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get comingLogToday;

  /// No description provided for @comingLogTooltip.
  ///
  /// In en, this message translates to:
  /// **'Log today: {sign}'**
  String comingLogTooltip(String sign);

  /// No description provided for @setupBeforeTitle.
  ///
  /// In en, this message translates to:
  /// **'Before your period, you often get…'**
  String get setupBeforeTitle;

  /// No description provided for @setupBeforeHint.
  ///
  /// In en, this message translates to:
  /// **'Tick what you recognise.'**
  String get setupBeforeHint;

  /// No description provided for @reminderSignsTitle.
  ///
  /// In en, this message translates to:
  /// **'What comes back'**
  String get reminderSignsTitle;

  /// No description provided for @reminderSignsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Once a cycle, before your usual signs.'**
  String get reminderSignsSubtitle;

  /// No description provided for @notificationSignsBody.
  ///
  /// In en, this message translates to:
  /// **'A note for the days ahead.'**
  String get notificationSignsBody;

  /// No description provided for @catchUpStartedTitle.
  ///
  /// In en, this message translates to:
  /// **'Has your period started?'**
  String get catchUpStartedTitle;

  /// No description provided for @catchUpToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get catchUpToday;

  /// No description provided for @catchUpYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get catchUpYesterday;

  /// No description provided for @catchUpOtherDay.
  ///
  /// In en, this message translates to:
  /// **'Another day'**
  String get catchUpOtherDay;

  /// No description provided for @catchUpNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get catchUpNotYet;

  /// No description provided for @catchUpContinuesTitle.
  ///
  /// In en, this message translates to:
  /// **'Is your period still going on?'**
  String get catchUpContinuesTitle;

  /// No description provided for @catchUpContinuesBody.
  ///
  /// In en, this message translates to:
  /// **'Last day logged: {date}.'**
  String catchUpContinuesBody(String date);

  /// No description provided for @catchUpContinuesYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, today too'**
  String get catchUpContinuesYes;

  /// No description provided for @catchUpContinuesNo.
  ///
  /// In en, this message translates to:
  /// **'It is over'**
  String get catchUpContinuesNo;

  /// No description provided for @catchUpHint.
  ///
  /// In en, this message translates to:
  /// **'You can change any day in the journal.'**
  String get catchUpHint;

  /// No description provided for @todayLogYesterday.
  ///
  /// In en, this message translates to:
  /// **'Log yesterday'**
  String get todayLogYesterday;

  /// No description provided for @dayIntimacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get dayIntimacyTitle;

  /// No description provided for @intimacyUnspecified.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get intimacyUnspecified;

  /// No description provided for @intimacyProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected'**
  String get intimacyProtected;

  /// No description provided for @intimacyUnprotected.
  ///
  /// In en, this message translates to:
  /// **'Unprotected'**
  String get intimacyUnprotected;

  /// No description provided for @symptomPainDuringSex.
  ///
  /// In en, this message translates to:
  /// **'Pain during sex'**
  String get symptomPainDuringSex;

  /// No description provided for @aheadTitle.
  ///
  /// In en, this message translates to:
  /// **'The weeks ahead'**
  String get aheadTitle;

  /// No description provided for @aheadPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period, estimated'**
  String get aheadPeriod;

  /// No description provided for @aheadSigns.
  ///
  /// In en, this message translates to:
  /// **'What comes back for you: {signs}'**
  String aheadSigns(String signs);

  /// No description provided for @aheadFertile.
  ///
  /// In en, this message translates to:
  /// **'Fertile window, estimated'**
  String get aheadFertile;

  /// No description provided for @aheadDesire.
  ///
  /// In en, this message translates to:
  /// **'Desire often higher · {cycles} of {considered} cycles'**
  String aheadDesire(int cycles, int considered);

  /// No description provided for @aheadDates.
  ///
  /// In en, this message translates to:
  /// **'{start} to {end}'**
  String aheadDates(String start, String end);

  /// No description provided for @aheadHint.
  ///
  /// In en, this message translates to:
  /// **'Estimates, to help you plan.'**
  String get aheadHint;

  /// No description provided for @aheadDesireGeneral.
  ///
  /// In en, this message translates to:
  /// **'Desire: in general, a little higher around the middle of the cycle, and very different from one person to the next. Log yours to see your own pattern.'**
  String get aheadDesireGeneral;

  /// No description provided for @sexLifeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sex life'**
  String get sexLifeTitle;

  /// No description provided for @sexLifeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log sex and see when your desire is usually higher.'**
  String get sexLifeSubtitle;

  /// No description provided for @guidesTitle.
  ///
  /// In en, this message translates to:
  /// **'Guides'**
  String get guidesTitle;

  /// No description provided for @guidesIntro.
  ///
  /// In en, this message translates to:
  /// **'Short pages written for you. They replace no appointment.'**
  String get guidesIntro;

  /// No description provided for @guideTopicPerimenopause.
  ///
  /// In en, this message translates to:
  /// **'Perimenopause'**
  String get guideTopicPerimenopause;

  /// No description provided for @guideTopicPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy'**
  String get guideTopicPregnancy;

  /// No description provided for @guideFeaturedTitle.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get guideFeaturedTitle;

  /// No description provided for @guideRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get guideRead;

  /// No description provided for @guideAll.
  ///
  /// In en, this message translates to:
  /// **'All guides'**
  String get guideAll;

  /// No description provided for @guideSeekTitle.
  ///
  /// In en, this message translates to:
  /// **'When to seek advice'**
  String get guideSeekTitle;

  /// No description provided for @guidePendingReview.
  ///
  /// In en, this message translates to:
  /// **'Text awaiting review by a health professional.'**
  String get guidePendingReview;

  /// No description provided for @guideNote.
  ///
  /// In en, this message translates to:
  /// **'General information, not advice about you.'**
  String get guideNote;

  /// No description provided for @guideSourcesPerimenopause.
  ///
  /// In en, this message translates to:
  /// **'Written from the pages of the NHS (United Kingdom) on menopause and perimenopause and on bleeding after menopause, read on 20 November 2026.'**
  String get guideSourcesPerimenopause;

  /// No description provided for @guideSourcesPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Written from the pages of the NHS (United Kingdom) on pregnancy week by week, pregnancy care, the baby\'s movements, bleeding in pregnancy, pre-eclampsia and the body after the birth, read on 20 November 2026.'**
  String get guideSourcesPregnancy;

  /// No description provided for @guidePeriWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'Perimenopause: what is going on?'**
  String get guidePeriWhatTitle;

  /// No description provided for @guidePeriWhatBody.
  ///
  /// In en, this message translates to:
  /// **'A cycle doing whatever it likes, broken nights, a mood on a rollercoaster: what if that was it? The word is scary, the thing is ordinary, and nobody told you.\n\nPerimenopause is the time when periods become irregular, before they stop for good. It comes from a fall in hormone levels.\n\nMenopause is reached after 12 months without a period, when no hormonal contraception is used. It usually happens between 45 and 55, sometimes earlier.\n\nSymptoms usually last 7 to 9 years, sometimes longer, and change over time. They differ a lot from one person to the next: some are hardly affected, others a great deal.\n\nThere is no routine test: a doctor goes by age and symptoms.'**
  String get guidePeriWhatBody;

  /// No description provided for @guidePeriWhatSeek.
  ///
  /// In en, this message translates to:
  /// **'Talk to a doctor if you think you have symptoms and want to know your options.'**
  String get guidePeriWhatSeek;

  /// No description provided for @guidePeriPeriodsTitle.
  ///
  /// In en, this message translates to:
  /// **'My periods are all over the place'**
  String get guidePeriPeriodsTitle;

  /// No description provided for @guidePeriPeriodsBody.
  ///
  /// In en, this message translates to:
  /// **'Twenty-three days, then forty, then a flood: your cycle has not lost its mind, it is changing pace.\n\nA change in periods is usually one of the first signs of perimenopause.\n\nThey may come more often or less often. Bleeding may become heavier or lighter.\n\nIn the end, periods stop altogether.\n\nHormonal contraception can change or stop periods, which makes it harder to tell where you are.\n\nLogging your periods here shows how the gap between them changes over the months.'**
  String get guidePeriPeriodsBody;

  /// No description provided for @guidePeriPeriodsSeek.
  ///
  /// In en, this message translates to:
  /// **'See a doctor if your bleeding pattern has changed and you bleed more than before, or if you bleed after 12 months or more without a period.'**
  String get guidePeriPeriodsSeek;

  /// No description provided for @guidePeriFlushesTitle.
  ///
  /// In en, this message translates to:
  /// **'Hot flushes: the inner radiator'**
  String get guidePeriFlushesTitle;

  /// No description provided for @guidePeriFlushesBody.
  ///
  /// In en, this message translates to:
  /// **'In a meeting, in bed, on the train: the wave rises without warning. You are not the only one opening the window in January.\n\nA hot flush is a sudden feeling of heat, or of cold, in the face, neck and chest. It lasts a few minutes and can come with heavy sweating, a racing heart or dizziness.\n\nAt night, they are called night sweats and can disturb sleep.\n\nWhat the NHS lists as helping day to day: light clothing, a cool bedroom, a cool shower, a fan or a cold drink, less stress, regular exercise, and fewer triggers such as spicy food, caffeine, hot drinks, alcohol and smoking.\n\nTreatments exist: a doctor can go through them with you.'**
  String get guidePeriFlushesBody;

  /// No description provided for @guidePeriFlushesSeek.
  ///
  /// In en, this message translates to:
  /// **'Talk to a doctor if you want to know your options, or if you have palpitations.'**
  String get guidePeriFlushesSeek;

  /// No description provided for @guidePeriSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'Broken nights, wobbly moods, missing words'**
  String get guidePeriSleepTitle;

  /// No description provided for @guidePeriSleepBody.
  ///
  /// In en, this message translates to:
  /// **'You look for your keys, then for the word \"keys\". No, you are not losing your mind.\n\nTrouble falling asleep or staying asleep is common, and often worse with night sweats.\n\nMood swings, low mood or anxiety may come too. So may trouble with memory or concentration, which feels worse after poor sleep.\n\nWhat the NHS lists as helping: regular sleep times, as much rest as you can, regular exercise, relaxing activities such as yoga or meditation, and talking with people going through the same thing.\n\nA talking therapy can help with low mood, anxiety and sleep. A doctor can also suggest treatments.'**
  String get guidePeriSleepBody;

  /// No description provided for @guidePeriSleepSeek.
  ///
  /// In en, this message translates to:
  /// **'Talk to a doctor if you want to know your options. Getting advice early can limit the effects on your health, your relationships and your work.'**
  String get guidePeriSleepSeek;

  /// No description provided for @guidePeriSexTitle.
  ///
  /// In en, this message translates to:
  /// **'Desire that shifts, a body that lags'**
  String get guidePeriSexTitle;

  /// No description provided for @guidePeriSexBody.
  ///
  /// In en, this message translates to:
  /// **'No desire, or desire but it chafes? Desire plays hide and seek, and it says nothing about your relationship, or about you.\n\nA lower sex drive is one of the possible symptoms of perimenopause.\n\nThe vagina may feel dry, burning, irritated or itchy, which can make sex painful. Urinary infections, or signs that feel like one, may also come more often.\n\nThese symptoms can go on after menopause. Solutions exist: a pharmacist or a doctor can suggest some, in private.\n\nA pregnancy is still possible during perimenopause.'**
  String get guidePeriSexBody;

  /// No description provided for @guidePeriSexSeek.
  ///
  /// In en, this message translates to:
  /// **'Talk to a pharmacist or a doctor to find what suits you. You can log dryness and pain during sex in your journal to show them.'**
  String get guidePeriSexSeek;

  /// No description provided for @guidePeriSeekTitle.
  ///
  /// In en, this message translates to:
  /// **'When to see a doctor'**
  String get guidePeriSeekTitle;

  /// No description provided for @guidePeriSeekBody.
  ///
  /// In en, this message translates to:
  /// **'See a doctor, without urgency, if:\n\n• you think you have symptoms of perimenopause and want to know your options;\n\n• you have palpitations;\n\n• you still have periods, but the pattern has changed and you bleed more than before;\n\n• you have had no period for 12 months or more and you bleed, even once, even a little, even as pink or brown discharge.\n\nBleeding after menopause is usually not serious, but it always needs checking.'**
  String get guidePeriSeekBody;

  /// No description provided for @guidePeriSeekSeek.
  ///
  /// In en, this message translates to:
  /// **'This page replaces no appointment: if in doubt, ask a health professional.'**
  String get guidePeriSeekSeek;

  /// No description provided for @guidePregFirstTitle.
  ///
  /// In en, this message translates to:
  /// **'First trimester'**
  String get guidePregFirstTitle;

  /// No description provided for @guidePregFirstBody.
  ///
  /// In en, this message translates to:
  /// **'A pregnancy is counted from the first day of the last period. The first trimester runs up to week 12.\n\nA missed period is often one of the first signs. Others may come: nausea at any time of day, sore breasts, tiredness, needing to pee more often, cramps like period pains, bloating, a stronger sense of smell. Some feel nothing at all.\n\nA first appointment with a midwife or a doctor is usually held in these weeks: ask yours when.'**
  String get guidePregFirstBody;

  /// No description provided for @guidePregFirstSeek.
  ///
  /// In en, this message translates to:
  /// **'Any bleeding during a pregnancy should be reported to a midwife or a doctor, even light.'**
  String get guidePregFirstSeek;

  /// No description provided for @guidePregSecondTitle.
  ///
  /// In en, this message translates to:
  /// **'Second trimester'**
  String get guidePregSecondTitle;

  /// No description provided for @guidePregSecondBody.
  ///
  /// In en, this message translates to:
  /// **'From week 13 to week 27. The hardest symptoms of the first weeks have usually eased.\n\nWhat may come: a bump that starts to show, gums that swell or bleed, nosebleeds, leg cramps, dizziness, headaches, swollen hands and feet.\n\nThe baby\'s movements are usually first felt between 16 and 24 weeks, often after 20 weeks for a first baby.'**
  String get guidePregSecondBody;

  /// No description provided for @guidePregSecondSeek.
  ///
  /// In en, this message translates to:
  /// **'Tell your midwife if you have felt no movement by 24 weeks. A severe headache, vision problems or sudden swelling must be checked at once.'**
  String get guidePregSecondSeek;

  /// No description provided for @guidePregThirdTitle.
  ///
  /// In en, this message translates to:
  /// **'Third trimester'**
  String get guidePregThirdTitle;

  /// No description provided for @guidePregThirdBody.
  ///
  /// In en, this message translates to:
  /// **'From week 28 to the birth.\n\nWhat may come: heartburn, backache, cramps, trouble sleeping, feeling hot, swollen ankles and feet.\n\nThere is no set number of movements to count each day. What matters is your baby\'s usual pattern: you should feel movements right up to the birth, and during it.'**
  String get guidePregThirdBody;

  /// No description provided for @guidePregThirdSeek.
  ///
  /// In en, this message translates to:
  /// **'Call your midwife or maternity unit at once, day or night, if your baby moves less than usual, if you no longer feel it move, or if its pattern changes. Do not wait until the next day.'**
  String get guidePregThirdSeek;

  /// No description provided for @guidePregUrgentTitle.
  ///
  /// In en, this message translates to:
  /// **'Signs not to wait on'**
  String get guidePregUrgentTitle;

  /// No description provided for @guidePregUrgentBody.
  ///
  /// In en, this message translates to:
  /// **'Call the emergency services if you are bleeding and you also have: severe tummy pain, pain in the shoulder, nausea, feeling faint or dizzy, a loss of consciousness, or bleeding so heavy that it soaks a pad soon after you put it on.\n\nContact your maternity unit, midwife or doctor at once if:\n\n• you bleed, even lightly;\n\n• your baby moves less than usual, you no longer feel it move, or its pattern changes;\n\n• you have a severe headache that simple painkillers do not ease;\n\n• your vision is blurred or you see flashing lights;\n\n• you have pain just below the ribs;\n\n• your face, hands or feet swell suddenly;\n\n• you feel very unwell.'**
  String get guidePregUrgentBody;

  /// No description provided for @guidePregUrgentSeek.
  ///
  /// In en, this message translates to:
  /// **'This list is not complete. If something worries you, call without waiting for your next appointment.'**
  String get guidePregUrgentSeek;

  /// No description provided for @guidePregCareTitle.
  ///
  /// In en, this message translates to:
  /// **'What the appointments are for'**
  String get guidePregCareTitle;

  /// No description provided for @guidePregCareBody.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy care is there to keep you and your baby as healthy as possible. It is usually given by a midwife, and by a doctor when needed.\n\nAt a first, longer appointment, you are asked about your health, the date of your last period, earlier pregnancies and your daily life.\n\nAt most appointments: your blood pressure is taken, your urine is tested, and later your bump is measured to follow the baby\'s growth. Blood tests and ultrasound scans are offered at set times.\n\nHow many appointments and scans there are, and when, depends on the country and on your situation.'**
  String get guidePregCareBody;

  /// No description provided for @guidePregCareSeek.
  ///
  /// In en, this message translates to:
  /// **'You can contact those who follow your pregnancy at any time if you are worried, without waiting for the next appointment.'**
  String get guidePregCareSeek;

  /// No description provided for @guidePregAfterTitle.
  ///
  /// In en, this message translates to:
  /// **'After the birth: bleeding and periods'**
  String get guidePregAfterTitle;

  /// No description provided for @guidePregAfterBody.
  ///
  /// In en, this message translates to:
  /// **'After the birth, you bleed from the vagina: heavily at first, then less and less, turning brownish, for a few weeks. This bleeding is not a period.\n\nWhen periods come back differs for everyone. With bottle feeding, or mixed feeding, the first period can come as soon as 5 to 6 weeks after the birth. With full breastfeeding, nights included, periods may not come back until you breastfeed less.\n\nA pregnancy is possible from 3 weeks after the birth, even while breastfeeding and before periods are back.\n\nA check-up is usually held 6 to 8 weeks after the birth: a good time to talk about your body and your mood.'**
  String get guidePregAfterBody;

  /// No description provided for @guidePregAfterSeek.
  ///
  /// In en, this message translates to:
  /// **'Tell a midwife or a doctor at once if you have: sudden or very heavy bleeding, large clots, a fever with a sore tummy, a headache with vision changes or vomiting, pain or swelling in one calf, chest pain or trouble breathing.'**
  String get guidePregAfterSeek;

  /// No description provided for @readingTitle.
  ///
  /// In en, this message translates to:
  /// **'Further reading'**
  String get readingTitle;

  /// No description provided for @readingNote.
  ///
  /// In en, this message translates to:
  /// **'Opens in your browser. The site will see your visit, as with any web page.'**
  String get readingNote;

  /// No description provided for @readingTopicCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle and periods'**
  String get readingTopicCycle;

  /// No description provided for @readingTopicSexuality.
  ///
  /// In en, this message translates to:
  /// **'Sex and pleasure'**
  String get readingTopicSexuality;

  /// No description provided for @readingTopicContraception.
  ///
  /// In en, this message translates to:
  /// **'Contraception'**
  String get readingTopicContraception;

  /// No description provided for @readingTopicFertility.
  ///
  /// In en, this message translates to:
  /// **'Fertility'**
  String get readingTopicFertility;

  /// No description provided for @linksCycle.
  ///
  /// In en, this message translates to:
  /// **'Periods|NHS|https://www.nhs.uk/conditions/periods/\nPeriod pain|NHS|https://www.nhs.uk/symptoms/period-pain/\nPMS (premenstrual syndrome)|NHS|https://www.nhs.uk/conditions/pre-menstrual-syndrome/\nEndometriosis|NHS|https://www.nhs.uk/conditions/endometriosis/\nThrush|NHS|https://www.nhs.uk/conditions/thrush-in-men-and-women/'**
  String get linksCycle;

  /// No description provided for @linksSexuality.
  ///
  /// In en, this message translates to:
  /// **'Orgasms and pleasure|Brook|https://www.brook.org.uk/your-life/orgasms/\nMasturbation|Brook|https://www.brook.org.uk/your-life/masturbation/\nAnal sex|Brook|https://www.brook.org.uk/your-life/anal-sex/\nPainful sex|Brook|https://www.brook.org.uk/your-life/painful-sex/\nLow sex drive|NHS|https://www.nhs.uk/conditions/loss-of-libido/\nVaginal dryness|NHS|https://www.nhs.uk/conditions/vaginal-dryness/\nSexually transmitted infections|NHS|https://www.nhs.uk/conditions/sexually-transmitted-infections-stis/\nSexual health|World Health Organization|https://www.who.int/health-topics/sexual-health'**
  String get linksSexuality;

  /// No description provided for @linksContraception.
  ///
  /// In en, this message translates to:
  /// **'Contraception|NHS|https://www.nhs.uk/contraception/\nEmergency contraception|NHS|https://www.nhs.uk/contraception/emergency-contraception/'**
  String get linksContraception;

  /// No description provided for @linksFertility.
  ///
  /// In en, this message translates to:
  /// **'Trying for a baby|NHS|https://www.nhs.uk/pregnancy/trying-for-a-baby/\nInfertility|NHS|https://www.nhs.uk/conditions/infertility/'**
  String get linksFertility;

  /// No description provided for @linksPerimenopause.
  ///
  /// In en, this message translates to:
  /// **'Menopause and perimenopause|NHS|https://www.nhs.uk/conditions/menopause/'**
  String get linksPerimenopause;

  /// No description provided for @linksPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy|NHS|https://www.nhs.uk/pregnancy/\nSex and contraception after birth|NHS|https://www.nhs.uk/conditions/baby/support-and-services/sex-and-contraception-after-birth/'**
  String get linksPregnancy;

  /// No description provided for @guideIntOrgasmTitle.
  ///
  /// In en, this message translates to:
  /// **'Orgasm: all your questions'**
  String get guideIntOrgasmTitle;

  /// No description provided for @guideIntOrgasmBody.
  ///
  /// In en, this message translates to:
  /// **'Fireworks for some, a slow wave for others, sometimes a quiet shiver: orgasm has a thousand faces, and each is worth the trip.\n\nFor most women, it all starts with the clitoris. What you see is only the tip: it extends inside, on either side of the vagina. That is why a hand, a tongue or a toy alongside penetration opens so many doors.\n\nVaginal or clitoral? It is the same organ, reached by different routes, and each route has its own scenery. Simultaneous, multiple, loud, silent: so many variations to taste over time.\n\nThe playground is wide: a slow build you draw out, the edge where you pause and start again, longer breaths, hips that move. Explore, compare, and keep what does the most for you.'**
  String get guideIntOrgasmBody;

  /// No description provided for @guideIntNoOrgasmTitle.
  ///
  /// In en, this message translates to:
  /// **'I can\'t come: so what?'**
  String get guideIntNoOrgasmTitle;

  /// No description provided for @guideIntNoOrgasmBody.
  ///
  /// In en, this message translates to:
  /// **'Orgasm takes its time, or does not come? Good news: pleasure is already there, and there is a lot to explore along the way.\n\nMany women rarely or never climax from penetration alone. It is anatomy: the clitoris is the centre of the game, and it likes direct attention.\n\nPleasure likes room. Time with no clock, a light you like, music, a bath beforehand: anything that brings your attention back into your body opens the way.\n\nGo scouting, alone, out of curiosity: which area, which pressure, which rhythm brings the warmth up? Stay with what feels good and let the sensation grow, with no goal to reach. Then share the map: show, guide, tell.'**
  String get guideIntNoOrgasmBody;

  /// No description provided for @guideIntSoloTitle.
  ///
  /// In en, this message translates to:
  /// **'Touching yourself: the manual nobody gave you'**
  String get guideIntSoloTitle;

  /// No description provided for @guideIntSoloBody.
  ///
  /// In en, this message translates to:
  /// **'Touching yourself is setting out to discover your own pleasure. Almost everyone does it, and it is the surest way to know what you like.\n\nEvery method is a good one. Fingers, the palm, the shower jet, a pillow, a toy: the clitoris likes steadiness more than force, and often the edges more than the centre.\n\nPlay with pressure, rhythm, position. Add lubricant: the sensations change completely. Explore elsewhere too: breasts, inner thighs, the entrance of the vagina.\n\nInvite your imagination: a memory, a scenario, something to read, a voice. Five minutes before sleep or an hour just for you, on your period or not, alone or with a partner watching: yours to compose.'**
  String get guideIntSoloBody;

  /// No description provided for @guideIntPeriodSexTitle.
  ///
  /// In en, this message translates to:
  /// **'Sex on your period: yes, and here is how'**
  String get guideIntPeriodSexTitle;

  /// No description provided for @guideIntPeriodSexBody.
  ///
  /// In en, this message translates to:
  /// **'Many want it, and desire sometimes rises right then. A period has sensations of its own, worth discovering.\n\nFor the setting: a dark towel on the bed, or a shower for two, where the water takes care of everything. Tampons and cups come out before penetration.\n\nBlood adds glide, the lower belly is more sensitive, and some say an orgasm relaxes their belly. Touch alone, without penetration, is also something to explore on those days.\n\nTo bring it up, one sentence is enough: \"I have my period, and I want you.\" The rest is invented together.'**
  String get guideIntPeriodSexBody;

  /// No description provided for @guideIntAnalTitle.
  ///
  /// In en, this message translates to:
  /// **'Anal sex: wanting it, getting ready, staying comfortable'**
  String get guideIntAnalTitle;

  /// No description provided for @guideIntAnalBody.
  ///
  /// In en, this message translates to:
  /// **'Curious? The anus is very rich in nerve endings, and exploring it can open a whole other range of sensations.\n\nIt does not lubricate by itself and likes to be given time. So: plenty of lubricant, and start on the outside, with touch and massage. Then a finger, or a small toy with a flared base.\n\nBreathe, and push out slightly at the moment of entry: the muscle opens. Set the pace, choose a position where you control the depth, and add clitoral touch: the sensations answer each other.\n\nPleasure is the compass: any discomfort, and you slow down, add lubricant, change the angle. A shower beforehand is enough to feel at ease.\n\nAnd exploring goes both ways: your partner may be curious too.'**
  String get guideIntAnalBody;

  /// No description provided for @guideIntLubeTitle.
  ///
  /// In en, this message translates to:
  /// **'Lube: the best friend nobody dares to buy'**
  String get guideIntLubeTitle;

  /// No description provided for @guideIntLubeBody.
  ///
  /// In en, this message translates to:
  /// **'It is what turns \"fine\" into \"more\". A bottle of lubricant is a pleasure accessory in its own right.\n\nWater-based: goes with everything, dries faster, just add more. Silicone-based: glides for a long time, perfect in the shower and for anal, but not with silicone toys. Oils: a treat for massage, but they damage the latex of condoms.\n\nTry it everywhere: for touch, alone or together, on a toy, for penetration, and always for anal. Many find that everything becomes softer, slower, more precise.\n\nExperiment: textures, warming or cooling effects, how much. On you and on your partner, with the bottle within reach and not at the back of the drawer.'**
  String get guideIntLubeBody;

  /// No description provided for @guideIntDesireCycleTitle.
  ///
  /// In en, this message translates to:
  /// **'Your desire has its seasons'**
  String get guideIntDesireCycleTitle;

  /// No description provided for @guideIntDesireCycleBody.
  ///
  /// In en, this message translates to:
  /// **'Some days you could climb the walls, others you want softness. Your cycle often has something to do with it, and that is ground to explore.\n\nMany women feel their desire rise around the middle of the cycle. Others peak just before their period, or during it. Each moment has its colour: more fiery, more tender, more sensitive.\n\nYours can be read in your journal: log your desire for a few cycles, and the app shows your high days. Enough to plan an evening, a weekend, or a date with yourself.\n\nNotice also what changes from one week to the next: what turns you on, the touch you prefer, how sensitive your skin is. You may discover several sides of your desire.'**
  String get guideIntDesireCycleBody;

  /// No description provided for @guideIntSquirtingTitle.
  ///
  /// In en, this message translates to:
  /// **'Squirting: what is known, what is fantasy'**
  String get guideIntSquirtingTitle;

  /// No description provided for @guideIntSquirtingBody.
  ///
  /// In en, this message translates to:
  /// **'A star on screen, a mystery in bedrooms: female ejaculation intrigues, and it can be explored out of plain curiosity.\n\nSome women release fluid at a moment of intense pleasure, sometimes a lot, sometimes a few drops. Others never do. Researchers do not all agree on what it contains or where exactly it comes from.\n\nThe lead most often mentioned: the front wall of the vagina, a few centimetres from the entrance, stimulated with curled fingers or a curved toy, while the clitoris is not forgotten. An urge to pee may show up: letting go is part of the experience.\n\nA towel on the bed, time, and no expectation: whether fluid comes or not, you will have explored an area with a lot to offer.'**
  String get guideIntSquirtingBody;

  /// No description provided for @guideIntPainTitle.
  ///
  /// In en, this message translates to:
  /// **'When it hurts'**
  String get guideIntPainTitle;

  /// No description provided for @guideIntPainBody.
  ///
  /// In en, this message translates to:
  /// **'Pleasure needs comfort. When it catches, pulls or hurts, there is almost always a lead to explore to find softness again.\n\nMost often it is a matter of time and glide: more touch beforehand, more lubricant, penetration later and less deep. Slowing down, changing the angle, adding lubricant often changes everything.\n\nPositions matter: the ones where you set the rhythm and the depth yourself, the ones on your side, which are gentler. And penetration is only one option among others: hands, mouths and toys offer a whole world.\n\nSometimes the body closes by itself, or the pain is deep and returns at certain times of the cycle. Then it is no longer about technique, and a health professional can help you find comfort again.'**
  String get guideIntPainBody;

  /// No description provided for @guideIntTearsTitle.
  ///
  /// In en, this message translates to:
  /// **'Crying after sex'**
  String get guideIntTearsTitle;

  /// No description provided for @guideIntTearsBody.
  ///
  /// In en, this message translates to:
  /// **'It was good, and yet the tears come. Or a wave of emotion arrives all at once, for no clear reason.\n\nIt happens to many people. After a strong build-up, the body comes down: the tension lets go, and sometimes it overflows. Pleasure stirs far more than the skin.\n\nYou can welcome it as one more sensation: breathe, let it pass, feel what relaxes. Some find in it a moment of great tenderness.\n\nTogether, a few words are enough: \"it is just overflowing\". Arms, a blanket, silence or a fit of giggles: explore what best prolongs the moment.'**
  String get guideIntTearsBody;

  /// No description provided for @guideIntSayItTitle.
  ///
  /// In en, this message translates to:
  /// **'Saying what you like, and what you don\'t'**
  String get guideIntSayItTitle;

  /// No description provided for @guideIntSayItBody.
  ///
  /// In en, this message translates to:
  /// **'Saying what you like is a game that makes everything better. And \"a bit to the left\" never killed the mood.\n\nThe simplest way: guide in the moment. A hand over theirs, a \"yes, like that\", a \"more gently\". Short words and sighs work better than long speeches.\n\nFor new wishes, pick a quiet moment: in the car, on a walk, by message. \"I love it when you…\", \"I would like to try…\", \"and you, what would you like?\"\n\nYou can also make a game of it: each writes down three wishes, you swap, and you keep the ones that make you both smile. One person\'s curiosity feeds the other\'s.'**
  String get guideIntSayItBody;

  /// No description provided for @guideIntNoDesireTitle.
  ///
  /// In en, this message translates to:
  /// **'No desire at all: where to start again'**
  String get guideIntNoDesireTitle;

  /// No description provided for @guideIntNoDesireBody.
  ///
  /// In en, this message translates to:
  /// **'Desire has its eclipses: it is one of the most widely shared subjects. And there are a thousand ways to invite it back.\n\nFor many women, desire does not fall from the sky: it comes along the way, once touching has started. Desire can follow pleasure, not only come before it.\n\nDesire needs room: sleep, time for yourself, a body you look after, a head that is a little emptier. Everything that does you good prepares the ground.\n\nLeads to explore: massages with nothing planned after, a bath for two, an erotic story or podcast, a new place, time alone with your body. Follow what wakes your curiosity, even a little.'**
  String get guideIntNoDesireBody;

  /// No description provided for @guideIntAfterBabyTitle.
  ///
  /// In en, this message translates to:
  /// **'After a baby: sex comes back, or not just yet'**
  String get guideIntAfterBabyTitle;

  /// No description provided for @guideIntAfterBabyBody.
  ///
  /// In en, this message translates to:
  /// **'Between broken nights, a body that has changed and a baby attached to you, desire sometimes takes its time. When it returns, there is a sexuality to rediscover.\n\nEveryone has her own calendar: a few weeks for some, several months for others. Your desire gives the signal.\n\nYour body has new sensations to show you. It often lubricates less, especially when breastfeeding: lubricant becomes an ally. Start with touch, set the pace, explore what has changed and what is even better.\n\nTogether, tenderness with nothing planned after makes the bridge: massages, skin against skin, long kisses. You get to know each other again, and desire often follows.'**
  String get guideIntAfterBabyBody;

  /// No description provided for @guideIntMidlifeTitle.
  ///
  /// In en, this message translates to:
  /// **'Perimenopause: sex changes its rules'**
  String get guideIntMidlifeTitle;

  /// No description provided for @guideIntMidlifeBody.
  ///
  /// In en, this message translates to:
  /// **'In perimenopause, desire plays hide and seek and the body changes its rhythm. For many, it is also the start of a freer sexuality.\n\nWhat changes: it often takes more time, more touch, and lubricant without counting. What does not change: your ability to feel pleasure.\n\nMany women say so: you know what you like, you dare to say it, you want to try things. Toys, new kinds of touch, new times of day: the ground widens.\n\nTaking your time becomes a pleasure in itself: foreplay that lasts, massages, a slowness that builds desire. And better rested nights do the rest.'**
  String get guideIntMidlifeBody;

  /// No description provided for @guideIntOnScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Trying for a baby: when sex becomes a schedule'**
  String get guideIntOnScheduleTitle;

  /// No description provided for @guideIntOnScheduleBody.
  ///
  /// In en, this message translates to:
  /// **'At first it was exciting. Three months later, it is \"tonight, we have to\". Pleasure can take back all its place.\n\nIt is very common: the calendar takes over, for you and for your partner. The good news is that desire comes back as soon as you make room for it again.\n\nBring back some play: another place, another time of day, a date prepared like a first one, touch that leads nowhere in particular. The days on the calendar can become evenings you look forward to.\n\nAnd in between, moments with nothing at stake, for pleasure alone. \"I want you\": that sentence changes the whole mood.'**
  String get guideIntOnScheduleBody;

  /// No description provided for @guideTopicIntimacy.
  ///
  /// In en, this message translates to:
  /// **'Intimacy'**
  String get guideTopicIntimacy;

  /// No description provided for @guideSourcesIntimacy.
  ///
  /// In en, this message translates to:
  /// **'Written for the app, in the tone of a magazine. What touches on safety will be reviewed by a health professional.'**
  String get guideSourcesIntimacy;

  /// Short name of the tab showing the page of recent press articles.
  ///
  /// In en, this message translates to:
  /// **'Newsstand'**
  String get tabKiosk;

  /// Shown in place of the page of press articles when it cannot be loaded.
  ///
  /// In en, this message translates to:
  /// **'The newsstand could not be loaded. Check your connection and try again.'**
  String get kioskOffline;

  /// No description provided for @kioskNote.
  ///
  /// In en, this message translates to:
  /// **'Picked automatically from the press: nobody has read these articles for you, and none is medical advice.'**
  String get kioskNote;

  /// No description provided for @phaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cycle today'**
  String get phaseTitle;

  /// No description provided for @phaseEstimated.
  ///
  /// In en, this message translates to:
  /// **'{phase} · estimate'**
  String phaseEstimated(String phase);

  /// No description provided for @phaseHormones.
  ///
  /// In en, this message translates to:
  /// **'Hormones'**
  String get phaseHormones;

  /// No description provided for @phaseMood.
  ///
  /// In en, this message translates to:
  /// **'Mood and energy'**
  String get phaseMood;

  /// No description provided for @phaseBody.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get phaseBody;

  /// No description provided for @phaseTip.
  ///
  /// In en, this message translates to:
  /// **'Today\'s tip'**
  String get phaseTip;

  /// No description provided for @phaseTipYours.
  ///
  /// In en, this message translates to:
  /// **'Today\'s tip, from your journal'**
  String get phaseTipYours;

  /// No description provided for @tipPain.
  ///
  /// In en, this message translates to:
  /// **'Belly pain today: warmth on it, a hot-water bottle or a bath, eases many women. Moving gently often helps too.'**
  String get tipPain;

  /// No description provided for @tipHeadache.
  ///
  /// In en, this message translates to:
  /// **'Headache: drinking water and a quiet moment away from screens and bright light often help.'**
  String get tipHeadache;

  /// No description provided for @tipNightSweats.
  ///
  /// In en, this message translates to:
  /// **'Night sweats or hot flashes: a cool bedroom, cotton sheets and layers that come off easily often make the night easier.'**
  String get tipNightSweats;

  /// No description provided for @tipPoorSleep.
  ///
  /// In en, this message translates to:
  /// **'After a bad night: daylight in the morning and a regular bedtime often help the next one.'**
  String get tipPoorSleep;

  /// No description provided for @tipFatigue.
  ///
  /// In en, this message translates to:
  /// **'Tired today: lighten what can be lightened, and go to bed a little earlier if you can. It is not laziness.'**
  String get tipFatigue;

  /// No description provided for @tipBackPain.
  ///
  /// In en, this message translates to:
  /// **'Back pain: warmth on the lower back and a few gentle stretches often feel good.'**
  String get tipBackPain;

  /// No description provided for @tipBloating.
  ///
  /// In en, this message translates to:
  /// **'Bloated: eating slowly and a short walk after a meal often bring relief.'**
  String get tipBloating;

  /// No description provided for @tipNausea.
  ///
  /// In en, this message translates to:
  /// **'Nausea: small amounts, more often, usually go down better than one big meal.'**
  String get tipNausea;

  /// No description provided for @tipBreastTenderness.
  ///
  /// In en, this message translates to:
  /// **'Tender breasts: a soft bra without underwire is often more comfortable on these days.'**
  String get tipBreastTenderness;

  /// No description provided for @tipLowMood.
  ///
  /// In en, this message translates to:
  /// **'A heavy day: ten minutes of walking outside, or a few words with someone you trust, often lighten it a little.'**
  String get tipLowMood;

  /// No description provided for @phaseMore.
  ///
  /// In en, this message translates to:
  /// **'Decode'**
  String get phaseMore;

  /// No description provided for @phaseLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get phaseLess;

  /// No description provided for @phaseNote.
  ///
  /// In en, this message translates to:
  /// **'General benchmarks, awaiting review by a health professional. Every body is different: yours may not follow them.'**
  String get phaseNote;

  /// No description provided for @phaseYours.
  ///
  /// In en, this message translates to:
  /// **'Around this day, you have often logged: {signs}.'**
  String phaseYours(String signs);

  /// No description provided for @phasePerimenopause.
  ///
  /// In en, this message translates to:
  /// **'With a cycle that is changing, hormones follow this pattern less closely: take it as a rough guide.'**
  String get phasePerimenopause;

  /// No description provided for @phaseConceive.
  ///
  /// In en, this message translates to:
  /// **'Your estimated fertile window is shown on the ring above.'**
  String get phaseConceive;

  /// No description provided for @phaseDiscovering.
  ///
  /// In en, this message translates to:
  /// **'First cycles are often irregular: they can take a few years to settle.'**
  String get phaseDiscovering;

  /// No description provided for @phasePeriodName.
  ///
  /// In en, this message translates to:
  /// **'Your period'**
  String get phasePeriodName;

  /// No description provided for @phasePeriodHormones.
  ///
  /// In en, this message translates to:
  /// **'Oestrogen and progesterone are at their lowest. That drop is what starts the bleeding.'**
  String get phasePeriodHormones;

  /// No description provided for @phasePeriodMood.
  ///
  /// In en, this message translates to:
  /// **'Energy is often lower on the first days, then climbs back as the days go by.'**
  String get phasePeriodMood;

  /// No description provided for @phasePeriodBody.
  ///
  /// In en, this message translates to:
  /// **'Cramps in the belly or the lower back are common, mostly on the first two days: the uterus contracts to shed its lining.'**
  String get phasePeriodBody;

  /// No description provided for @phasePeriodTip1.
  ///
  /// In en, this message translates to:
  /// **'Warmth on the belly, a hot-water bottle or a bath: it helps many women.'**
  String get phasePeriodTip1;

  /// No description provided for @phasePeriodTip2.
  ///
  /// In en, this message translates to:
  /// **'Moving gently, walking or stretching, often helps more than staying still.'**
  String get phasePeriodTip2;

  /// No description provided for @phasePeriodTip3.
  ///
  /// In en, this message translates to:
  /// **'A slower day is not a wasted day. If you can, keep the heavy stuff for later in the week.'**
  String get phasePeriodTip3;

  /// No description provided for @phaseAfterName.
  ///
  /// In en, this message translates to:
  /// **'After your period'**
  String get phaseAfterName;

  /// No description provided for @phaseAfterHormones.
  ///
  /// In en, this message translates to:
  /// **'Oestrogen rises day after day while an egg matures in an ovary.'**
  String get phaseAfterHormones;

  /// No description provided for @phaseAfterMood.
  ///
  /// In en, this message translates to:
  /// **'Many describe more energy, a clearer head and a lighter mood.'**
  String get phaseAfterMood;

  /// No description provided for @phaseAfterBody.
  ///
  /// In en, this message translates to:
  /// **'Often the quietest days for the body: fewer aches, skin often clearer.'**
  String get phaseAfterBody;

  /// No description provided for @phaseAfterTip1.
  ///
  /// In en, this message translates to:
  /// **'A good week to start what you kept putting off.'**
  String get phaseAfterTip1;

  /// No description provided for @phaseAfterTip2.
  ///
  /// In en, this message translates to:
  /// **'If you like sport, this is often when effort feels easiest.'**
  String get phaseAfterTip2;

  /// No description provided for @phaseAfterTip3.
  ///
  /// In en, this message translates to:
  /// **'Feeling good? Log it too: the journal is not only for bad days.'**
  String get phaseAfterTip3;

  /// No description provided for @phaseMidName.
  ///
  /// In en, this message translates to:
  /// **'Middle of your cycle'**
  String get phaseMidName;

  /// No description provided for @phaseMidHormones.
  ///
  /// In en, this message translates to:
  /// **'Oestrogen is at its highest, then a surge of another hormone, LH, triggers ovulation. Its day is only an estimate here.'**
  String get phaseMidHormones;

  /// No description provided for @phaseMidMood.
  ///
  /// In en, this message translates to:
  /// **'Energy and confidence are often at their highest around these days. Not for everyone, and not every cycle.'**
  String get phaseMidMood;

  /// No description provided for @phaseMidBody.
  ///
  /// In en, this message translates to:
  /// **'Clearer, stretchy discharge is common. Some feel a twinge on one side of the lower belly.'**
  String get phaseMidBody;

  /// No description provided for @phaseMidTip1.
  ///
  /// In en, this message translates to:
  /// **'Feel like seeing people? These are often the days for it.'**
  String get phaseMidTip1;

  /// No description provided for @phaseMidTip2.
  ///
  /// In en, this message translates to:
  /// **'Notice how your discharge changes: it is one of the clearest signals of the cycle.'**
  String get phaseMidTip2;

  /// No description provided for @phaseMidTip3.
  ///
  /// In en, this message translates to:
  /// **'A good moment for what takes nerve: a talk, a request, a first time at something.'**
  String get phaseMidTip3;

  /// No description provided for @phaseSecondName.
  ///
  /// In en, this message translates to:
  /// **'Second part of your cycle'**
  String get phaseSecondName;

  /// No description provided for @phaseSecondHormones.
  ///
  /// In en, this message translates to:
  /// **'When ovulation has taken place, progesterone takes over and prepares the lining of the uterus. Oestrogen stays moderate.'**
  String get phaseSecondHormones;

  /// No description provided for @phaseSecondMood.
  ///
  /// In en, this message translates to:
  /// **'Many feel calmer, more inward. Energy often comes down a notch.'**
  String get phaseSecondMood;

  /// No description provided for @phaseSecondBody.
  ///
  /// In en, this message translates to:
  /// **'Body temperature is often slightly higher. Tender breasts, more appetite or lighter sleep are common.'**
  String get phaseSecondBody;

  /// No description provided for @phaseSecondTip1.
  ///
  /// In en, this message translates to:
  /// **'Hungrier than usual? Common in this part of the cycle, and no lack of willpower.'**
  String get phaseSecondTip1;

  /// No description provided for @phaseSecondTip2.
  ///
  /// In en, this message translates to:
  /// **'A regular bedtime helps when sleep gets lighter.'**
  String get phaseSecondTip2;

  /// No description provided for @phaseSecondTip3.
  ///
  /// In en, this message translates to:
  /// **'A good time to finish what is under way rather than start something new.'**
  String get phaseSecondTip3;

  /// No description provided for @phaseBeforeName.
  ///
  /// In en, this message translates to:
  /// **'Before your period'**
  String get phaseBeforeName;

  /// No description provided for @phaseBeforeHormones.
  ///
  /// In en, this message translates to:
  /// **'Without a pregnancy, progesterone and oestrogen fall. That drop is behind most of what is felt these days.'**
  String get phaseBeforeHormones;

  /// No description provided for @phaseBeforeMood.
  ///
  /// In en, this message translates to:
  /// **'Irritability, low mood, tears close to the surface: common, and it passes when the period comes.'**
  String get phaseBeforeMood;

  /// No description provided for @phaseBeforeBody.
  ///
  /// In en, this message translates to:
  /// **'Bloating, tender breasts, headaches, tiredness, spots: common too.'**
  String get phaseBeforeBody;

  /// No description provided for @phaseBeforeTip1.
  ///
  /// In en, this message translates to:
  /// **'What you feel is real, and it has a cause. No need to blame yourself for it.'**
  String get phaseBeforeTip1;

  /// No description provided for @phaseBeforeTip2.
  ///
  /// In en, this message translates to:
  /// **'Get your bag ready: your period is estimated soon.'**
  String get phaseBeforeTip2;

  /// No description provided for @phaseBeforeTip3.
  ///
  /// In en, this message translates to:
  /// **'Lighter plans, earlier nights: these days often ask for it.'**
  String get phaseBeforeTip3;

  /// No description provided for @partnerShareDesire.
  ///
  /// In en, this message translates to:
  /// **'Share the days my desire is often higher'**
  String get partnerShareDesire;

  /// No description provided for @partnerShareDesireNote.
  ///
  /// In en, this message translates to:
  /// **'Drawn from what you logged. Only the dates travel.'**
  String get partnerShareDesireNote;

  /// No description provided for @partnerPreview.
  ///
  /// In en, this message translates to:
  /// **'See what my partner will see'**
  String get partnerPreview;

  /// No description provided for @partnerPreviewBanner.
  ///
  /// In en, this message translates to:
  /// **'Preview: this is what your partner will see.'**
  String get partnerPreviewBanner;

  /// No description provided for @partnerAheadTitle.
  ///
  /// In en, this message translates to:
  /// **'The weeks ahead'**
  String get partnerAheadTitle;

  /// No description provided for @partnerAheadPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period estimated from {from} to {to}'**
  String partnerAheadPeriod(String from, String to);

  /// No description provided for @partnerAheadDesire.
  ///
  /// In en, this message translates to:
  /// **'Her desire is often higher from {from} to {to}'**
  String partnerAheadDesire(String from, String to);

  /// No description provided for @partnerDesireNote.
  ///
  /// In en, this message translates to:
  /// **'From what she logged in past cycles. A tendency, not a promise: ask her.'**
  String get partnerDesireNote;

  /// No description provided for @settingsProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get settingsProfileTitle;

  /// No description provided for @settingsProfileAge.
  ///
  /// In en, this message translates to:
  /// **'{age} years old'**
  String settingsProfileAge(int age);

  /// No description provided for @settingsShownSection.
  ///
  /// In en, this message translates to:
  /// **'What I see'**
  String get settingsShownSection;

  /// No description provided for @settingsDoctorReportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What a doctor would look at, as a file'**
  String get settingsDoctorReportSubtitle;

  /// No description provided for @devicesTitle.
  ///
  /// In en, this message translates to:
  /// **'My watch and sensors'**
  String get devicesTitle;

  /// No description provided for @devicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep, heart rate, temperature'**
  String get devicesSubtitle;

  /// No description provided for @devicesIntro.
  ///
  /// In en, this message translates to:
  /// **'Fycle can read, on your phone, what your watch or your sensors keep in the health data of the phone: sleep, heart rate at rest, temperature at the wrist. Nothing is copied into Fycle and nothing leaves your phone.'**
  String get devicesIntro;

  /// No description provided for @devicesRead.
  ///
  /// In en, this message translates to:
  /// **'Read my measurements'**
  String get devicesRead;

  /// No description provided for @devicesReadAgain.
  ///
  /// In en, this message translates to:
  /// **'Read again'**
  String get devicesReadAgain;

  /// No description provided for @devicesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Nothing could be read: this phone has no such data to offer, or reading was not allowed. You can allow it in the settings of the phone.'**
  String get devicesUnavailable;

  /// No description provided for @devicesNothing.
  ///
  /// In en, this message translates to:
  /// **'No measurement found over the last weeks. Either no watch or sensor recorded any, or reading was not allowed: you can allow it in the settings of the phone, under Health.'**
  String get devicesNothing;

  /// No description provided for @devicesRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'The last {days} days'**
  String devicesRecentTitle(int days);

  /// No description provided for @devicesHalvesTitle.
  ///
  /// In en, this message translates to:
  /// **'Over your cycles'**
  String get devicesHalvesTitle;

  /// No description provided for @devicesSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get devicesSleep;

  /// No description provided for @devicesHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate at rest'**
  String get devicesHeartRate;

  /// No description provided for @devicesTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature at the wrist'**
  String get devicesTemperature;

  /// No description provided for @devicesSleepValue.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String devicesSleepValue(int hours, int minutes);

  /// No description provided for @devicesHeartRateValue.
  ///
  /// In en, this message translates to:
  /// **'{beats} beats per minute'**
  String devicesHeartRateValue(int beats);

  /// No description provided for @devicesTemperatureValue.
  ///
  /// In en, this message translates to:
  /// **'{degrees} °C'**
  String devicesTemperatureValue(String degrees);

  /// No description provided for @devicesAverageOf.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{{measure}, 1 day measured} other{{measure}, average of {days} days}}'**
  String devicesAverageOf(String measure, int days);

  /// No description provided for @devicesHalvesLine.
  ///
  /// In en, this message translates to:
  /// **'First half: {first} · Second half: {second}'**
  String devicesHalvesLine(String first, String second);

  /// No description provided for @devicesNote.
  ///
  /// In en, this message translates to:
  /// **'Averages of your own measurements, cut in the middle of each cycle by dates. They confirm neither an ovulation nor a pregnancy, and replace no medical advice.'**
  String get devicesNote;

  /// Title of the screen shown when the local store could not be opened for a reason other than a missing key.
  ///
  /// In en, this message translates to:
  /// **'Fycle could not open'**
  String get openFailedTitle;

  /// No description provided for @openFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Something on the phone did not answer. Your data has not been touched. Try again; if it keeps happening, restart the phone.'**
  String get openFailedBody;

  /// No description provided for @openFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get openFailedRetry;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
