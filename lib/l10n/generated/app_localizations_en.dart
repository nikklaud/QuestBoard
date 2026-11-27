// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Quest Board';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading...';

  @override
  String get error => 'Error';

  @override
  String errorWithDetails(String details) {
    return 'Error: $details';
  }

  @override
  String get requiredField => 'Required';

  @override
  String get deleted => 'Deleted';

  @override
  String get login => 'Login';

  @override
  String get registration => 'Registration';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get repeatPassword => 'Repeat password';

  @override
  String get nickname => 'Nickname';

  @override
  String get enterEmailError => 'Please enter your email';

  @override
  String get validEmailError => 'Enter a valid email';

  @override
  String get enterPasswordError => 'Please enter your password';

  @override
  String get passwordMinLengthError => 'Password must be at least 8 characters';

  @override
  String get enterNicknameError => 'Please enter your nickname';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String welcomeUser(String nickname) {
    return 'Welcome $nickname';
  }

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get couldNotOpenPrivacyPolicy => 'Could not open Privacy Policy';

  @override
  String get settings => 'Settings';

  @override
  String get logout => 'Logout';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get darkTheme => 'Dark theme';

  @override
  String get language => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Русский';

  @override
  String get deleteAccountDialogTitle => 'Delete account?';

  @override
  String get deleteAccountDialogBody =>
      'This permanently deletes your account, profile, and owned campaigns. This action cannot be undone.';

  @override
  String deleteAccountConfirmPrompt(String nickname) {
    return 'Type \"$nickname\" and your password to confirm.';
  }

  @override
  String get yourNickname => 'Your nickname';

  @override
  String get yourPassword => 'Your password';

  @override
  String get nicknameDoesNotMatch => 'Nickname does not match';

  @override
  String get myCampaigns => 'My Campaigns';

  @override
  String get joinedCampaigns => 'Joined Campaigns';

  @override
  String get noCampaignsCreatedYet => 'No campaigns created yet';

  @override
  String get noCampaignsJoinedYet => 'You haven\'t joined any campaigns';

  @override
  String get noCampaignsYet => 'No campaigns yet';

  @override
  String get createFirstCampaignSubtitle =>
      'Create your first campaign and start your adventure';

  @override
  String get createCampaign => 'Create Campaign';

  @override
  String get joinCampaign => 'Join Campaign';

  @override
  String get pleaseLoginToViewCampaigns => 'Please log in to view campaigns';

  @override
  String get playerRemovedSuccess => 'Player removed successfully';

  @override
  String get campaignDeletedSuccess => 'Campaign deleted successfully';

  @override
  String errorDeletingCampaign(String details) {
    return 'Error deleting campaign: $details';
  }

  @override
  String get players => 'Players';

  @override
  String get owner => 'Owner';

  @override
  String get unknown => 'Unknown';

  @override
  String get removePlayer => 'Remove player';

  @override
  String get unnamedCampaign => 'Unnamed Campaign';

  @override
  String get unknownWorld => 'Unknown World';

  @override
  String playersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players',
      one: '1 player',
    );
    return '$_temp0';
  }

  @override
  String get invite => 'Invite';

  @override
  String get edit => 'Edit';

  @override
  String get editCampaign => 'Edit Campaign';

  @override
  String get editCampaignNote =>
      'Only campaign name and world name can be changed. Changing months or days of week may affect existing quests.';

  @override
  String get campaignName => 'Campaign Name';

  @override
  String get pleaseEnterCampaignName => 'Please enter campaign name';

  @override
  String get worldName => 'World Name';

  @override
  String get pleaseEnterWorldName => 'Please enter world name';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get deleteCampaign => 'Delete Campaign';

  @override
  String get deleteCampaignConfirmBody =>
      'This will permanently delete the campaign and all its quests. This action cannot be undone.';

  @override
  String failedToUpdateCampaign(String details) {
    return 'Failed to update campaign: $details';
  }

  @override
  String get inviteToCampaign => 'Invite to Campaign';

  @override
  String get invitationCode => 'Invitation Code';

  @override
  String get copyCode => 'Copy Code';

  @override
  String get invitationCodeCopied => 'Invitation code copied to clipboard';

  @override
  String get positionQrCode => 'Position QR code within the frame';

  @override
  String get cameraPermissionDenied =>
      'Camera permission is needed to scan QR codes. You can still enter the invitation code manually below.';

  @override
  String get cameraUnavailable =>
      'Camera is unavailable. You can enter the invitation code manually below.';

  @override
  String get months => 'Months';

  @override
  String get monthName => 'Month name';

  @override
  String get days => 'Days';

  @override
  String get daysRangeError => '1-128 days required';

  @override
  String get noMonthsAddedYet => 'No months added yet';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get daysOfWeek => 'Days of Week';

  @override
  String get dayName => 'Day name';

  @override
  String get noDaysAddedYet => 'No days added yet';

  @override
  String get calendar => 'Calendar';

  @override
  String get heroes => 'Heroes';

  @override
  String get noQuestsOnThisDay => 'No quests on this day';

  @override
  String get noMonthsConfigured => 'No months configured for this campaign';

  @override
  String get daysOfWeekNotConfigured => 'Days of week not configured';

  @override
  String get monthEvents => 'Month Events';

  @override
  String get noHeroesYet => 'No heroes yet';

  @override
  String get playerNotFound => 'Player not found';

  @override
  String get heroName => 'Hero Name';

  @override
  String get selectPlayer => 'Select Player';

  @override
  String get player => 'Player';

  @override
  String get createHero => 'Create Hero';

  @override
  String get title => 'Title';

  @override
  String get description => 'Description';

  @override
  String get create => 'Create';

  @override
  String get startDate => 'Start Date';

  @override
  String get endDate => 'End Date';

  @override
  String get month => 'Month';

  @override
  String get day => 'Day';

  @override
  String get endDateBeforeStartError =>
      'End date must not be before start date';

  @override
  String failedToCreateQuest(String details) {
    return 'Failed to create quest: $details';
  }

  @override
  String get noHeroesAvailable => 'No heroes available';
}
