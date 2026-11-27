import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quest_board/auth/bloc/auth_bloc.dart';
import 'package:quest_board/auth/data/model/app_user.dart';
import 'package:quest_board/l10n/l10n.dart';
import 'package:quest_board/settings/cubit/locale_cubit.dart';
import 'package:quest_board/settings/cubit/theme_cubit.dart';
import 'package:quest_board/settings/data/repo/abstract_settings_repo.dart';
import 'package:quest_board/settings/view/settings_page.dart';

class FakeSettingsRepo implements AbstractSettingsRepo {
  bool _dark = false;
  String? _localeCode = 'en';

  @override
  bool isDarkThemeSelected() => _dark;

  @override
  Future<void> setDarkThemeSelected(bool selected) async {
    _dark = selected;
  }

  @override
  String? getLocaleCode() => _localeCode;

  @override
  Future<void> setLocaleCode(String localeCode) async {
    _localeCode = localeCode;
  }
}

class FakeAuthBloc extends Bloc<AuthBlocEvent, AuthBlocState>
    implements AuthBloc {
  FakeAuthBloc(super.initialState) {
    on<DeleteAccountRequest>((event, emit) {
      deletedNickname = event.nickname;
      deletedPassword = event.password;
    });
  }

  String? deletedNickname;
  String? deletedPassword;
}

void main() {
  late FakeSettingsRepo fakeSettingsRepo;
  late ThemeCubit themeCubit;
  late LocaleCubit localeCubit;
  late FakeAuthBloc fakeAuthBloc;

  final testUser = AppUser(
    id: 'user_123',
    email: 'test@example.com',
    nickname: 'TestHero',
    myCampaignIds: [],
    joinedCampaignIds: [],
  );

  setUp(() {
    fakeSettingsRepo = FakeSettingsRepo();
    themeCubit = ThemeCubit(settingsRepo: fakeSettingsRepo);
    localeCubit = LocaleCubit(settingsRepo: fakeSettingsRepo);
    fakeAuthBloc = FakeAuthBloc(AuthAuthenticated(testUser));
  });

  tearDown(() {
    themeCubit.close();
    localeCubit.close();
    fakeAuthBloc.close();
  });

  Widget buildTestWidget() {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>.value(value: themeCubit),
        BlocProvider<LocaleCubit>.value(value: localeCubit),
        BlocProvider<AuthBloc>.value(value: fakeAuthBloc),
      ],
      child: BlocBuilder<LocaleCubit, LocaleState>(
        builder: (context, localeState) {
          return MaterialApp(
            locale: localeState.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const SettingsPage(),
          );
        },
      ),
    );
  }

  testWidgets(
    'renders SettingsPage with Delete account, Language, and Privacy Policy',
    (tester) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Delete account'), findsOneWidget);
      expect(find.byIcon(Icons.delete_outline), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('Privacy Policy'), findsOneWidget);
    },
  );

  testWidgets('switching language to Russian updates SettingsPage UI', (
    tester,
  ) async {
    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(find.byType(DropdownButton<Locale>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Русский').last);
    await tester.pumpAndSettle();

    expect(find.text('Настройки'), findsOneWidget);
    expect(find.text('Удалить аккаунт'), findsOneWidget);
    expect(fakeSettingsRepo.getLocaleCode(), equals('ru'));
  });

  testWidgets(
    'clicking Delete account opens dialog and Cancel dismisses it cleanly without crash',
    (tester) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      // Tap delete button
      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();

      // Verify dialog is open
      expect(find.text('Delete account?'), findsOneWidget);
      expect(
        find.text('Type "TestHero" and your password to confirm.'),
        findsOneWidget,
      );

      // Tap Cancel
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      // Verify dialog is closed
      expect(find.text('Delete account?'), findsNothing);
      expect(fakeAuthBloc.deletedNickname, isNull);
    },
  );

  testWidgets('clicking barrier dismisses dialog cleanly without crash', (
    tester,
  ) async {
    await tester.pumpWidget(buildTestWidget());
    await tester.pumpAndSettle();

    // Tap delete button
    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();

    expect(find.text('Delete account?'), findsOneWidget);

    // Tap outside dialog (e.g. top-left corner of screen)
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    // Verify dialog is closed
    expect(find.text('Delete account?'), findsNothing);
    expect(fakeAuthBloc.deletedNickname, isNull);
  });

  testWidgets(
    'entering wrong nickname or empty password shows validation errors and does not delete',
    (tester) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();

      // Enter wrong nickname and leave password empty
      await tester.enterText(
        find.widgetWithText(TextField, 'Your nickname'),
        'WrongName',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pumpAndSettle();

      expect(find.text('Nickname does not match'), findsOneWidget);
      expect(find.text('Please enter your password'), findsOneWidget);
      expect(fakeAuthBloc.deletedNickname, isNull);
      expect(fakeAuthBloc.deletedPassword, isNull);
    },
  );

  testWidgets(
    'entering correct nickname and password and clicking Delete sends DeleteAccountRequest',
    (tester) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();

      // Enter correct nickname and password
      await tester.enterText(
        find.widgetWithText(TextField, 'Your nickname'),
        'TestHero',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Your password'),
        'secret123',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pumpAndSettle();

      expect(find.text('Delete account?'), findsNothing);
      expect(fakeAuthBloc.deletedNickname, equals('TestHero'));
      expect(fakeAuthBloc.deletedPassword, equals('secret123'));
    },
  );
}
