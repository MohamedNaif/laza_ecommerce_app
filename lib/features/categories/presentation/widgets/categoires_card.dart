import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/features/categories/data/models/category_model.dart';

class CategoriesCard extends StatefulWidget {
  const CategoriesCard({
    super.key,
    this.category,
    this.onTap,
    this.elevation = 4,
    this.width = 280,
  });

  final CategoryItemModel? category;
  final VoidCallback? onTap;
  final double elevation;
  final double width;

  @override
  State<CategoriesCard> createState() => _CategoriesCardState();
}

class _CategoriesCardState extends State<CategoriesCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _scaleAnimation;
  bool isHovering = false;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(_hoverController);
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Show only the image (no title/text)
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          width: widget.width,
          height: 96, // fixed height for consistent layout
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isHovering ? 0.12 : 0.08),
                blurRadius: isHovering ? 16 : 12,
                offset: Offset(0, isHovering ? 8 : 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: _buildCategoryImageOnly(),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryImageOnly() {
    final url = widget.category?.coverPictureUrl;
    if (url == null || url.isEmpty) {
      return Container(
        color: AppColors.primary50,
        child: Center(
          child: Icon(
            Icons.category_outlined,
            color: AppColors.primary600,
            size: 36,
          ),
        ),
      );
    }

    // Try SVG first; if your images are raster use Image.network instead.
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: SvgPicture.network(
        url,
        fit: BoxFit.scaleDown,
        width: double.infinity,
        height: double.infinity,
        placeholderBuilder: (context) => Container(
          color: AppColors.primary50,
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        ),
        errorBuilder: (context, error, stackTrace) {
          // fallback to raster image in case SVG fails
          return Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (c, e, st) => Container(
              color: AppColors.primary50,
              child: Center(
                child: Icon(
                  Icons.image_not_supported_outlined,
                  size: 36,
                  color: AppColors.primary600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
