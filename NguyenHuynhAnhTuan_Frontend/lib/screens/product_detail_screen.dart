import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:io';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';
import '../state/app_state.dart';
import '../services/product_service.dart';
import '../services/backend_monitor.dart';
import 'reviews_screen.dart';

Widget _buildDetailImage(String imageUrl, {BoxFit fit = BoxFit.cover, Alignment alignment = Alignment.topCenter, double? width, double? height}) {
  if (imageUrl.startsWith('asset:')) {
    final path = imageUrl.replaceFirst('asset:', '');
    return Image.asset(
      path,
      fit: fit,
      alignment: alignment,
      width: width,
      height: height,
      errorBuilder: (ctx, err, st) => Container(color: AppTheme.grey),
    );
  }
  return CachedNetworkImage(
    imageUrl: imageUrl,
    fit: fit,
    alignment: alignment,
    width: width,
    height: height,
    errorWidget: (ctx, url, err) => Container(color: AppTheme.grey),
  );
}

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? _selectedSize;
  String _selectedColor = 'Black';
  final _state = AppState();
  List<Product> _relatedProducts = [];
  bool _isLoadingRelated = true;
  String? _relatedError;
  late Future<List<Review>> _reviewsFuture;
  late double _localRating;
  late int _localReviewCount;

  @override
  void initState() {
    super.initState();
    _localRating = widget.product.rating;
    _localReviewCount = widget.product.reviewCount;
    _reviewsFuture = _fetchAndUpdateReviews();
    _loadRelatedProducts();
  }

  Future<List<Review>> _fetchAndUpdateReviews() async {
    List<Review> reviews;
    if (widget.product.imageUrl.startsWith('asset:')) {
      await Future.delayed(const Duration(milliseconds: 500));
      reviews = List.generate(
        widget.product.reviewCount > 0 ? widget.product.reviewCount : 3,
        (i) => Review(
          id: i,
          userName: 'User ${i + 1}',
          personAvatar: 'https://i.pravatar.cc/150?u=${widget.product.id}$i',
          rating: widget.product.rating > 0 ? widget.product.rating : 4.5,
          date: 'May 10, 2026',
          comment: 'Rất tuyệt vời, tôi rất thích sản phẩm này!',
          helpfulCount: i,
        ),
      );
    } else {
      reviews = await ProductService.fetchReviews(widget.product.id);
    }
    
    if (mounted) {
      setState(() {
        _localReviewCount = reviews.length;
        if (_localReviewCount > 0) {
          final total = reviews.map((r) => r.rating).reduce((a, b) => a + b);
          _localRating = (total / _localReviewCount * 10).roundToDouble() / 10.0;
        } else {
          _localRating = 0.0;
        }
      });
    }
    return reviews;
  }

  Future<void> _loadRelatedProducts() async {
    try {
      final all = await ProductService.fetchAllProducts();
      if (mounted) {
        setState(() {
          _relatedProducts = all.where((p) => p.id != widget.product.id).toList();
          _isLoadingRelated = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _relatedError = e.toString();
          _isLoadingRelated = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Scaffold(
      body: BackendAwareBody(
        child: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _buildDetailImage(product.imageUrl),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => _showSizeSheet(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppTheme.greyBorder),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _selectedSize ?? 'Select size',
                                style: const TextStyle(fontSize: 13),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.keyboard_arrow_down, size: 16),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      DropdownButton<String>(
                        value: _selectedColor,
                        items: product.colors
                            .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                            .toList(),
                        onChanged: (v) => setState(() => _selectedColor = v!),
                        underline: const SizedBox(),
                        style: const TextStyle(color: AppTheme.black, fontSize: 13),
                        icon: const Icon(Icons.keyboard_arrow_down, size: 18),
                      ),
                      const Spacer(),
                      ListenableBuilder(
                        listenable: _state,
                        builder: (context, _) => GestureDetector(
                          onTap: () => _state.toggleFavorite(product),
                          child: Icon(
                            _state.isFavorite(product)
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: _state.isFavorite(product)
                                ? AppTheme.primary
                                : AppTheme.greyText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.brand,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w800)),
                          Text(product.name,
                              style: TextStyle(
                                  color: AppTheme.greyText, fontSize: 13)),
                          const SizedBox(height: 4),
                          GestureDetector(
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => ReviewsScreen(product: product)),
                              );
                              setState(() {
                                _reviewsFuture = _fetchAndUpdateReviews();
                              });
                            },
                            child: Row(
                              children: [
                                StarRating(
                                    rating: _localRating,
                                    reviewCount: _localReviewCount),
                                const SizedBox(width: 4),
                                const Icon(Icons.chevron_right,
                                    size: 16, color: AppTheme.greyText),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Text('${product.price.toInt()}\$',
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    product.description.isNotEmpty
                        ? product.description
                        : '${product.name} - ${product.brand}',
                    style: const TextStyle(color: AppTheme.greyText, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  RedButton(
                    text: 'ADD TO CART',
                    onPressed: () {
                      if (_selectedSize == null) {
                        _showSizeSheet(context);
                      } else {
                        _state.addToCart(product, _selectedSize!, _selectedColor);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Added to cart!')),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Shipping info'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Support'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Rating & Reviews',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w700)),
                      TextButton(
                        onPressed: () async {
                          await Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (_) => ReviewsScreen(product: product)));
                          setState(() {
                            _reviewsFuture = _fetchAndUpdateReviews();
                          });
                        },
                        child: const Text('View all',
                            style: TextStyle(color: AppTheme.greyText)),
                      ),
                    ],
                  ),

                  FutureBuilder<List<Review>>(
                    future: _reviewsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(),
                        ));
                      }
                      
                      final reviews = snapshot.data ?? [];
                      
                      int countStars(int star) => reviews.where((r) => r.rating.round() == star).length;

                      return Column(
                        children: [
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(_localRating.toStringAsFixed(1),
                                      style: const TextStyle(
                                          fontSize: 36, fontWeight: FontWeight.w800)),
                                  StarRating(
                                      rating: _localRating,
                                      reviewCount: 0),
                                  Text('$_localReviewCount ratings',
                                      style: const TextStyle(
                                          color: AppTheme.greyText, fontSize: 12)),
                                ],
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  children: [
                                    _ratingBar(5, countStars(5), _localReviewCount),
                                    _ratingBar(4, countStars(4), _localReviewCount),
                                    _ratingBar(3, countStars(3), _localReviewCount),
                                    _ratingBar(2, countStars(2), _localReviewCount),
                                    _ratingBar(1, countStars(1), _localReviewCount),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          if (reviews.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('ChÃƒâ€ Ã‚Â°a cÃƒÆ’Ã‚Â³ bÃƒÆ’Ã‚Â¬nh luÃƒÂ¡Ã‚ÂºÃ‚Â­n nÃƒÆ’Ã‚Â o.', style: TextStyle(color: AppTheme.greyText)),
                            )
                          else
                            ...reviews.take(2).map((r) => _reviewTile(context, r)),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 4),
                  OutlinedButton.icon(
                    onPressed: () async {
                      await Navigator.push(context,
                          MaterialPageRoute(
                              builder: (_) => ReviewsScreen(product: product)));
                      setState(() {
                        _reviewsFuture = _fetchAndUpdateReviews();
                      });
                    },
                    icon: const Icon(Icons.comment_outlined,
                        size: 16, color: AppTheme.primary),
                    label: const Text('Show all comments',
                        style: TextStyle(color: AppTheme.primary)),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      side: const BorderSide(color: AppTheme.primary),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                  ),

                  const SizedBox(height: 16),

                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('You can also like this',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600)),
                      if (!_isLoadingRelated && _relatedError == null)
                        Text('${_relatedProducts.length} items',
                            style: const TextStyle(color: AppTheme.greyText, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 200,
                    child: _isLoadingRelated
                        ? const Center(child: CircularProgressIndicator())
                        : _relatedError != null
                            ? Center(
                                child: Text('KhÃƒÆ’Ã‚Â´ng tÃƒÂ¡Ã‚ÂºÃ‚Â£i Ãƒâ€žÃ¢â‚¬ËœÃƒâ€ Ã‚Â°ÃƒÂ¡Ã‚Â»Ã‚Â£c sÃƒÂ¡Ã‚ÂºÃ‚Â£n phÃƒÂ¡Ã‚ÂºÃ‚Â©m liÃƒÆ’Ã‚Âªn quan',
                                    style: TextStyle(color: AppTheme.greyText, fontSize: 13)),
                              )
                            : _relatedProducts.isEmpty
                                ? const Center(
                                    child: Text('KhÃƒÆ’Ã‚Â´ng cÃƒÆ’Ã‚Â³ sÃƒÂ¡Ã‚ÂºÃ‚Â£n phÃƒÂ¡Ã‚ÂºÃ‚Â©m liÃƒÆ’Ã‚Âªn quan',
                                        style: TextStyle(color: AppTheme.greyText, fontSize: 13)),
                                  )
                                : ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: _relatedProducts.length,
                                    itemBuilder: (context, i) {
                                      final p = _relatedProducts[i];
                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (_) => ProductDetailScreen(product: p)),
                                          );
                                        },
                                        child: Container(
                                          width: 130,
                                          margin: const EdgeInsets.only(right: 12),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Stack(
                                                  children: [
                                                    ClipRRect(
                                                      borderRadius: BorderRadius.circular(8),
                                                      child: _buildDetailImage(p.imageUrl, width: 130),
                                                    ),
                                                    if (p.discountPercent != null && p.discountPercent! > 0)
                                                      Positioned(
                                                        top: 8,
                                                        left: 8,
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(
                                                              horizontal: 6, vertical: 2),
                                                          decoration: BoxDecoration(
                                                            color: AppTheme.primary,
                                                            borderRadius: BorderRadius.circular(4),
                                                          ),
                                                          child: Text('-${p.discountPercent}%',
                                                              style: const TextStyle(
                                                                  color: Colors.white,
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.bold)),
                                                        ),
                                                      ),
                                                    if (p.isNew)
                                                      Positioned(
                                                        top: 8,
                                                        left: 8,
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(
                                                              horizontal: 6, vertical: 2),
                                                          decoration: BoxDecoration(
                                                            color: AppTheme.black,
                                                            borderRadius: BorderRadius.circular(4),
                                                          ),
                                                          child: const Text('NEW',
                                                              style: TextStyle(
                                                                  color: Colors.white,
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.bold)),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(p.brand,
                                                  style: const TextStyle(
                                                      color: AppTheme.greyText, fontSize: 10)),
                                              Text(p.name,
                                                  style: const TextStyle(
                                                      fontSize: 12, fontWeight: FontWeight.w500)),
                                              Text('${p.price.toInt()}\$',
                                                  style: const TextStyle(fontSize: 12)),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _ratingBar(int stars, int count, int total) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          ...List.generate(
              5,
              (i) => Icon(
                    i < stars ? Icons.star : Icons.star_border,
                    size: 11,
                    color: AppTheme.starColor,
                  )),
          const SizedBox(width: 6),
          Expanded(
            child: LinearProgressIndicator(
              value: total > 0 ? count / total : 0,
              backgroundColor: AppTheme.greyBorder,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppTheme.primary),
              minHeight: 4,
            ),
          ),
          const SizedBox(width: 6),
          Text('$count',
              style: const TextStyle(fontSize: 11, color: AppTheme.greyText)),
        ],
      ),
    );
  }

  Widget _reviewTile(BuildContext context, Review review) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 24),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 16, left: 16),
            padding: const EdgeInsets.only(left: 20, right: 16, top: 24, bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(review.userName,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                    ),
                    Text(review.date,
                        style: const TextStyle(color: AppTheme.greyText, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 4),
                StarRating(rating: review.rating, reviewCount: 0),
                const SizedBox(height: 12),
                Text(review.comment,
                    style: const TextStyle(color: AppTheme.greyText, height: 1.5, fontSize: 14)),
                if (review.photos != null && review.photos!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 80,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: review.photos!
                          .map((url) => Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: url.startsWith('http')
                                      ? CachedNetworkImage(imageUrl: url,
                                          width: 80,
                                          height: 80,
                                          fit: BoxFit.cover,
                                          errorWidget: (context, url, error) => Container(
                                              width: 80, height: 80, color: AppTheme.grey))
                                      : Image.file(File(url),
                                          width: 80,
                                          height: 80,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, _, _) => Container(
                                              width: 80, height: 80, color: AppTheme.grey)),
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text('Helpful ',
                        style: TextStyle(color: AppTheme.greyText, fontSize: 12)),
                    const Icon(Icons.thumb_up_alt, size: 14, color: AppTheme.greyText),
                    const SizedBox(width: 4),
                    Text('(${review.helpfulCount})',
                        style: const TextStyle(color: AppTheme.greyText, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(review.personAvatar),
                backgroundColor: AppTheme.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSizeSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      transitionAnimationController: AnimationController(
        vsync: Navigator.of(context),
        duration: const Duration(milliseconds: 350),
      ),
      builder: (_) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                      color: AppTheme.greyBorder,
                      borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 20),
              const Text('Select size',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.product.sizes.map((s) {
                  final sel = _selectedSize == s;
                  return GestureDetector(
                    onTap: () {
                      setSheetState(() => _selectedSize = s);
                      setState(() => _selectedSize = s);
                    },
                    child: Container(
                      width: 80,
                      height: 40,
                      decoration: BoxDecoration(
                        color: sel ? AppTheme.black : Colors.transparent,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                            color: sel ? AppTheme.black : AppTheme.greyBorder),
                      ),
                      child: Center(
                        child: Text(s,
                            style: TextStyle(
                                color: sel ? Colors.white : AppTheme.black)),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Size info'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
              const SizedBox(height: 16),
              RedButton(
                text: 'ADD TO CART',
                onPressed: () {
                  if (_selectedSize != null) {
                    _state.addToCart(
                        widget.product, _selectedSize!, _selectedColor);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Added to cart!')),
                    );
                  }
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
