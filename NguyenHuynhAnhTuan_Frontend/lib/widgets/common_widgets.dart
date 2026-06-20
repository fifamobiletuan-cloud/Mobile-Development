import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../screens/product_detail_screen.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isGrid;
  final double? imageHeight;
  const ProductCard({super.key, required this.product, this.isGrid = true, this.imageHeight});

  bool get _isAssetImage => product.imageUrl.startsWith('asset:');
  String get _assetPath => product.imageUrl.replaceFirst('asset:', '');

  Widget _buildProductImage({required double width, required double height, int? cacheWidth}) {
    if (_isAssetImage) {
      return Image.asset(
        _assetPath,
        width: width,
        height: height,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        cacheWidth: cacheWidth,
        errorBuilder: (context, error, stackTrace) => Container(
          width: width,
          height: height,
          color: AppTheme.grey,
          child: const Icon(Icons.broken_image_outlined, color: AppTheme.greyText),
        ),
      );
    }
    return CachedNetworkImage(
      imageUrl: product.imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      alignment: Alignment.topCenter,
      memCacheWidth: cacheWidth ?? 300,
      httpHeaders: const {'Accept': 'image/*'},
      errorWidget: (context, url, error) => Container(
        width: width,
        height: height,
        color: AppTheme.grey,
        child: const Icon(Icons.broken_image_outlined, color: AppTheme.greyText),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppState();
    return ListenableBuilder(
      listenable: state,
      builder: (context, child) {
        return GestureDetector(
          onTap: () => Navigator.of(context, rootNavigator: true).push(
            MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
          ),
          child: isGrid ? _buildGrid(context) : _buildList(context),
        );
      },
    );
  }

  Widget _buildGrid(BuildContext context) {
    final state = AppState();
    Widget imageContent = Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: _buildProductImage(
            width: double.infinity,
            height: imageHeight ?? double.infinity,
            cacheWidth: 300,
          ),
        ),
        if (product.discountPercent != null && product.discountPercent! > 0)
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '-${product.discountPercent}%',
                style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        if (product.isNew)
          Positioned(
            top: (product.discountPercent != null && product.discountPercent! > 0) ? 28 : 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.black,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'NEW',
                style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        Positioned(
          bottom: 8,
          right: 8,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (state.isFavorite(product)) {
                state.toggleFavorite(product);
              } else {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (ctx) => AddToFavoritesBottomSheet(product: product),
                );
              }
            },
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                state.isFavorite(product) ? Icons.favorite : Icons.favorite_border,
                size: 20,
                color: state.isFavorite(product) ? AppTheme.primary : AppTheme.greyText,
              ),
            ),
          ),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (imageHeight != null)
          SizedBox(height: imageHeight, child: imageContent)
        else
          Expanded(child: imageContent),
        const SizedBox(height: 6),
        Text(product.brand, style: const TextStyle(color: AppTheme.greyText, fontSize: 11)),
        Text(product.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        StarRating(rating: product.rating, reviewCount: product.reviewCount),
        const SizedBox(height: 4),
        Row(
          children: [
            if (product.originalPrice != null) ...[
              Text(
                '${product.originalPrice!.toInt()}\$',
                style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  color: AppTheme.greyText,
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '${product.price.toInt()}\$',
                style: const TextStyle(color: AppTheme.primary, fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ] else
              Text('${product.price}\$', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          ],
        ),
      ],
    );
  }

  Widget _buildList(BuildContext context) {
    final state = AppState();
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: _buildProductImage(
              width: 80,
              height: 100,
              cacheWidth: 160,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                Text(product.brand, style: const TextStyle(color: AppTheme.greyText, fontSize: 12)),
                const SizedBox(height: 4),
                StarRating(rating: product.rating, reviewCount: product.reviewCount),
                const SizedBox(height: 4),
                Row(
                  children: [
                    if (product.originalPrice != null) ...[
                      Text('${product.originalPrice!.toInt()}\$',
                          style: const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: AppTheme.greyText,
                              fontSize: 12)),
                      const SizedBox(width: 4),
                      Text('${product.price.toInt()}\$',
                          style: const TextStyle(
                              color: AppTheme.primary,
                              fontWeight: FontWeight.bold)),
                    ] else
                      Text('${product.price}\$',
                          style: const TextStyle(fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              if (state.isFavorite(product)) {
                state.toggleFavorite(product);
              } else {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (ctx) => AddToFavoritesBottomSheet(product: product),
                );
              }
            },
            child: Icon(
              state.isFavorite(product) ? Icons.favorite : Icons.favorite_border,
              color: state.isFavorite(product) ? AppTheme.primary : AppTheme.greyText,
            ),
          ),
        ],
      ),
    );
  }
}

class StarRating extends StatelessWidget {
  final double rating;
  final int reviewCount;
  final double size;

  const StarRating({super.key, required this.rating, required this.reviewCount, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(5, (i) {
          if (i < rating.floor()) {
            return Icon(Icons.star, size: size, color: AppTheme.starColor);
          } else if (i < rating) {
            return Icon(Icons.star_half, size: size, color: AppTheme.starColor);
          } else {
            return Icon(Icons.star_border, size: size, color: AppTheme.starColor);
          }
        }),
        const SizedBox(width: 4),
        Text('($reviewCount)', style: TextStyle(fontSize: size - 2, color: AppTheme.greyText)),
      ],
    );
  }
}

class RedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool outlined;

  const RedButton({super.key, required this.text, required this.onPressed, this.outlined = false});

  @override
  Widget build(BuildContext context) {
    if (outlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 52),
          side: const BorderSide(color: AppTheme.black),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text(text,
            style: const TextStyle(
                color: AppTheme.black, fontWeight: FontWeight.w700, letterSpacing: 1.2)),
      );
    }
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

class SocialButton extends StatelessWidget {
  final String asset; // 'G' for Google, 'f' for Facebook
  final VoidCallback onTap;

  const SocialButton({super.key, required this.asset, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: AppTheme.greyBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha:0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: asset == 'G'
              ? ClipOval(
                  child: Image.asset(
                    'assets/images/google_icon.png',
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                  ),
                )
              : ClipOval(
                  child: Image.asset(
                    'assets/images/facebook_icon.png',
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                  ),
                ),
        ),
      ),
    );
  }
}

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final int cartCount;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.cartCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppTheme.primary,
      unselectedItemColor: AppTheme.greyText,
      selectedLabelStyle: const TextStyle(fontSize: 10),
      unselectedLabelStyle: const TextStyle(fontSize: 10),
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
        const BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Shop'),
        BottomNavigationBarItem(
          icon: Stack(
            children: [
              const Icon(Icons.shopping_cart_outlined),
              if (cartCount > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: const BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(color: Colors.white, fontSize: 9),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          label: 'Bag',
        ),
        const BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favorites'),
        const BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}


class AddToFavoritesBottomSheet extends StatefulWidget {
  final Product product;
  const AddToFavoritesBottomSheet({super.key, required this.product});

  @override
  State<AddToFavoritesBottomSheet> createState() => _AddToFavoritesBottomSheetState();
}

class _AddToFavoritesBottomSheetState extends State<AddToFavoritesBottomSheet> {
  String? selectedSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.grey,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Select size', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: widget.product.sizes.map((s) => GestureDetector(
              onTap: () => setState(() => selectedSize = s),
              child: Container(
                width: 90,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selectedSize == s ? AppTheme.primary : Colors.white,
                  border: Border.all(color: selectedSize == s ? AppTheme.primary : AppTheme.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    s,
                    style: TextStyle(
                      fontWeight: selectedSize == s ? FontWeight.bold : FontWeight.normal,
                      color: selectedSize == s ? Colors.white : AppTheme.black,
                    ),
                  ),
                ),
              ),
            )).toList(),
          ),
          const SizedBox(height: 24),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Size info', style: TextStyle(fontSize: 14)),
            trailing: const Icon(Icons.chevron_right, color: AppTheme.greyText),
            onTap: () {},
          ),
          const SizedBox(height: 24),
          RedButton(
            text: 'ADD TO FAVORITES',
            onPressed: () {
              if (selectedSize == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please select a size first!')),
                );
                return;
              }
              final state = AppState();
              if (!state.isFavorite(widget.product)) {
                state.toggleFavorite(widget.product);
              }
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Added to favorites (Size: $selectedSize)')),
              );
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
