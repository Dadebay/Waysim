import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/localization/failure_localizer.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../auth/domain/entities/user.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../friends/presentation/widgets/person_avatar.dart';

/// The middle square of a photo as a 512 px PNG: always under the server's
/// 2 MB, and without the place and time stored in the original.
Future<Uint8List> squareAvatar(Uint8List bytes) async {
  const side = 512.0;
  final codec = await ui.instantiateImageCodec(bytes);
  final image = (await codec.getNextFrame()).image;
  final edge = image.width < image.height ? image.width : image.height;
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawImageRect(
    image,
    Rect.fromLTWH(
      (image.width - edge) / 2,
      (image.height - edge) / 2,
      edge.toDouble(),
      edge.toDouble(),
    ),
    const Rect.fromLTWH(0, 0, side, side),
    Paint()..filterQuality = FilterQuality.medium,
  );
  final picture = recorder.endRecording();
  final square = await picture.toImage(side.toInt(), side.toInt());
  final data = await square.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  picture.dispose();
  square.dispose();
  codec.dispose();
  return data!.buffer.asUint8List();
}

/// My photo with my level; a tap changes or removes it.
class AvatarButton extends StatefulWidget {
  const AvatarButton({super.key, required this.user});

  final User user;

  @override
  State<AvatarButton> createState() => _AvatarButtonState();
}

class _AvatarButtonState extends State<AvatarButton> {
  bool _busy = false;

  Future<void> _edit() async {
    final l10n = context.l10n;
    final remove = await showAppSheet<bool>(
      context,
      title: l10n.photoTitle,
      subtitle: l10n.photoVisible,
      closeLabel: l10n.actionClose,
      builder: (sheet) => Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          0,
          AppSpacing.page,
          AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppButton(
              label: l10n.photoChoose,
              onPressed: () => Navigator.of(sheet).pop(false),
            ),
            if (widget.user.avatarUrl != null) ...[
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: l10n.photoRemove,
                variant: AppButtonVariant.ghost,
                onPressed: () => Navigator.of(sheet).pop(true),
              ),
            ],
          ],
        ),
      ),
    );
    if (remove == null || !mounted) return;
    final repository = getIt<AuthRepository>();
    final auth = context.read<AuthCubit>();
    final Result<User> result;
    try {
      if (remove) {
        setState(() => _busy = true);
        result = await repository.deleteAvatar();
      } else {
        final file = await ImagePicker().pickImage(
          source: ImageSource.gallery,
          maxWidth: 2048,
          maxHeight: 2048,
        );
        if (file == null || !mounted) return;
        setState(() => _busy = true);
        result = await repository.uploadAvatar(
          await squareAvatar(await file.readAsBytes()),
          'avatar.png',
        );
      }
    } on Object {
      // No access to the photos, or a file that is not a picture.
      if (mounted) AppToast.show(context, l10n.photoFailed, isError: true);
      return;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    switch (result) {
      case Success(:final data):
        // Signed out meanwhile: the answer must not sign the person in again.
        if (auth.state.user?.publicId == data.publicId) auth.userUpdated(data);
      case Error(:final failure):
        if (mounted) {
          AppToast.show(context, failure.localize(l10n), isError: true);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;
    final name = user.name;
    return Semantics(
      button: true,
      label: context.l10n.photoTitle,
      child: InkResponse(
        key: const ValueKey('profile-avatar'),
        onTap: _busy ? null : _edit,
        radius: 36,
        child: Stack(
          alignment: Alignment.center,
          children: [
            PersonAvatar(
              url: user.avatarUrl,
              name: name != null && name.isNotEmpty ? name : user.email,
              size: 56,
              level: user.rewards.level,
            ),
            if (_busy) const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
