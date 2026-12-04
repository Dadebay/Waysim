import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_icons.dart';
import '../../core/di/injector.dart';
import '../../core/services/store_version_service.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/app_logger.dart';
import '../../core/utils/extensions/context_extensions.dart';
import '../../core/utils/store_links.dart';
import '../../core/widgets/app_bottom_sheet.dart';
import '../../core/widgets/app_button.dart';

/// Checks the store on every launch and, if a newer version is out, slides up
/// a sheet. "Not now" only closes it; it comes back next launch.
/// Silent on any failure. The mandatory (blocking) case stays with
/// ForceUpdateGate.
Future<void> checkForStoreUpdate(
  BuildContext context, {
  StoreVersionService? service,
  String? currentVersion,
  String? fallbackUrl,
}) async {
  try {
    await _check(
      context,
      service: service,
      currentVersion: currentVersion,
      fallbackUrl: fallbackUrl,
    );
  } on Object catch (e) {
    AppLogger.w('Update prompt skipped: $e');
  }
}

Future<void> _check(
  BuildContext context, {
  StoreVersionService? service,
  String? currentVersion,
  String? fallbackUrl,
}) async {
  final store = service ?? getIt<StoreVersionService>();
  final current = currentVersion ?? (await PackageInfo.fromPlatform()).version;

  final release = await store.newerThan(current);
  if (release == null || !context.mounted) return;

  final url = storeUri(preferred: release.url, fallback: fallbackUrl);
  AppLogger.group(
    'UPDATE sheet opened',
    lines: ['Update button opens ${AnsiColor.paint('$url', AnsiColor.cyan)}'],
  );

  await showAppSheet<void>(
    context,
    showClose: false,
    builder: (_) => UpdateSheet(
      currentVersion: current,
      newVersion: release.version,
      onUpdate: () => launchUrl(url, mode: LaunchMode.externalApplication),
    ),
  );
}

class UpdateSheet extends StatelessWidget {
  const UpdateSheet({
    super.key,
    required this.currentVersion,
    required this.newVersion,
    required this.onUpdate,
  });

  final String currentVersion;
  final String? newVersion;
  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.md,
        AppSpacing.page,
        AppSpacing.xxl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: AppSpacing.lg),
          _Badge(color: c.primarySubtle, ring: c.link),
          const SizedBox(height: AppSpacing.xl),
          Text(
            l10n.updateAvailableTitle,
            style: context.text.h1,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.updateAvailableBody,
            style: context.text.body.copyWith(color: c.textSecondary),
            textAlign: TextAlign.center,
          ),
          if (newVersion != null) ...[
            const SizedBox(height: AppSpacing.lg),
            _VersionPill(from: currentVersion, to: newVersion!),
          ],
          const SizedBox(height: AppSpacing.xxl),
          AppButton(
            label: l10n.updateRequiredAction,
            icon: AppIcons.sparkles,
            onPressed: () {
              onUpdate();
              Navigator.of(context).maybePop();
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: l10n.updateAvailableLater,
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.color, required this.ring});

  final Color color;
  final Color ring;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 112,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.45),
      ),
      child: Center(
        child: Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          child: Center(
            child: HugeIcon(icon: AppIcons.sparkles, size: 40, color: ring),
          ),
        ),
      ),
    );
  }
}

class _VersionPill extends StatelessWidget {
  const _VersionPill({required this.from, required this.to});

  final String from;
  final String to;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final small = context.text.bodySm;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: c.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('v$from', style: small.copyWith(color: c.textSecondary)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Text('→', style: small.copyWith(color: c.textSecondary)),
          ),
          Text(
            'v$to',
            style: small.copyWith(
              color: c.successText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
