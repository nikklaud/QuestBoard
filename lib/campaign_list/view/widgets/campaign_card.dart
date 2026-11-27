import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quest_board/campaign_list/data/model/campaign.dart';
import 'package:quest_board/l10n/l10n.dart';

class CampaignCard extends StatelessWidget {
  final Campaign campaign;
  final bool isOwner;
  final VoidCallback? onEdit;
  final VoidCallback? onInvite;
  final Function(String playerId)? onRemovePlayer;
  final Map<String, String>? playerNicknames;

  const CampaignCard({
    super.key,
    required this.campaign,
    required this.isOwner,
    this.onEdit,
    this.onInvite,
    this.onRemovePlayer,
    this.playerNicknames,
  });

  void _showPlayersDialog(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final ownerNickname = playerNicknames?[campaign.ownerId] ?? l10n.owner;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.players),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                leading: Icon(Icons.star, color: theme.colorScheme.primary),
                title: Text(ownerNickname),
                trailing: Text(
                  l10n.owner,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              ...campaign.playerIds.map((playerId) {
                final nickname = playerNicknames?[playerId] ?? l10n.unknown;
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(nickname),
                  trailing: isOwner
                      ? IconButton(
                          icon: const Icon(Icons.close, size: 20),
                          onPressed: () {
                            onRemovePlayer?.call(playerId);
                            Navigator.pop(context);
                          },
                          tooltip: l10n.removePlayer,
                        )
                      : null,
                );
              }),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: theme.colorScheme.surfaceContainer,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => context.go('/campaign/${campaign.id}'),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            campaign.campaignName.isEmpty
                                ? l10n.unnamedCampaign
                                : campaign.campaignName,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onSurface,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            campaign.worldName.isEmpty
                                ? l10n.unknownWorld
                                : campaign.worldName,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    if (isOwner)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          l10n.owner,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _showPlayersDialog(context),
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.people_outline,
                                size: 16,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                l10n.playersCount(
                                  campaign.playerIds.length + 1,
                                ),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    if (isOwner)
                      Row(
                        children: [
                          SizedBox(
                            height: 36,
                            child: OutlinedButton.icon(
                              onPressed: onInvite,
                              icon: const Icon(
                                Icons.person_add_outlined,
                                size: 18,
                              ),
                              label: Text(l10n.invite),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                visualDensity: VisualDensity.compact,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            height: 36,
                            child: FilledButton.icon(
                              onPressed: onEdit,
                              icon: const Icon(Icons.edit_outlined, size: 18),
                              label: Text(l10n.edit),
                              style: FilledButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                visualDensity: VisualDensity.compact,
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
