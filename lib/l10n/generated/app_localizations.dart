import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Quest Board'**
  String get appTitle;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @errorWithDetails.
  ///
  /// In en, this message translates to:
  /// **'Error: {details}'**
  String errorWithDetails(String details);

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// No description provided for @deleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get deleted;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @repeatPassword.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get repeatPassword;

  /// No description provided for @nickname.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get nickname;

  /// No description provided for @enterEmailError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get enterEmailError;

  /// No description provided for @validEmailError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get validEmailError;

  /// No description provided for @enterPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get enterPasswordError;

  /// No description provided for @passwordMinLengthError.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordMinLengthError;

  /// No description provided for @enterNicknameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your nickname'**
  String get enterNicknameError;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Welcome {nickname}'**
  String welcomeUser(String nickname);

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @couldNotOpenPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Could not open Privacy Policy'**
  String get couldNotOpenPrivacyPolicy;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark theme'**
  String get darkTheme;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageRussian.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get languageRussian;

  /// No description provided for @deleteAccountDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get deleteAccountDialogTitle;

  /// No description provided for @deleteAccountDialogBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account, profile, and owned campaigns. This action cannot be undone.'**
  String get deleteAccountDialogBody;

  /// No description provided for @deleteAccountConfirmPrompt.
  ///
  /// In en, this message translates to:
  /// **'Type \"{nickname}\" and your password to confirm.'**
  String deleteAccountConfirmPrompt(String nickname);

  /// No description provided for @yourNickname.
  ///
  /// In en, this message translates to:
  /// **'Your nickname'**
  String get yourNickname;

  /// No description provided for @yourPassword.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get yourPassword;

  /// No description provided for @nicknameDoesNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Nickname does not match'**
  String get nicknameDoesNotMatch;

  /// No description provided for @myCampaigns.
  ///
  /// In en, this message translates to:
  /// **'My Campaigns'**
  String get myCampaigns;

  /// No description provided for @joinedCampaigns.
  ///
  /// In en, this message translates to:
  /// **'Joined Campaigns'**
  String get joinedCampaigns;

  /// No description provided for @noCampaignsCreatedYet.
  ///
  /// In en, this message translates to:
  /// **'No campaigns created yet'**
  String get noCampaignsCreatedYet;

  /// No description provided for @noCampaignsJoinedYet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t joined any campaigns'**
  String get noCampaignsJoinedYet;

  /// No description provided for @noCampaignsYet.
  ///
  /// In en, this message translates to:
  /// **'No campaigns yet'**
  String get noCampaignsYet;

  /// No description provided for @createFirstCampaignSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create your first campaign and start your adventure'**
  String get createFirstCampaignSubtitle;

  /// No description provided for @createCampaign.
  ///
  /// In en, this message translates to:
  /// **'Create Campaign'**
  String get createCampaign;

  /// No description provided for @joinCampaign.
  ///
  /// In en, this message translates to:
  /// **'Join Campaign'**
  String get joinCampaign;

  /// No description provided for @pleaseLoginToViewCampaigns.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view campaigns'**
  String get pleaseLoginToViewCampaigns;

  /// No description provided for @playerRemovedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Player removed successfully'**
  String get playerRemovedSuccess;

  /// No description provided for @campaignDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Campaign deleted successfully'**
  String get campaignDeletedSuccess;

  /// No description provided for @errorDeletingCampaign.
  ///
  /// In en, this message translates to:
  /// **'Error deleting campaign: {details}'**
  String errorDeletingCampaign(String details);

  /// No description provided for @players.
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get players;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @removePlayer.
  ///
  /// In en, this message translates to:
  /// **'Remove player'**
  String get removePlayer;

  /// No description provided for @unnamedCampaign.
  ///
  /// In en, this message translates to:
  /// **'Unnamed Campaign'**
  String get unnamedCampaign;

  /// No description provided for @unknownWorld.
  ///
  /// In en, this message translates to:
  /// **'Unknown World'**
  String get unknownWorld;

  /// No description provided for @playersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 player} other{{count} players}}'**
  String playersCount(int count);

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get invite;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @editCampaign.
  ///
  /// In en, this message translates to:
  /// **'Edit Campaign'**
  String get editCampaign;

  /// No description provided for @editCampaignNote.
  ///
  /// In en, this message translates to:
  /// **'Only campaign name and world name can be changed. Changing months or days of week may affect existing quests.'**
  String get editCampaignNote;

  /// No description provided for @campaignName.
  ///
  /// In en, this message translates to:
  /// **'Campaign Name'**
  String get campaignName;

  /// No description provided for @pleaseEnterCampaignName.
  ///
  /// In en, this message translates to:
  /// **'Please enter campaign name'**
  String get pleaseEnterCampaignName;

  /// No description provided for @worldName.
  ///
  /// In en, this message translates to:
  /// **'World Name'**
  String get worldName;

  /// No description provided for @pleaseEnterWorldName.
  ///
  /// In en, this message translates to:
  /// **'Please enter world name'**
  String get pleaseEnterWorldName;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @deleteCampaign.
  ///
  /// In en, this message translates to:
  /// **'Delete Campaign'**
  String get deleteCampaign;

  /// No description provided for @deleteCampaignConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete the campaign and all its quests. This action cannot be undone.'**
  String get deleteCampaignConfirmBody;

  /// No description provided for @failedToUpdateCampaign.
  ///
  /// In en, this message translates to:
  /// **'Failed to update campaign: {details}'**
  String failedToUpdateCampaign(String details);

  /// No description provided for @inviteToCampaign.
  ///
  /// In en, this message translates to:
  /// **'Invite to Campaign'**
  String get inviteToCampaign;

  /// No description provided for @invitationCode.
  ///
  /// In en, this message translates to:
  /// **'Invitation Code'**
  String get invitationCode;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy Code'**
  String get copyCode;

  /// No description provided for @invitationCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Invitation code copied to clipboard'**
  String get invitationCodeCopied;

  /// No description provided for @positionQrCode.
  ///
  /// In en, this message translates to:
  /// **'Position QR code within the frame'**
  String get positionQrCode;

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera permission is needed to scan QR codes. You can still enter the invitation code manually below.'**
  String get cameraPermissionDenied;

  /// No description provided for @cameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Camera is unavailable. You can enter the invitation code manually below.'**
  String get cameraUnavailable;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get months;

  /// No description provided for @monthName.
  ///
  /// In en, this message translates to:
  /// **'Month name'**
  String get monthName;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @daysRangeError.
  ///
  /// In en, this message translates to:
  /// **'1-128 days required'**
  String get daysRangeError;

  /// No description provided for @noMonthsAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No months added yet'**
  String get noMonthsAddedYet;

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String daysCount(int count);

  /// No description provided for @daysOfWeek.
  ///
  /// In en, this message translates to:
  /// **'Days of Week'**
  String get daysOfWeek;

  /// No description provided for @dayName.
  ///
  /// In en, this message translates to:
  /// **'Day name'**
  String get dayName;

  /// No description provided for @noDaysAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No days added yet'**
  String get noDaysAddedYet;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @heroes.
  ///
  /// In en, this message translates to:
  /// **'Heroes'**
  String get heroes;

  /// No description provided for @noQuestsOnThisDay.
  ///
  /// In en, this message translates to:
  /// **'No quests on this day'**
  String get noQuestsOnThisDay;

  /// No description provided for @noMonthsConfigured.
  ///
  /// In en, this message translates to:
  /// **'No months configured for this campaign'**
  String get noMonthsConfigured;

  /// No description provided for @daysOfWeekNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Days of week not configured'**
  String get daysOfWeekNotConfigured;

  /// No description provided for @monthEvents.
  ///
  /// In en, this message translates to:
  /// **'Month Events'**
  String get monthEvents;

  /// No description provided for @noHeroesYet.
  ///
  /// In en, this message translates to:
  /// **'No heroes yet'**
  String get noHeroesYet;

  /// No description provided for @playerNotFound.
  ///
  /// In en, this message translates to:
  /// **'Player not found'**
  String get playerNotFound;

  /// No description provided for @heroName.
  ///
  /// In en, this message translates to:
  /// **'Hero Name'**
  String get heroName;

  /// No description provided for @selectPlayer.
  ///
  /// In en, this message translates to:
  /// **'Select Player'**
  String get selectPlayer;

  /// No description provided for @player.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get player;

  /// No description provided for @createHero.
  ///
  /// In en, this message translates to:
  /// **'Create Hero'**
  String get createHero;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get endDate;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @endDateBeforeStartError.
  ///
  /// In en, this message translates to:
  /// **'End date must not be before start date'**
  String get endDateBeforeStartError;

  /// No description provided for @failedToCreateQuest.
  ///
  /// In en, this message translates to:
  /// **'Failed to create quest: {details}'**
  String failedToCreateQuest(String details);

  /// No description provided for @noHeroesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No heroes available'**
  String get noHeroesAvailable;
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
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
