import 'package:flutter/material.dart';
import 'package:quest_board/l10n/l10n.dart';
import 'package:url_launcher/url_launcher.dart';

final Uri privacyPolicyUri = Uri.parse(
  'https://plucky-girdle-85e.notion.site/Quest-Board-Privacy-Policy-Account-Deletion-425628cfc3a380d99a67d8558b674215',
);

Future<void> openPrivacyPolicy(BuildContext context) async {
  final errorText = context.l10n.couldNotOpenPrivacyPolicy;
  try {
    final launched = await launchUrl(
      privacyPolicyUri,
      mode: LaunchMode.externalApplication,
    );
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorText)));
    }
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorText)));
    }
  }
}
