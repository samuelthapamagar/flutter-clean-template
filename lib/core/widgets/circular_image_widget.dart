import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/material.dart';

class CircularImageWidget extends StatelessWidget {
  const CircularImageWidget({
    required this.imageUrl,
    this.radius = 20,
    this.borderWidth = 2,
    this.fit = BoxFit.cover,
    this.errorBuilder,
    this.unsupportedImageBuilder,
    super.key,
  });

  final String imageUrl;
  final double radius;
  final double borderWidth;
  final BoxFit fit;

  final Widget Function(BuildContext, Object, StackTrace?)? errorBuilder;
  final UnsupportedImageWidgetBuilder? unsupportedImageBuilder;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius + borderWidth,
      backgroundColor: Theme.of(context).colorScheme.outline,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(2000),
        child: CachedNetworkImage(
          height: radius * 2,
          width: radius * 2,
          imageUrl: imageUrl,
          errorBuilder: errorBuilder,
          unsupportedImageBuilder: unsupportedImageBuilder,
          fit: fit,
        ),
      ),
    );
  }
}
