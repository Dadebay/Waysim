import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../rewards/presentation/widgets/rewards_widgets.dart';

/// What a friend's code holds: the phone's own camera opens it in the app too.
String friendLink(String id) => 'waysim://friend/$id';

/// The id in a scanned code, or null for a code that is not ours.
String? friendIdFromCode(String? code) => RegExp(
  r'^(?:waysim://friend/)?([A-Z][0-9]{1,12})$',
  caseSensitive: false,
).firstMatch(code?.trim() ?? '')?.group(1)?.toUpperCase();

/// Pops with the friend's id.
class ScanFriendPage extends StatefulWidget {
  const ScanFriendPage({super.key});

  @override
  State<ScanFriendPage> createState() => _ScanFriendPageState();
}

class _ScanFriendPageState extends State<ScanFriendPage> {
  bool _done = false;

  void _detected(BarcodeCapture capture) {
    if (_done || !mounted) return;
    for (final code in capture.barcodes) {
      if (friendIdFromCode(code.rawValue) case final id?) {
        _done = true;
        Navigator.of(context).pop(id);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: ProgramAppBar(title: context.l10n.scanQr),
    body: MobileScanner(
      onDetect: _detected,
      errorBuilder: (context, _) => ColoredBox(
        color: context.colors.surface,
        child: EmptyState(
          icon: AppIcons.qrCode,
          title: context.l10n.scanQrNoCamera,
        ),
      ),
    ),
  );
}
