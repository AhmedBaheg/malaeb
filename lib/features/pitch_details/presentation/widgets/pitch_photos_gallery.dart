import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_hero_photo.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_photo_thumbnail.dart';

class PitchPhotosGallery extends StatelessWidget {
  const PitchPhotosGallery({
    super.key,
    required this.images,
    required this.selectedIndex,
    required this.badgeLabel,
    required this.onPhotoSelected,
  });

  final List<String> images;
  final int selectedIndex;
  final String badgeLabel;
  final ValueChanged<int> onPhotoSelected;

  @override
  Widget build(BuildContext context) {
    final safeIndex = images.isEmpty
        ? 0
        : selectedIndex.clamp(0, images.length - 1);

    return Column(
      children: [
        PitchHeroPhoto(
          path: images.isEmpty ? '' : images[safeIndex],
          badgeLabel: badgeLabel,
        ),
        if (images.length > 1) ...[
          SizedBox(height: AppDimensions.spaceXs.h),
          Row(
            children: List.generate(images.length, (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: index < images.length - 1
                        ? AppDimensions.spaceXs.w
                        : 0,
                  ),
                  child: PitchPhotoThumbnail(
                    path: images[index],
                    isSelected: index == safeIndex,
                    onTap: () => onPhotoSelected(index),
                  ),
                ),
              );
            }),
          ),
        ],
      ],
    );
  }
}
