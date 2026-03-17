import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../resources/constants/colors.dart';
import '../../widgets/custom_shimmer.dart';

class CustomCacheImageWidget extends StatelessWidget {
  final String imageUrl;
  final double heightShimmer;
  final double widthShimmer;
  final double imageHeight;
  final double imagewidth;
  final BoxFit? fit;
  const CustomCacheImageWidget({
    super.key,
    required this.imageUrl,
    this.heightShimmer = 120,
    this.widthShimmer = 120,
    required this.imageHeight,
    required this.imagewidth,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        placeholder: (context, url) => CustomShimmer(
          color: TarotColors.textSecondary,
          height: heightShimmer,
          width: widthShimmer,
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
        height: imageHeight,
        width: imagewidth,
        fit: fit,
      ),
    );
  }
}
