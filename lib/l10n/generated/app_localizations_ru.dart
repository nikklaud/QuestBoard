// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Quest Board';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get close => 'Закрыть';

  @override
  String get retry => 'Повторить';

  @override
  String get loading => 'Загрузка...';

  @override
  String get error => 'Ошибка';

  @override
  String errorWithDetails(String details) {
    return 'Ошибка: $details';
  }

  @override
  String get requiredField => 'Обязательное поле';

  @override
  String get deleted => 'Удалено';

  @override
  String get login => 'Вход';

  @override
  String get registration => 'Регистрация';

  @override
  String get email => 'Email';

  @override
  String get password => 'Пароль';

  @override
  String get repeatPassword => 'Повторите пароль';

  @override
  String get nickname => 'Никнейм';

  @override
  String get enterEmailError => 'Введите email';

  @override
  String get validEmailError => 'Введите корректный email';

  @override
  String get enterPasswordError => 'Введите пароль';

  @override
  String get passwordMinLengthError =>
      'Пароль должен содержать минимум 8 символов';

  @override
  String get enterNicknameError => 'Введите никнейм';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String welcomeUser(String nickname) {
    return 'Добро пожаловать, $nickname';
  }

  @override
  String get dontHaveAccount => 'Нет аккаунта?';

  @override
  String get alreadyHaveAccount => 'Уже есть аккаунт?';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get couldNotOpenPrivacyPolicy =>
      'Не удалось открыть политику конфиденциальности';

  @override
  String get settings => 'Настройки';

  @override
  String get logout => 'Выйти';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get darkTheme => 'Тёмная тема';

  @override
  String get language => 'Язык';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Русский';

  @override
  String get deleteAccountDialogTitle => 'Удалить аккаунт?';

  @override
  String get deleteAccountDialogBody =>
      'Ваш аккаунт, профиль и созданные кампании будут удалены навсегда. Это действие нельзя отменить.';

  @override
  String deleteAccountConfirmPrompt(String nickname) {
    return 'Введите «$nickname» и свой пароль для подтверждения.';
  }

  @override
  String get yourNickname => 'Ваш никнейм';

  @override
  String get yourPassword => 'Ваш пароль';

  @override
  String get nicknameDoesNotMatch => 'Никнейм не совпадает';

  @override
  String get myCampaigns => 'Мои кампании';

  @override
  String get joinedCampaigns => 'Кампании с участием';

  @override
  String get noCampaignsCreatedYet => 'Вы ещё не создали ни одной кампании';

  @override
  String get noCampaignsJoinedYet =>
      'Вы ещё не присоединились ни к одной кампании';

  @override
  String get noCampaignsYet => 'Кампаний пока нет';

  @override
  String get createFirstCampaignSubtitle =>
      'Создайте свою первую кампанию и начните приключение';

  @override
  String get createCampaign => 'Создать кампанию';

  @override
  String get joinCampaign => 'Присоединиться';

  @override
  String get pleaseLoginToViewCampaigns =>
      'Войдите, чтобы просмотреть кампании';

  @override
  String get playerRemovedSuccess => 'Игрок удалён из кампании';

  @override
  String get campaignDeletedSuccess => 'Кампания удалена';

  @override
  String errorDeletingCampaign(String details) {
    return 'Ошибка удаления кампании: $details';
  }

  @override
  String get players => 'Игроки';

  @override
  String get owner => 'Мастер';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get removePlayer => 'Удалить игрока';

  @override
  String get unnamedCampaign => 'Кампания без названия';

  @override
  String get unknownWorld => 'Неизвестный мир';

  @override
  String playersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count игроков',
      many: '$count игроков',
      few: '$count игрока',
      one: '$count игрок',
    );
    return '$_temp0';
  }

  @override
  String get invite => 'Пригласить';

  @override
  String get edit => 'Изменить';

  @override
  String get editCampaign => 'Редактировать кампанию';

  @override
  String get editCampaignNote =>
      'Изменить можно только название кампании и мира. Изменение месяцев или дней недели может повлиять на существующие квесты.';

  @override
  String get campaignName => 'Название кампании';

  @override
  String get pleaseEnterCampaignName => 'Введите название кампании';

  @override
  String get worldName => 'Название мира';

  @override
  String get pleaseEnterWorldName => 'Введите название мира';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get deleteCampaign => 'Удалить кампанию';

  @override
  String get deleteCampaignConfirmBody =>
      'Кампания и все её квесты будут удалены навсегда. Это действие нельзя отменить.';

  @override
  String failedToUpdateCampaign(String details) {
    return 'Не удалось обновить кампанию: $details';
  }

  @override
  String get inviteToCampaign => 'Пригласить в кампанию';

  @override
  String get invitationCode => 'Код приглашения';

  @override
  String get copyCode => 'Скопировать код';

  @override
  String get invitationCodeCopied => 'Код приглашения скопирован';

  @override
  String get positionQrCode => 'Наведите камеру на QR-код';

  @override
  String get cameraPermissionDenied =>
      'Для сканирования QR-кодов нужен доступ к камере. Вы всё равно можете ввести код приглашения вручную ниже.';

  @override
  String get cameraUnavailable =>
      'Камера недоступна. Вы можете ввести код приглашения вручную ниже.';

  @override
  String get months => 'Месяцы';

  @override
  String get monthName => 'Название месяца';

  @override
  String get days => 'Дни';

  @override
  String get daysRangeError => 'Нужно от 1 до 128 дней';

  @override
  String get noMonthsAddedYet => 'Месяцы ещё не добавлены';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get daysOfWeek => 'Дни недели';

  @override
  String get dayName => 'Название дня';

  @override
  String get noDaysAddedYet => 'Дни недели ещё не добавлены';

  @override
  String get calendar => 'Календарь';

  @override
  String get heroes => 'Герои';

  @override
  String get noQuestsOnThisDay => 'В этот день квестов нет';

  @override
  String get noMonthsConfigured => 'Для этой кампании не настроены месяцы';

  @override
  String get daysOfWeekNotConfigured => 'Дни недели не настроены';

  @override
  String get monthEvents => 'События месяца';

  @override
  String get noHeroesYet => 'Героев пока нет';

  @override
  String get playerNotFound => 'Игрок не найден';

  @override
  String get heroName => 'Имя героя';

  @override
  String get selectPlayer => 'Выберите игрока';

  @override
  String get player => 'Игрок';

  @override
  String get createHero => 'Создать героя';

  @override
  String get title => 'Название';

  @override
  String get description => 'Описание';

  @override
  String get create => 'Создать';

  @override
  String get startDate => 'Дата начала';

  @override
  String get endDate => 'Дата окончания';

  @override
  String get month => 'Месяц';

  @override
  String get day => 'День';

  @override
  String get endDateBeforeStartError =>
      'Дата окончания не может быть раньше даты начала';

  @override
  String failedToCreateQuest(String details) {
    return 'Не удалось создать квест: $details';
  }

  @override
  String get noHeroesAvailable => 'Нет доступных героев';
}
