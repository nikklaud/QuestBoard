import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:quest_board/auth/data/repo/abstract_auth_repo.dart';
import 'package:quest_board/campaign_detail/cubit/campaign_detail_cubit.dart';
import 'package:quest_board/campaign_detail/view/widgets/create_hero_sheet.dart';
import 'package:quest_board/campaign_list/data/model/campaign.dart';
import 'package:quest_board/l10n/l10n.dart';

class CampaignHeroesPage extends StatefulWidget {
  const CampaignHeroesPage({
    super.key,
    required this.campaignId,
    required this.currentUserId,
  });

  final String campaignId;
  final String currentUserId;

  @override
  State<CampaignHeroesPage> createState() => _CampaignHeroesPageState();
}

class _CampaignHeroesPageState extends State<CampaignHeroesPage> {
  late final CampaignDetailCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = CampaignDetailCubit(
      campaignId: widget.campaignId,
      currentUserId: widget.currentUserId,
    )..loadCampaign();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  Future<Map<String, String>> getPlayerNicknames(List<String> playerIds) async {
    final nicknames = <String, String>{};
    final authRepo = GetIt.I<AbstractAuthRepo>();

    for (final playerId in playerIds) {
      try {
        final nickname = await authRepo.getPublicNicknameById(playerId);
        if (nickname != null) {
          nicknames[playerId] = nickname;
        }
      } catch (_) {}
    }

    return nicknames;
  }

  void showCreateHeroSheet(BuildContext context, Campaign campaign) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: _cubit,
        child: CreateHeroSheet(campaign: campaign),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<CampaignDetailCubit, CampaignDetailState>(
        builder: (context, state) {
          final bool isLoading = state.status == CampaignDetailStatus.loading;
          final bool isError = state.status == CampaignDetailStatus.error;
          final bool isLoaded = state.status == CampaignDetailStatus.loaded;
          final Campaign? campaign = state.campaign;

          return Scaffold(
            appBar: AppBar(
              title: Text(campaign?.worldName ?? context.l10n.heroes),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => context.goNamed('campaign_list'),
              ),
              actions: [
                if (isLoaded && campaign != null)
                  IconButton(
                    icon: const Icon(Icons.calendar_month),
                    onPressed: () =>
                        context.go('/campaign/${widget.campaignId}/calendar'),
                  ),
              ],
            ),
            body: isLoading
                ? const Center(child: CircularProgressIndicator())
                : isError
                ? Center(child: Text(state.errorMessage ?? context.l10n.error))
                : !isLoaded || campaign == null
                ? const SizedBox.shrink()
                : buildHeroesView(context, state),
            floatingActionButton: isLoaded && state.isOwner
                ? FloatingActionButton(
                    onPressed: () {
                      if (campaign != null) {
                        showCreateHeroSheet(context, campaign);
                      }
                    },
                    child: const Icon(Icons.add),
                  )
                : null,
          );
        },
      ),
    );
  }

  Widget buildHeroesView(BuildContext context, CampaignDetailState state) {
    final heroes = state.heroes;

    return FutureBuilder<Map<String, String>>(
      future: getPlayerNicknames(state.campaign!.playerIds),
      builder: (context, snapshot) {
        final nicknames = snapshot.data ?? {};
        if (heroes.isEmpty) {
          return Center(child: Text(context.l10n.noHeroesYet));
        }
        return ListView.builder(
          itemCount: heroes.length,
          itemBuilder: (context, index) {
            final hero = heroes[index];
            final playerNickname =
                nicknames[hero.playerId] ?? context.l10n.playerNotFound;
            return ListTile(
              title: Text(hero.name),
              subtitle: Text(playerNickname),
            );
          },
        );
      },
    );
  }
}
