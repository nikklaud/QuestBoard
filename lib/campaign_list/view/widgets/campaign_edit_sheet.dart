import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:quest_board/campaign_list/data/model/campaign.dart';
import 'package:quest_board/campaign_list/data/repo/abstract_campaign_repo.dart';
import 'package:quest_board/l10n/l10n.dart';
import 'package:talker_flutter/talker_flutter.dart';

class CampaignEditSheet extends StatefulWidget {
  const CampaignEditSheet({
    super.key,
    required this.campaign,
    required this.onSaved,
    required this.onDelete,
  });

  final Campaign campaign;
  final VoidCallback onSaved;
  final VoidCallback onDelete;

  @override
  State<CampaignEditSheet> createState() => _CampaignEditSheetState();
}

class _CampaignEditSheetState extends State<CampaignEditSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _campaignNameController;
  late TextEditingController _worldNameController;

  @override
  void initState() {
    super.initState();
    _campaignNameController = TextEditingController(
      text: widget.campaign.campaignName,
    );
    _worldNameController = TextEditingController(
      text: widget.campaign.worldName,
    );
  }

  @override
  void dispose() {
    _campaignNameController.dispose();
    _worldNameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_formKey.currentState?.validate() ?? false) {
      final campaignName = _campaignNameController.text.trim();
      final worldName = _worldNameController.text.trim();

      if (campaignName == widget.campaign.campaignName &&
          worldName == widget.campaign.worldName) {
        Navigator.pop(context);
        return;
      }

      try {
        await GetIt.I<AbstractCampaignRepo>().updateCampaign(
          widget.campaign.copyWith(
            campaignName: campaignName,
            worldName: worldName,
            updatedAt: DateTime.now(),
          ),
        );
        GetIt.I<Talker>().debug(
          'Campaign updated: ${widget.campaign.campaignName}',
        );
        widget.onSaved();
        if (mounted) Navigator.pop(context);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.failedToUpdateCampaign(e.toString())),
            ),
          );
        }
      }
    }
  }

  void _showDeleteConfirmation() {
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteCampaign),
        content: Text(l10n.deleteCampaignConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              widget.onDelete();
            },
            child: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.editCampaign,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.editCampaignNote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _campaignNameController,
                    decoration: InputDecoration(
                      labelText: l10n.campaignName,
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest,
                      border: const UnderlineInputBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                          bottomLeft: Radius.circular(5),
                          bottomRight: Radius.circular(5),
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return l10n.pleaseEnterCampaignName;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _worldNameController,
                    decoration: InputDecoration(
                      labelText: l10n.worldName,
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest,
                      border: const UnderlineInputBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(5),
                          topRight: Radius.circular(5),
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15),
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return l10n.pleaseEnterWorldName;
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _save, child: Text(l10n.saveChanges)),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _showDeleteConfirmation,
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              label: Text(
                l10n.deleteCampaign,
                style: const TextStyle(color: Colors.red),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
