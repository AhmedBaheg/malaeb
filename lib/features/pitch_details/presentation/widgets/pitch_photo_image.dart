import 'package:flutter/material.dart';

import 'package:malaeb/core/theme/app_colors.dart';

class PitchPhotoImage extends StatelessWidget {
  const PitchPhotoImage({super.key, required this.path});

  final String path;

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      color: AppColors.shimmerBase,
      alignment: Alignment.center,
      child: const Icon(
        Icons.stadium_outlined,
        color: AppColors.textMuted,
      ),
    );

    if (path.isEmpty) return placeholder;

    final isRemote = path.startsWith('http://') || path.startsWith('https://');
    final image = isRemote
        ? Image.network(
            path,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => placeholder,
          )
        : Image.asset(
            path,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => placeholder,
          );

    return image;
  }
}
