import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:quest_board/auth/bloc/auth_bloc.dart';
import 'package:quest_board/auth/data/repo/abstract_auth_repo.dart';
import 'package:quest_board/campaign_list/cubit/campaign_list_cubit.dart';
import 'package:quest_board/campaign_list/cubit/create_campaign_cubit.dart';
import 'package:quest_board/campaign_list/cubit/join_campaign_cubit.dart';
import 'package:quest_board/campaign_list/data/model/campaign.dart';
import 'package:quest_board/campaign_list/data/repo/abstract_campaign_repo.dart';
import 'package:quest_board/campaign_list/view/create_campaign_bottom_sheet.dart';
import 'package:quest_board/campaign_list/view/invite_campaign_sheet.dart';
import 'package:quest_board/campaign_list/view/widgets/campaign_card.dart';
import 'package:quest_board/campaign_list/view/widgets/campaign_edit_sheet.dart';
import 'package:quest_board/campaign_list/view/widgets/empty_state.dart';
import 'package:quest_board/l10n/l10n.dart';
import 'package:talker_flutter/talker_flutter.dart';

class CampaignListPage extends StatefulWidget {
  const CampaignListPage({super.key});

  @override
  State<CampaignListPage> createState() => _CampaignListPageState();
}

class _CampaignListPageState extends State<CampaignListPage> {
  late CampaignListCubit _campaignListCubit;
  String? _lastLoadedUserId;

  @override
  void initState() {
    super.initState();
    _campaignListCubit = CampaignListCubit();
    _loadCampaignsIfNeeded();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _ensureCampaignsLoaded();
  }

  void _loadCampaignsIfNeeded() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      final userId = authState.user.id;
      if (_lastLoadedUserId != userId) {
        _lastLoadedUserId = userId;
        _campaignListCubit.loadCampaigns(userId);
      }
    }
  }

  void _ensureCampaignsLoaded() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      _lastLoadedUserId = null;
      _loadCampaignsIfNeeded();
    }
  }

  void _refreshCampaigns() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      _campaignListCubit.refresh(authState.user.id);
    }
  }

  void _onCreateCampaignPressed() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      showModalBottomSheet(
        showDragHandle: true,
        context: context,
        isScrollControlled: true,
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => CreateCampaignCubit(ownerId: authState.user.id),
            ),
            BlocProvider(
              create: (_) =>
                  JoinCampaignCubit(currentUserId: authState.user.id),
            ),
          ],
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.85,
              ),
              child: CreateCampaignBottomSheet(userId: authState.user.id),
            ),
          ),
        ),
      );
    }
  }

  Future<Map<String, String>> _getPlayerNicknames(Campaign campaign) async {
    final nicknames = <String, String>{};
    final authRepo = GetIt.I<AbstractAuthRepo>();

    try {
      final nickname = await authRepo.getPublicNicknameById(campaign.ownerId);
      if (nickname != null) {
        nicknames[campaign.ownerId] = nickname;
      }
    } catch (_) {}

    for (final playerId in campaign.playerIds) {
      try {
        final nickname = await authRepo.getPublicNicknameById(playerId);
        if (nickname != null) {
          nicknames[playerId] = nickname;
        }
      } catch (_) {}
    }

    return nicknames;
  }

  Future<void> _removePlayerFromCampaign(
    Campaign campaign,
    String playerId,
  ) async {
    try {
      final updatedCampaign = Campaign(
        id: campaign.id,
        campaignName: campaign.campaignName,
        worldName: campaign.worldName,
        ownerId: campaign.ownerId,
        inviteCode: campaign.inviteCode,
        daysOfWeek: campaign.daysOfWeek,
        months: campaign.months,
        playerIds: campaign.playerIds.where((id) => id != playerId).toList(),
        createdAt: campaign.createdAt,
        updatedAt: DateTime.now(),
      );
      await GetIt.I<AbstractCampaignRepo>().updateCampaign(updatedCampaign);
      if (!mounted) return;

      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        _campaignListCubit.refresh(authState.user.id);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.playerRemovedSuccess)),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.errorWithDetails(e.toString()))),
        );
      }
    }
  }

  void _deleteCampaign(Campaign campaign) async {
    try {
      await GetIt.I<AbstractCampaignRepo>().deleteCampaign(campaign.id);
      if (!mounted) return;

      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        _campaignListCubit.refresh(authState.user.id);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.campaignDeletedSuccess)),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.errorDeletingCampaign(e.toString())),
          ),
        );
      }
    }
  }

  void _showEditCampaignSheet(Campaign campaign) {
    showModalBottomSheet(
      showDragHandle: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => CampaignEditSheet(
        campaign: campaign,
        onSaved: _refreshCampaigns,
        onDelete: () => _deleteCampaign(campaign),
      ),
    );
  }

  @override
  void dispose() {
    _campaignListCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return BlocListener<AuthBloc, AuthBlocState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          _ensureCampaignsLoaded();
        } else if (state is AuthUnauthenticated) {
          _lastLoadedUserId = null;
        }
        if (state is AuthFailure) {
          GetIt.I<Talker>().error('Auth failure: ${state.message}');
        }
      },
      child: BlocBuilder<AuthBloc, AuthBlocState>(
        builder: (context, authState) {
          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.appTitle, textAlign: TextAlign.center),
              actions: [
                IconButton(
                  onPressed: () {
                    context.pushNamed('settings');
                  },
                  icon: const Icon(Icons.settings_outlined),
                  tooltip: l10n.settings,
                ),
              ],
            ),
            body: authState is AuthAuthenticated
                ? BlocProvider<CampaignListCubit>.value(
                    value: _campaignListCubit,
                    child: BlocBuilder<CampaignListCubit, CampaignListState>(
                      builder: (context, state) {
                        if (state is CampaignListLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (state is CampaignListError) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(l10n.errorWithDetails(state.message)),
                                const SizedBox(height: 16),
                                ElevatedButton(
                                  onPressed: _refreshCampaigns,
                                  child: Text(l10n.retry),
                                ),
                              ],
                            ),
                          );
                        }

                        if (state is CampaignListLoaded) {
                          if (state.ownedCampaigns.isEmpty &&
                              state.joinedCampaigns.isEmpty) {
                            return EmptyState(
                              onCreateCampaign: _onCreateCampaignPressed,
                            );
                          }

                          return RefreshIndicator(
                            onRefresh: () async {
                              _refreshCampaigns();
                            },
                            child: ListView(
                              padding: const EdgeInsets.all(16),
                              children: [
                                Text(
                                  l10n.myCampaigns,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                if (state.ownedCampaigns.isEmpty)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 32,
                                    ),
                                    child: Center(
                                      child: Text(
                                        l10n.noCampaignsCreatedYet,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                              color: theme
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                            ),
                                      ),
                                    ),
                                  )
                                else
                                  ListView.separated(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: state.ownedCampaigns.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(height: 12),
                                    itemBuilder: (context, index) {
                                      final campaign =
                                          state.ownedCampaigns[index];
                                      return FutureBuilder<Map<String, String>>(
                                        future: _getPlayerNicknames(campaign),
                                        builder: (context, snapshot) {
                                          return CampaignCard(
                                            campaign: campaign,
                                            isOwner: true,
                                            playerNicknames:
                                                snapshot.data ?? {},
                                            onRemovePlayer: (playerId) =>
                                                _removePlayerFromCampaign(
                                                  campaign,
                                                  playerId,
                                                ),
                                            onEdit: () {
                                              _showEditCampaignSheet(campaign);
                                            },
                                            onInvite: () {
                                              showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                backgroundColor:
                                                    Colors.transparent,
                                                builder: (context) =>
                                                    InviteCampaignSheet(
                                                      campaign: campaign,
                                                    ),
                                              );
                                            },
                                          );
                                        },
                                      );
                                    },
                                  ),
                                const SizedBox(height: 32),
                                Text(
                                  l10n.joinedCampaigns,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                if (state.joinedCampaigns.isEmpty)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 32,
                                    ),
                                    child: Center(
                                      child: Text(
                                        l10n.noCampaignsJoinedYet,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                              color: theme
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                            ),
                                      ),
                                    ),
                                  )
                                else
                                  ListView.separated(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: state.joinedCampaigns.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(height: 12),
                                    itemBuilder: (context, index) {
                                      final campaign =
                                          state.joinedCampaigns[index];
                                      return FutureBuilder<Map<String, String>>(
                                        future: _getPlayerNicknames(campaign),
                                        builder: (context, snapshot) {
                                          return CampaignCard(
                                            campaign: campaign,
                                            isOwner: false,
                                            playerNicknames:
                                                snapshot.data ?? {},
                                          );
                                        },
                                      );
                                    },
                                  ),
                              ],
                            ),
                          );
                        }

                        return Center(child: Text(l10n.loading));
                      },
                    ),
                  )
                : BlocBuilder<AuthBloc, AuthBlocState>(
                    builder: (context, authState) {
                      if (authState is AuthBlocInitial) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return Center(
                        child: Text(l10n.pleaseLoginToViewCampaigns),
                      );
                    },
                  ),
            floatingActionButton: FloatingActionButton(
              onPressed: _onCreateCampaignPressed,
              tooltip: l10n.createCampaign,
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}
