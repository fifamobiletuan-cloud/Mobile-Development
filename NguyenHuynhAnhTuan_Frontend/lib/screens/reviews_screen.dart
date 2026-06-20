import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';
import '../services/product_service.dart';
import '../services/auth_service.dart';
import '../services/backend_monitor.dart';

class ReviewsScreen extends StatefulWidget {
  final Product product;
  const ReviewsScreen({super.key, required this.product});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class WriteReviewScreen extends StatelessWidget {
  const WriteReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = AppData.products.isNotEmpty ? AppData.products.first : null;
    if (product == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text('Write review'),
        ),
        body: const Center(child: Text('No product available')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Write review'),
      ),
      body: WriteReviewBottomSheet(
        product: product,
        onReviewSubmitted: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Review submitted!')),
          );
        },
      ),
    );
  }
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  bool _withPhoto = false;
  late Future<List<Review>> _reviewsFuture;

  @override
  void initState() {
    super.initState();
    if (widget.product.imageUrl.startsWith('asset:')) {
      _reviewsFuture = Future.delayed(const Duration(milliseconds: 500), () {
        return List.generate(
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
      });
    } else {
      _reviewsFuture = ProductService.fetchReviews(widget.product.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Rating and reviews'),
      ),
      body: BackendAwareBody(
        child: FutureBuilder<List<Review>>(
        future: _reviewsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Lá»—i táº£i dá»¯ liá»‡u: ${snapshot.error}'));
          }

          List<Review> reviews = List.from(snapshot.data ?? []);
          
          int currentReviewCount = reviews.length;
          double currentRating = currentReviewCount > 0 
              ? (reviews.map((r) => r.rating).reduce((a, b) => a + b) / currentReviewCount * 10).roundToDouble() / 10.0
              : 0.0;

          if (_withPhoto) {
            reviews.sort((a, b) {
              final aHasPhoto = a.photos != null && a.photos!.isNotEmpty;
              final bHasPhoto = b.photos != null && b.photos!.isNotEmpty;
              if (aHasPhoto && !bHasPhoto) return -1;
              if (!aHasPhoto && bHasPhoto) return 1;
              return 0;
            });
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Rating&Reviews',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(currentRating.toStringAsFixed(1),
                                  style: const TextStyle(
                                      fontSize: 40, fontWeight: FontWeight.w800)),
                              Text('$currentReviewCount ratings',
                                  style: const TextStyle(color: AppTheme.greyText)),
                            ],
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              children: [
                                _ratingBar(5, _countStars(reviews, 5), currentReviewCount),
                                _ratingBar(4, _countStars(reviews, 4), currentReviewCount),
                                _ratingBar(3, _countStars(reviews, 3), currentReviewCount),
                                _ratingBar(2, _countStars(reviews, 2), currentReviewCount),
                                _ratingBar(1, _countStars(reviews, 1), currentReviewCount),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${reviews.length} reviews',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      Row(
                        children: [
                          Checkbox(
                            value: _withPhoto,
                            onChanged: (v) => setState(() => _withPhoto = v!),
                            activeColor: AppTheme.primary,
                          ),
                          const Text('With photo'),
                        ],
                      ),
                    ],
                  ),
                ),

                ...reviews.map((r) => _reviewTile(r)),
              ],
            ),
          );
        }
      ),
      ),
      floatingActionButton: FutureBuilder<List<Review>>(
        future: _reviewsFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const SizedBox();
          final reviews = snapshot.data!;
          final user = AuthService.currentUser;
          final userName = user?['name'] ?? 'Guest User';
          final alreadyReviewed = reviews.any((r) => r.userName == userName);
          if (alreadyReviewed) return const SizedBox();

          return FloatingActionButton.extended(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => WriteReviewBottomSheet(
                  product: widget.product,
                  onReviewSubmitted: () {
                    setState(() {
                      _reviewsFuture = ProductService.fetchReviews(widget.product.id);
                    });
                  },
                ),
              );
            },
            backgroundColor: AppTheme.primary,
            icon: const Icon(Icons.edit, color: Colors.white, size: 18),
            label: const Text('Write a review', style: TextStyle(color: Colors.white)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          );
        },
      ),
    );
  }

  int _countStars(List<Review> reviews, int star) {
    return reviews.where((r) => r.rating.round() == star).length;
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
                    size: 12,
                    color: AppTheme.starColor,
                  )),
          const SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              value: total > 0 ? count / total : 0,
              backgroundColor: AppTheme.greyBorder,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppTheme.primary),
            ),
          ),
          const SizedBox(width: 8),
          Text('$count', style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _reviewTile(Review review) {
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
                    if (AuthService.currentUser?['name'] == review.userName)
                      GestureDetector(
                        onTap: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('XÃ³a bÃ¬nh luáº­n'),
                              content: const Text('Báº¡n cÃ³ cháº¯c cháº¯n muá»‘n xÃ³a bÃ¬nh luáº­n nÃ y?'),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Há»§y')),
                                TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('XÃ³a', style: TextStyle(color: AppTheme.primary))),
                              ],
                            ),
                          );
                          if (confirm == true) {
                            final success = await ProductService.deleteReview(review.id);
                            if (success) {
                              setState(() {
                                _reviewsFuture = ProductService.fetchReviews(widget.product.id);
                              });
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ÄÃ£ xÃ³a bÃ¬nh luáº­n')));
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('XÃ³a tháº¥t báº¡i')));
                            }
                          }
                        },
                        child: const Padding(
                          padding: EdgeInsets.only(right: 8.0),
                          child: Icon(Icons.delete_outline, color: AppTheme.primary, size: 20),
                        ),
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
}

class _PhotoSlot extends StatelessWidget {
  final VoidCallback onTap;
  const _PhotoSlot({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 64,
        height: 64,
        decoration: const BoxDecoration(
          color: AppTheme.primary,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 24),
      ),
    );
  }
}

class WriteReviewBottomSheet extends StatefulWidget {
  final Product product;
  final VoidCallback onReviewSubmitted;

  const WriteReviewBottomSheet({
    super.key,
    required this.product,
    required this.onReviewSubmitted,
  });

  @override
  State<WriteReviewBottomSheet> createState() => _WriteReviewBottomSheetState();
}

class _WriteReviewBottomSheetState extends State<WriteReviewBottomSheet> {
  double _rating = 0;
  final _reviewCtrl = TextEditingController();
  final List<String> _imagePaths = [];
  bool _isSubmitting = false;

  void _pickImage() async {
    final picker = ImagePicker();
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Chụp ảnh mới'),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Chọn từ thư viện'),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source != null) {
      final pickedFile = await picker.pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _imagePaths.add(pickedFile.path);
        });
      }
    }
  }

  void _submitReview() async {
    if (_reviewCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please provide a review content')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final user = AuthService.currentUser;
    try {
      final review = await ProductService.submitReview(
        productId: widget.product.id,
        rating: _rating,
        content: _reviewCtrl.text,
        personName: user?['name'] ?? 'Guest User',
        personAvatar: user?['avatar_url'] ?? '',
        images: _imagePaths,
      );

      setState(() => _isSubmitting = false);

      if (review != null) {
        widget.onReviewSubmitted();
        if (!context.mounted) return;
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Review submitted successfully!')),
        );
      }
    } catch (e) {
      setState(() => _isSubmitting = false);
      String errorMsg = e.toString().replaceAll('Exception: ', '');
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg), backgroundColor: Colors.red),
      );
    }
  }

  Widget _buildInteractiveStars() {
    return GestureDetector(
      onPanUpdate: (details) => _updateRating(details.localPosition),
      onTapDown: (details) => _updateRating(details.localPosition),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(5, (index) {
          IconData iconData = Icons.star_border;
          if (_rating >= index + 1) {
            iconData = Icons.star;
          } else if (_rating > index && _rating < index + 1) {
            iconData = Icons.star_half;
          }
          return Icon(iconData, size: 40, color: AppTheme.starColor);
        }),
      ),
    );
  }

  void _updateRating(Offset localPos) {
    double rating = (localPos.dx / 40.0).clamp(0.0, 5.0);
    setState(() {
      _rating = (rating * 2).round() / 2.0; // Round to nearest 0.5
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Text('What is your rate?',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildInteractiveStars(),
              const SizedBox(height: 24),
              const Text('Please share your opinion\nabout the product',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 16),
              TextField(
                controller: _reviewCtrl,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Your review',
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ..._imagePaths.map((path) => Container(
                          margin: const EdgeInsets.only(right: 8),
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: FileImage(File(path)),
                              fit: BoxFit.cover,
                            ),
                          ),
                        )),
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha:0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: AppTheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                            ),
                            const SizedBox(height: 4),
                            const Text('Add your photos',
                                style: TextStyle(fontSize: 9, color: Colors.black87),
                                textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              _isSubmitting
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _submitReview,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24)),
                      ),
                      child: const Text('SEND REVIEW',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}


