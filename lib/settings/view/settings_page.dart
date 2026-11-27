import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quest_board/auth/bloc/auth_bloc.dart';
import 'package:quest_board/l10n/l10n.dart';
import 'package:quest_board/legal_links.dart';
import 'package:quest_board/settings/cubit/locale_cubit.dart';
import 'package:quest_board/settings/cubit/theme_cubit.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  Future<void> _confirmAccountDeletion(String nickname) async {
    final password = await showDialog<String>(
      context: context,
      useRootNavigator: true,
      barrierDismissible: true,
      builder: (_) => _DeleteAccountDialog(nickname: nickname),
    );

    if (password != null && password.isNotEmpty && mounted) {
      context.read<AuthBloc>().add(
        DeleteAccountRequest(nickname: nickname, password: password),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final isDarkTheme =
        context.watch<ThemeCubit>().state.brightness == Brightness.dark;
    final currentLocale = context.watch<LocaleCubit>().state.locale;
    final authState = context.watch<AuthBloc>().state;
    final nickname = authState is AuthAuthenticated
        ? authState.user.nickname
        : null;
    return BlocListener<AuthBloc, AuthBlocState>(
      listener: (context, state) {
        final errorMessage = switch (state) {
          AuthActionFailure(:final message) => message,
          AuthFailure(:final message) => message,
          _ => null,
        };
        if (errorMessage != null && context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(errorMessage)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.settings)),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Container(
                  constraints: const BoxConstraints(minHeight: 65),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainer,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                      bottomLeft: Radius.circular(5),
                      bottomRight: Radius.circular(5),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.logout_outlined),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          l10n.logout,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      FilledButton(
                        onPressed: () {
                          context.read<AuthBloc>().add(LogoutRequest());
                        },
                        child: const Icon(Icons.logout_outlined),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  constraints: const BoxConstraints(minHeight: 65),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainer,
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.delete_forever_outlined,
                        color: theme.colorScheme.error,
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          l10n.deleteAccount,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: theme.colorScheme.error,
                          ),
                        ),
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: theme.colorScheme.error,
                          foregroundColor: theme.colorScheme.onError,
                        ),
                        onPressed: nickname == null
                            ? null
                            : () => _confirmAccountDeletion(nickname),
                        child: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  constraints: const BoxConstraints(minHeight: 65),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainer,
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.dark_mode_outlined),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          l10n.darkTheme,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      Switch(
                        value: isDarkTheme,
                        onChanged: (value) {
                          context.read<ThemeCubit>().setThemeBrightness(
                            value ? Brightness.dark : Brightness.light,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  constraints: const BoxConstraints(minHeight: 65),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainer,
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.language_outlined),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          l10n.language,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      DropdownButtonHideUnderline(
                        child: DropdownButton<Locale>(
                          value: currentLocale,
                          onChanged: (locale) {
                            if (locale != null) {
                              context.read<LocaleCubit>().setLocale(locale);
                            }
                          },
                          items: [
                            DropdownMenuItem(
                              value: const Locale('en'),
                              child: Text(l10n.languageEnglish),
                            ),
                            DropdownMenuItem(
                              value: const Locale('ru'),
                              child: Text(l10n.languageRussian),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                Material(
                  color: theme.colorScheme.surfaceContainer,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => openPrivacyPolicy(context),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 65),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 12.0,
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.privacy_tip_outlined),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Text(
                              l10n.privacyPolicy,
                              style: theme.textTheme.titleLarge,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.open_in_new_outlined),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog({required this.nickname});

  final String nickname;

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  late final TextEditingController _nicknameController;
  late final TextEditingController _passwordController;
  String? _nicknameError;
  String? _passwordError;
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _nicknameController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onConfirm() {
    final l10n = context.l10n;
    final nicknameMatches = _nicknameController.text.trim() == widget.nickname;
    final password = _passwordController.text;
    final hasPassword = password.trim().isNotEmpty;

    if (nicknameMatches && hasPassword) {
      Navigator.of(context, rootNavigator: true).pop(password);
      return;
    }

    setState(() {
      _nicknameError = nicknameMatches ? null : l10n.nicknameDoesNotMatch;
      _passwordError = hasPassword ? null : l10n.enterPasswordError;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      icon: Icon(
        Icons.warning_amber_rounded,
        color: Theme.of(context).colorScheme.error,
      ),
      title: Text(l10n.deleteAccountDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.deleteAccountDialogBody),
            const SizedBox(height: 16),
            Text(l10n.deleteAccountConfirmPrompt(widget.nickname)),
            const SizedBox(height: 8),
            TextField(
              controller: _nicknameController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.yourNickname,
                errorText: _nicknameError,
              ),
              onChanged: (_) {
                if (_nicknameError != null) {
                  setState(() => _nicknameError = null);
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: l10n.yourPassword,
                errorText: _passwordError,
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                  onPressed: () {
                    setState(() => _isPasswordVisible = !_isPasswordVisible);
                  },
                ),
              ),
              onChanged: (_) {
                if (_passwordError != null) {
                  setState(() => _passwordError = null);
                }
              },
              onSubmitted: (_) => _onConfirm(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(null),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.error,
            foregroundColor: Theme.of(context).colorScheme.onError,
          ),
          onPressed: _onConfirm,
          child: Text(l10n.delete),
        ),
      ],
    );
  }
}
