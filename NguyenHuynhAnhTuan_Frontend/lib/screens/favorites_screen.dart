import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../state/app_state.dart';
import '../widgets/common_widgets.dart';
import '../services/backend_monitor.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  bool _isGrid = false;
  int _selectedTag = 0;
  final _tags = ['Summer', 'T-Shirts', 'Shirts'];
  final _state = AppState();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        final favs = _state.favoriteProducts;
        return Scaffold(
          body: BackendAwareBody(
            child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Favorites',
                          style: TextStyle(
                              fontSize: 28, fontWeight: FontWeight.w800)),
                      IconButton(
                          icon: const Icon(Icons.search), onPressed: () {}),
                    ],
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: _tags.length,
                    itemBuilder: (context, i) {
                      final selected = i == _selectedTag;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedTag = i),
                        child: Container(
                          margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: selected ? AppTheme.black : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: selected
                                    ? AppTheme.black
                                    : AppTheme.greyBorder),
                          ),
                          child: Center(
                            child: Text(
                              _tags[i],
                              style: TextStyle(
                                color: selected ? Colors.white : AppTheme.black,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Row(
                    children: [
                      const Icon(Icons.tune, size: 18),
                      const SizedBox(width: 4),
                      const Text('Filters', style: TextStyle(fontSize: 13)),
                      const SizedBox(width: 16),
                      const Icon(Icons.sort, size: 18),
                      const SizedBox(width: 4),
                      const Text('Price: lowest to high',
                          style: TextStyle(fontSize: 13)),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => setState(() => _isGrid = !_isGrid),
                        child: Icon(
                          _isGrid ? Icons.view_list : Icons.grid_view,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: favs.isEmpty
                      ? const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.favorite_border,
                                  size: 80, color: AppTheme.greyBorder),
                              SizedBox(height: 16),
                              Text('No favorites yet',
                                  style: TextStyle(color: AppTheme.greyText)),
                            ],
                          ),
                        )
                      : _isGrid
                          ? GridView.builder(
                              padding: const EdgeInsets.all(16),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.6,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                              ),
                              itemCount: favs.length,
                              itemBuilder: (context, i) => ProductCard(
                                  product: favs[i], isGrid: true),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.all(16),
                              itemCount: favs.length,
                              itemBuilder: (context, i) {
                                final p = favs[i];
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: p.imageUrl.startsWith('asset:')
                                          ? Image.asset(
                                              p.imageUrl.replaceFirst('asset:', ''),
                                              width: 80,
                                              height: 100,
                                              fit: BoxFit.cover,
                                              errorBuilder: (ctx, err, st) =>
                                                  Container(
                                                      width: 80,
                                                      height: 100,
                                                      color: AppTheme.grey),
                                            )
                                          : CachedNetworkImage(imageUrl: p.imageUrl,
                                              width: 80,
                                              height: 100,
                                              fit: BoxFit.cover,
                                              errorWidget: (context, url, error) =>
                                                  Container(
                                                      width: 80,
                                                      height: 100,
                                                      color: AppTheme.grey),
                                            ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(p.brand,
                                                style: const TextStyle(
                                                    color: AppTheme.greyText,
                                                    fontSize: 11)),
                                            Text(p.name,
                                                style: const TextStyle(
                                                    fontWeight:
                                                        FontWeight.w600)),
                                            Text(
                                                'Color: ${p.colors.first}, Size: L',
                                                style: const TextStyle(
                                                    color: AppTheme.greyText,
                                                    fontSize: 12)),
                                            StarRating(
                                                rating: p.rating,
                                                reviewCount: p.reviewCount),
                                            Text('\$${p.price}'),
                                          ],
                                        ),
                                      ),
                                      Column(
                                        children: [
                                          GestureDetector(
                                            onTap: () =>
                                                _state.toggleFavorite(p),
                                            child: const Icon(Icons.close,
                                                size: 18,
                                                color: AppTheme.greyText),
                                          ),
                                          const SizedBox(height: 24),
                                          Container(
                                            width: 36,
                                            height: 36,
                                            decoration: const BoxDecoration(
                                              color: AppTheme.primary,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                                Icons.shopping_cart_outlined,
                                                size: 18,
                                                color: Colors.white),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                ),
              ],
            ),
          ),
          ),
        );
      },
    );
  }
}


