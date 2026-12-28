import 'package:flutter/material.dart';

import '../../../../core/utils/extensions/context_extensions.dart';
import '../../../rewards/presentation/widgets/rewards_widgets.dart';

/// Photo when there is one that loads, else the first letter.
class PersonAvatar extends StatelessWidget {
  const PersonAvatar({
    super.key,
    this.url,
    required this.name,
    this.size = 44,
    this.level,
  });

  final String? url;
  final String name;
  final double size;

  /// Puts the level's pin on the photo.
  final int? level;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final fallback = Center(
      child: Text(
        name.isEmpty ? '' : name.characters.first.toUpperCase(),
        textScaler: TextScaler.noScaling,
        style: context.text.h2.copyWith(color: c.link, fontSize: size * 0.4),
      ),
    );
    final photo = ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: c.primarySubtle,
          shape: BoxShape.circle,
        ),
        child: url?.startsWith('http') ?? false
            ? Image.network(
                url!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => fallback,
              )
            : fallback,
      ),
    );
    final level = this.level;
    if (level == null) return photo;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        photo,
        PositionedDirectional(
          end: size * -0.16,
          bottom: size * -0.1,
          child: LevelBadge(level, size: size * 0.55),
        ),
      ],
    );
  }
}
