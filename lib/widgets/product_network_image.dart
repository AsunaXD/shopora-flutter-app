import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

/// Shared network image widget with consistent loading and error fallback UI.
class ProductNetworkImage extends StatelessWidget {
  const ProductNetworkImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.contain,
    this.errorIconSize,
    this.showLoadingIndicator = true,
  });

  final String imageUrl;
  final BoxFit fit;
  final double? errorIconSize;
  final bool showLoadingIndicator;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      fit: fit,
      loadingBuilder: showLoadingIndicator
          ? (context, child, progress) {
              if (progress == null) return child;
              return const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.primary,
                  ),
                ),
              );
            }
          : null,
      errorBuilder: (_, _, _) => Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: errorIconSize ?? 28.sp,
          color: AppColors.textHint,
        ),
      ),
    );
  }
}
