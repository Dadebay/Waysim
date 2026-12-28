import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/bloc/async_cubit.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/localization/failure_localizer.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/copy_field.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../rewards/presentation/widgets/rewards_widgets.dart';
import '../../domain/entities/friends_entities.dart';
import '../../domain/repositories/friends_repository.dart';
import '../../../config/presentation/cubit/config_cubit.dart';
import '../../../purchase/presentation/purchase_flow.dart';
import '../cubit/add_friend_cubit.dart';
import '../widgets/person_avatar.dart';
import 'gifts_pages.dart';
import 'scan_friend_page.dart';

/// Runs one friends action, toasts a failure, reloads either way.
Future<bool> _act<T>(
  BuildContext context,
  Future<Result<Object?>> Function(FriendsRepository repository) action,
) async {
  final cubit = context.read<AsyncCubit<T>>();
  final result = await action(getIt<FriendsRepository>());
  if (result case Error(:final failure) when context.mounted) {
    AppToast.show(context, failure.localize(context.l10n), isError: true);
  }
  if (!cubit.isClosed) await cubit.load(silent: true);
  return result.isSuccess;
}

Widget _myId(BuildContext context) => CopyField(
  label: context.l10n.yourFriendId,
  value: context.read<AuthCubit>().state.user?.publicId ?? '',
);

class _PersonRow extends StatelessWidget {
  const _PersonRow(this.person, {this.subtitle, this.trailing, this.onTap});

  final Person person;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InfoRow(
    leading: PersonAvatar(
      url: person.avatarUrl,
      name: person.nickname,
      level: person.level,
    ),
    title: person.nickname,
    subtitle: subtitle ?? context.l10n.levelLabel(person.level),
    trailing: trailing,
    onTap: onTap,
  );
}

class FriendsPage extends StatelessWidget {
  const FriendsPage({super.key});

  Future<void> _open(BuildContext context, String path) async {
    final cubit = context.read<AsyncCubit<FriendsOverview>>();
    await context.push(path);
    if (!cubit.isClosed) await cubit.load(silent: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LoadedPage<FriendsOverview>(
      title: l10n.friends,
      create: () => getIt(),
      children: (context, data) => [
        _myId(context),
        const SizedBox(height: AppSpacing.md),
        for (final request in data.incoming) ...[
          AppCard(
            child: Column(
              children: [
                _PersonRow(
                  request.person,
                  subtitle: l10n.friendRequestIncoming,
                ),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: l10n.actionAccept,
                        size: AppButtonSize.sm,
                        onPressed: () => _act<FriendsOverview>(
                          context,
                          (r) => r.accept(request.person.id),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: AppButton(
                        label: l10n.actionDecline,
                        size: AppButtonSize.sm,
                        variant: AppButtonVariant.secondary,
                        onPressed: () => _act<FriendsOverview>(
                          context,
                          (r) => r.decline(request.person.id),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        if (data.friends.isEmpty)
          AppCard(
            child: Column(
              children: [
                Text(l10n.friendsEmptyTitle, style: context.text.h2),
                const SizedBox(height: AppSpacing.sm),
                Text(l10n.friendsEmptyBody, textAlign: TextAlign.center),
              ],
            ),
          )
        else
          AppCard(
            child: Column(
              children: [
                for (final friend in data.friends)
                  _PersonRow(
                    friend.person,
                    onTap: () => _open(
                      context,
                      AppRoute.friend.withParams({'id': friend.person.id}),
                    ),
                  ),
              ],
            ),
          ),
        if (data.outgoing.isNotEmpty) ...[
          SectionTitle(l10n.requestSent),
          AppCard(
            child: Column(
              children: [
                for (final request in data.outgoing)
                  _PersonRow(
                    request.person,
                    trailing: IconButton(
                      tooltip: l10n.actionCancelRequest,
                      onPressed: () => _act<FriendsOverview>(
                        context,
                        (r) => r.decline(request.person.id),
                      ),
                      icon: HugeIcon(
                        icon: AppIcons.close,
                        size: 20,
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: l10n.addFriend,
          icon: AppIcons.add,
          onPressed: () => _open(context, AppRoute.addFriend.path),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.myGifts,
          icon: AppIcons.gift,
          variant: AppButtonVariant.secondary,
          onPressed: () => context.push(AppRoute.gifts.path),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.blockedTitle,
          variant: AppButtonVariant.ghost,
          onPressed: () => _open(context, AppRoute.blocked.path),
        ),
      ],
    );
  }
}

class AddFriendPage extends StatefulWidget {
  const AddFriendPage({super.key, this.id});

  /// From a scanned code: searched at once.
  final String? id;

  @override
  State<AddFriendPage> createState() => _AddFriendPageState();
}

class _AddFriendPageState extends State<AddFriendPage> {
  late final _id = TextEditingController(text: widget.id);

  @override
  void dispose() {
    _id.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final invites = context.select<ConfigCubit, bool>(
      (config) => config.state.referralEnabled,
    );
    return BlocProvider(
      create: (_) {
        final cubit = getIt<AddFriendCubit>();
        if (widget.id case final id?) cubit.search(id);
        return cubit;
      },
      child: Scaffold(
        backgroundColor: context.colors.surface,
        appBar: ProgramAppBar(title: l10n.addFriend),
        body: BlocBuilder<AddFriendCubit, AddFriendState>(
          builder: (context, state) {
            final cubit = context.read<AddFriendCubit>();
            final found = state.found;
            final failure = state.failure;
            return ListView(
              padding: const EdgeInsets.all(AppSpacing.page),
              children: [
                Text(l10n.friendIdHint),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: l10n.friendIdField,
                  hint: 'A000000',
                  controller: _id,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.search,
                  errorText: failure == null
                      ? null
                      : state.notFound
                      ? l10n.friendNotFound
                      : failure.localize(l10n),
                  onChanged: (_) => cubit.reset(),
                  onSubmitted: cubit.search,
                ),
                const SizedBox(height: AppSpacing.md),
                if (state.notFound && invites) ...[
                  AppButton(
                    label: l10n.inviteFriends,
                    icon: AppIcons.gift,
                    variant: AppButtonVariant.secondary,
                    onPressed: () => context.push(AppRoute.referral.path),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                if (found == null) ...[
                  AppButton(
                    label: l10n.actionFind,
                    loading: state.busy,
                    onPressed: () => cubit.search(_id.text),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: l10n.scanQr,
                    icon: AppIcons.qrCode,
                    variant: AppButtonVariant.secondary,
                    onPressed: () async {
                      final id = await Navigator.of(context).push(
                        MaterialPageRoute<String>(
                          builder: (_) => const ScanFriendPage(),
                        ),
                      );
                      if (id == null || !mounted || cubit.isClosed) return;
                      _id.text = id;
                      await cubit.search(id);
                    },
                  ),
                ] else ...[
                  AppCard(child: _PersonRow(found.person)),
                  const SizedBox(height: AppSpacing.md),
                  if (found.relation == FriendRelation.none ||
                      found.relation == FriendRelation.incoming)
                    AppButton(
                      label: found.relation == FriendRelation.incoming
                          ? l10n.actionAccept
                          : l10n.sendRequest,
                      loading: state.busy,
                      onPressed: cubit.send,
                    )
                  else
                    Center(
                      child: StatusBadge(
                        label: switch (found.relation) {
                          FriendRelation.outgoing => l10n.requestSent,
                          FriendRelation.self => l10n.thisIsYou,
                          _ => l10n.alreadyFriends,
                        },
                        tone: StatusTone.info,
                      ),
                    ),
                ],
                const SizedBox(height: AppSpacing.xl),
                _myId(context),
                const SizedBox(height: AppSpacing.md),
                _MyQr(context.read<AuthCubit>().state.user?.publicId ?? ''),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _MyQr extends StatelessWidget {
  const _MyQr(this.id);

  final String id;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      children: [
        Semantics(
          label: context.l10n.friendQrHint,
          child: ColoredBox(
            color: Colors.white,
            child: QrImageView(data: friendLink(id), size: 176),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        ExcludeSemantics(
          child: Text(
            context.l10n.friendQrHint,
            style: context.text.bodySm,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
  );
}

class FriendPage extends StatelessWidget {
  const FriendPage({super.key, required this.id});

  final String id;

  Future<void> _menu(BuildContext context, Person person) async {
    final l10n = context.l10n;
    final block = await showAppSheet<bool>(
      context,
      title: person.nickname,
      closeLabel: l10n.actionClose,
      builder: (sheet) => _Actions(
        children: [
          AppButton(
            label: l10n.friendRemove,
            variant: AppButtonVariant.secondary,
            onPressed: () => Navigator.of(sheet).pop(false),
          ),
          AppButton(
            label: l10n.friendBlock,
            variant: AppButtonVariant.danger,
            onPressed: () => Navigator.of(sheet).pop(true),
          ),
        ],
      ),
    );
    if (block == null || !context.mounted) return;
    final action = block ? l10n.friendBlock : l10n.friendRemove;
    final confirmed = await showAppSheet<bool>(
      context,
      title: action,
      closeLabel: l10n.actionClose,
      builder: (sheet) => _Actions(
        children: [
          Text(
            block
                ? l10n.friendBlockBody(person.nickname)
                : l10n.friendRemoveBody(person.nickname),
          ),
          AppButton(
            label: action,
            variant: AppButtonVariant.danger,
            onPressed: () => Navigator.of(sheet).pop(true),
          ),
          AppButton(
            label: l10n.actionCancel,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(sheet).pop(false),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final result = await (block
        ? getIt<FriendsRepository>().block(person.id)
        : getIt<FriendsRepository>().remove(person.id));
    if (!context.mounted) return;
    switch (result) {
      case Success():
        context.pop();
      case Error(:final failure):
        AppToast.show(context, failure.localize(l10n), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LoadedPage<FriendProfile>(
      title: l10n.friends,
      create: () => getIt(param1: id),
      children: (context, data) {
        final person = data.friend.person;
        return [
          Center(
            child: PersonAvatar(
              url: person.avatarUrl,
              name: person.nickname,
              size: 112,
              level: person.level,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            person.nickname,
            style: context.text.h1,
            textAlign: TextAlign.center,
          ),
          Text(
            '${l10n.levelLabel(person.level)} · ID ${person.id}',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          _GiveButton(person.id),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: '${l10n.friendRemove} / ${l10n.friendBlock}',
            variant: AppButtonVariant.ghost,
            onPressed: () => _menu(context, person),
          ),
          if (data.gifts.isNotEmpty) ...[
            SectionTitle(l10n.myGifts),
            AppCard(
              child: Column(
                children: [for (final gift in data.gifts) GiftRow(gift)],
              ),
            ),
          ],
        ];
      },
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.page,
      0,
      AppSpacing.page,
      AppSpacing.xxl,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final child in children) ...[
          child,
          const SizedBox(height: AppSpacing.md),
        ],
      ],
    ),
  );
}

class BlockedPage extends StatelessWidget {
  const BlockedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LoadedPage<List<Person>>(
      title: l10n.blockedTitle,
      create: () => getIt(),
      children: (context, people) => [
        if (people.isEmpty)
          Text(l10n.blockedEmpty, textAlign: TextAlign.center)
        else
          for (final person in people) ...[
            AppCard(
              child: Column(
                children: [
                  _PersonRow(person),
                  AppButton(
                    label: l10n.friendUnblock,
                    size: AppButtonSize.sm,
                    variant: AppButtonVariant.secondary,
                    onPressed: () => _act<List<Person>>(
                      context,
                      (r) => r.unblock(person.id),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
      ],
    );
  }
}

/// Opens the catalog with this friend chosen for the checkout.
class _GiveButton extends StatefulWidget {
  const _GiveButton(this.friendId);

  final String friendId;

  @override
  State<_GiveButton> createState() => _GiveButtonState();
}

class _GiveButtonState extends State<_GiveButton> {
  // A link can take the person elsewhere without closing the catalog first.
  @override
  void dispose() {
    giftFriendId = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppButton(
    label: context.l10n.giveEsim,
    icon: AppIcons.gift,
    onPressed: () async {
      giftFriendId = widget.friendId;
      await context.push(AppRoute.search.path);
      giftFriendId = null;
    },
  );
}
