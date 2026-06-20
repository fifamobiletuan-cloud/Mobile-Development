import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:http/http.dart' as http;
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';
import 'product_detail_screen.dart';
import 'category_list_screen.dart';
import '../services/backend_monitor.dart';


class _ShopService {
  static const String _base = 'http://10.195.119.72:9090'; // â† Ä‘á»•i IP
  static const Duration _timeout = Duration(seconds: 10);
  static const Map<String, String> _headers = {
    'Cache-Control': 'no-cache, no-store, must-revalidate',
    'Pragma': 'no-cache',
    'Expires': '0',
  };

  static Future<List<Map<String, dynamic>>> fetchCategories() async {
    final res = await http.get(Uri.parse('$_base/categories'), headers: _headers).timeout(_timeout);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final allCategories = List<Map<String, dynamic>>.from(data['categories']);
      
      final excluded = {
        'Sneakers', 'Running Shoes', 'Casual Shoes', 'Loafers', 'Sandals', 'Heels', 'Boots', 'Flats', 'Sports Shoes', 'Slip-On Shoes',
        'Bags', 'Backpacks', 'Wallets', 'Belts', 'Hats', 'Scarves', 'Jewelry', 'Sunglasses', 'Watches', 'Hair Accessories'
      };
      
      final categories = allCategories.where((c) => !excluded.contains(c['category_name'])).toList();

      categories.sort((a, b) {
        final nameA = (a['category_name'] as String?)?.toLowerCase() ?? '';
        final nameB = (b['category_name'] as String?)?.toLowerCase() ?? '';
        if (nameA == 'tops') return -1;
        if (nameB == 'tops') return 1;
        return 0;
      });
      return categories;
    }
    throw Exception('Lá»—i táº£i categories (${res.statusCode})');
  }

  static Future<List<Product>> fetchByCategory(String categoryName) async {
    final encoded = Uri.encodeComponent(categoryName);
    final res = await http.get(Uri.parse('$_base/products/category/$encoded'), headers: _headers).timeout(_timeout);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return (data['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
    }
    throw Exception('Lá»—i táº£i sáº£n pháº©m (${res.statusCode})');
  }

  static Future<List<Product>> fetchNew() async {
    final res = await http.get(Uri.parse('$_base/products/new'), headers: _headers).timeout(_timeout);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return (data['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
    }
    throw Exception('Lỗi tải sản phẩm mới (${res.statusCode})');
  }

  static Future<List<Product>> fetchSale() async {
    final res = await http.get(Uri.parse('$_base/products/sale'), headers: _headers).timeout(_timeout);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return (data['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
    }
    throw Exception('Lỗi tải sản phẩm sale (${res.statusCode})');
  }

  static Future<List<Product>> fetchAll() async {
    final res = await http.get(Uri.parse('$_base/products'), headers: _headers).timeout(_timeout);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return (data['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
    }
    throw Exception('Lá»—i táº£i sáº£n pháº©m (${res.statusCode})');
  }
}

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              Navigator.of(context, rootNavigator: true).maybePop();
            }
          },
        ),
        title: const Text('Categories', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search, color: Colors.black), onPressed: () {}),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ValueListenableBuilder<bool>(
        valueListenable: BackendMonitor.isOnline,
        builder: (context, isOnline, child) {
          if (!isOnline) {
            return const Center(
              child: Text('Lost connection to the server.',
                  style: TextStyle(color: AppTheme.greyText)),
            );
          }
          return const _Category1View();
        },
      ),
    );
  }
}

class _Category1View extends StatefulWidget {
  const _Category1View();

  @override
  State<_Category1View> createState() => _Category1ViewState();
}

class _Category1ViewState extends State<_Category1View>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<_CategoryCard> _cards = const [
    _CategoryCard(title: 'New',        imageUrl: 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400&q=80'),
    _CategoryCard(title: 'Clothes',    imageUrl: 'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=400&q=80'),
    _CategoryCard(title: 'Shoes',      imageUrl: 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&q=80'),
    _CategoryCard(title: 'Accesories', imageUrl: 'https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=400&q=80'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          child: TabBar(
            controller: _tabController,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            dividerColor: Colors.transparent,
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(color: Colors.transparent, width: 2),
            ),
            labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            unselectedLabelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            tabs: const [Tab(text: 'Women'), Tab(text: 'Men'), Tab(text: 'Kids')],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            children: [
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('SUMMER SALES',
                          style: TextStyle(color: Colors.white, fontSize: 20,
                              fontWeight: FontWeight.w700, letterSpacing: 1.2)),
                      SizedBox(height: 4),
                      Text('Up to 50% off',
                          style: TextStyle(color: Colors.white, fontSize: 13)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ..._cards.map((c) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildCategoryCard(c),
                  )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(_CategoryCard card) {
    return GestureDetector(
      onTap: () => _openCategoryList(card.title),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha:0.04), blurRadius: 8, offset: const Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Expanded(
              child: Text(card.title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(8), bottomRight: Radius.circular(8)),
              child: CachedNetworkImage(imageUrl: card.imageUrl,
                  width: 120, height: 80, fit: BoxFit.cover,
                  errorWidget: (context, url, error) => Container(
                      width: 120, height: 80, color: Colors.grey[200],
                      child: const Icon(Icons.image, color: Colors.grey))),
            ),
          ],
        ),
      ),
    );
  }

  static const List<Map<String, dynamic>> _shoesCategories = [
    {'category_name': 'Sneakers'},
    {'category_name': 'Running Shoes'},
    {'category_name': 'Casual Shoes'},
    {'category_name': 'Loafers'},
    {'category_name': 'Sandals'},
    {'category_name': 'Heels'},
    {'category_name': 'Boots'},
    {'category_name': 'Flats'},
    {'category_name': 'Sports Shoes'},
    {'category_name': 'Slip-On Shoes'},
  ];

  static const List<Map<String, dynamic>> _accessoriesCategories = [
    {'category_name': 'Bags'},
    {'category_name': 'Backpacks'},
    {'category_name': 'Wallets'},
    {'category_name': 'Belts'},
    {'category_name': 'Hats'},
    {'category_name': 'Scarves'},
    {'category_name': 'Jewelry'},
    {'category_name': 'Sunglasses'},
    {'category_name': 'Watches'},
    {'category_name': 'Hair Accessories'},
  ];

  Future<void> _openCategoryList(String title) async {
    if (title == 'Shoes') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CategoryListScreen(
            title: title,
            categories: _shoesCategories,
          ),
        ),
      );
      return;
    }

    if (title == 'Accesories') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CategoryListScreen(
            title: title,
            categories: _accessoriesCategories,
          ),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      useRootNavigator: false,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final categories = await _ShopService.fetchCategories();
      if (!mounted) return;
      Navigator.pop(context);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CategoryListScreen(
            title: title,
            categories: categories,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi tải danh mục: $e')),
      );
    }
  }
}

class _CategoryCard {
  final String title;
  final String imageUrl;
  const _CategoryCard({required this.title, required this.imageUrl});
}

class FilterState {
  RangeValues priceRange;
  List<String> selectedColors;
  List<String> selectedSizes;
  String selectedCategory;
  List<String> selectedBrands;

  FilterState({
    this.priceRange = const RangeValues(0, 200),
    List<String>? selectedColors,
    List<String>? selectedSizes,
    this.selectedCategory = 'All',
    List<String>? selectedBrands,
  })  : selectedColors = selectedColors ?? [],
        selectedSizes = selectedSizes ?? [],
        selectedBrands = selectedBrands ?? [];

  FilterState clone() {
    return FilterState(
      priceRange: priceRange,
      selectedColors: List.from(selectedColors),
      selectedSizes: List.from(selectedSizes),
      selectedCategory: selectedCategory,
      selectedBrands: List.from(selectedBrands),
    );
  }
}

class CatalogScreen extends StatefulWidget {
  final String category;
  const CatalogScreen({super.key, required this.category});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  List<Product> _products = [];
  List<Product> _filtered = [];
  bool _isLoading = true;
  bool _isGrid = true;
  String _sortBy = 'Newest';
  final String _searchQuery = '';
  String? _error;

  String? _selectedSubcategory;

  FilterState _filters = FilterState();

  final ScrollController _scrollCtrl = ScrollController();
  bool _isSwiping = false;
  double _lastScrollOffset = 0;
  DateTime _lastScrollTime = DateTime.now();

  static const _randomCategories = {'Clothes', 'Shoes', 'Accesories'};

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _scrollCtrl.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isSwiping) return;

    final now = DateTime.now();
    final dt = now.difference(_lastScrollTime).inMilliseconds;
    if (dt > 0) {
      final dx = (_scrollCtrl.offset - _lastScrollOffset).abs();
      final velocity = dx / dt * 1000; // pixels/giÃ¢y

      if (velocity > 3000) {
        _isSwiping = true;
        setState(() {});
        _loadProducts(showSpinner: false).then((_) {
          if (mounted) {
            setState(() => _isSwiping = false);
          }
        });
      }
    }

    _lastScrollOffset = _scrollCtrl.offset;
    _lastScrollTime = now;
  }

  Future<void> _loadProducts({bool showSpinner = true}) async {
    if (showSpinner && _products.isEmpty) {
      setState(() => _isLoading = true);
    }

    try {
      List<Product> items;
      if (widget.category == 'All') {
        items = await _ShopService.fetchAll();
      } else if (widget.category == 'New') {
        items = await _ShopService.fetchNew();
        items = items.where((p) => !p.imageUrl.startsWith('asset:')).toList();
      } else if (widget.category == 'Sale') {
        items = await _ShopService.fetchSale();
        items = items.where((p) => !p.imageUrl.startsWith('asset:')).toList();
      } else if (widget.category == 'Clothes') {
        items = await _ShopService.fetchAll();
        items = items.where((p) => !p.imageUrl.startsWith('asset:')).toList();
      } else if (widget.category == 'Shoes') {
        items = await _ShopService.fetchAll();
        items = items.where((p) => p.imageUrl.startsWith('asset:assets/images/shoes/')).toList();
      } else if (widget.category == 'Accesories' || widget.category == 'Accessories') {
        items = await _ShopService.fetchAll();
        items = items.where((p) => p.imageUrl.startsWith('asset:assets/images/Accessories/')).toList();
      } else if (_randomCategories.contains(widget.category)) {
        final all = await _ShopService.fetchAll();
        all.shuffle(Random());
        items = all.take(8).toList();
      } else {
        items = await _ShopService.fetchByCategory(widget.category);
      }
      if (mounted) {
        setState(() {
          _products = items;
          _isLoading = false;
          _error = null;
        });
        _filterProducts();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _error = e.toString();
        });
      }
    }
  }

  void _filterProducts() {
    List<Product> temp = List.from(_products);

    if (_searchQuery.isNotEmpty) {
      temp = temp
          .where((p) => p.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    if (_selectedSubcategory != null) {
      final sub = _selectedSubcategory!.toLowerCase();
      var matched = temp.where((p) {
        final name = p.name.toLowerCase();
        return name.contains(sub) || 
               name.contains(sub.replaceAll('s', '')) || 
               name.contains(sub.split(' ').last);
      }).toList();
      
      if (matched.isNotEmpty) {
        temp = matched;
      } else {
        temp.shuffle(Random());
        temp = temp.take(4).toList();
      }
    }

    temp = temp
        .where((p) => p.price >= _filters.priceRange.start && p.price <= _filters.priceRange.end)
        .toList();

    if (_filters.selectedColors.isNotEmpty) {
      temp = temp.where((p) => p.colors.any((c) => _filters.selectedColors.contains(c))).toList();
    }

    if (_filters.selectedSizes.isNotEmpty) {
      temp = temp.where((p) => p.sizes.any((s) => _filters.selectedSizes.contains(s))).toList();
    }

    if (_filters.selectedCategory != 'All') {
      final cat = _filters.selectedCategory.toLowerCase();
      if (cat == 'women') {
        temp = temp.where((p) => p.name.toLowerCase().contains('dress') || p.name.toLowerCase().contains('blouse') || p.name.toLowerCase().contains('shirt') || p.name.toLowerCase().contains('pullover')).toList();
      } else if (cat == 'men') {
        temp = temp.where((p) => p.name.toLowerCase().contains('shirt') || p.name.toLowerCase().contains('pullover')).toList();
      } else if (cat == 'boys' || cat == 'girls') {
        temp = temp.where((p) => p.name.toLowerCase().contains('t-shirt') || p.name.toLowerCase().contains('shirt')).toList();
      }
    }

    if (_filters.selectedBrands.isNotEmpty) {
      temp = temp.where((p) => _filters.selectedBrands.contains(p.brand)).toList();
    }

    switch (_sortBy) {
      case 'Price: lowest to high':
        temp.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: highest to low':
        temp.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Customer review':
        temp.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      default:
        temp.sort((a, b) => (b.isNew ? 1 : 0).compareTo(a.isNew ? 1 : 0));
        break;
    }

    setState(() {
      _filtered = temp;
    });
  }

  void _applySort(String sort) {
    _sortBy = sort;
    _filterProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Categories',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: BackendAwareBody(
        child: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.wifi_off, size: 48, color: AppTheme.greyText),
                        const SizedBox(height: 12),
                        const Text('Lá»—i káº¿t ná»‘i server',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Text(_error!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppTheme.greyText, fontSize: 12)),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            setState(() { _isLoading = true; _error = null; });
                            _loadProducts();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primary,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Thá»­ láº¡i'),
                        ),
                      ],
                    ),
                  ),
                )
              : Column(
                  children: [
                    _buildSubcategoriesBar(),

                    _buildFilterBar(context),

                    const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),

                    if (_isSwiping)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primary)),
                            SizedBox(width: 8),
                            Text('Äang táº£i láº¡i...', style: TextStyle(fontSize: 12, color: AppTheme.greyText)),
                          ],
                        ),
                      ),

                    Expanded(
                      child: _filtered.isEmpty
                          ? ListView(
                              controller: _scrollCtrl,
                              physics: const BouncingScrollPhysics(),
                              children: const [
                                SizedBox(height: 200),
                                Center(
                                  child: Text('KhÃ´ng cÃ³ sáº£n pháº©m',
                                      style: TextStyle(color: AppTheme.greyText))),
                              ],
                            )
                          : _isGrid
                              ? GridView.builder(
                                  controller: _scrollCtrl,
                                  physics: const BouncingScrollPhysics(),
                                  padding: const EdgeInsets.all(16),
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 0.62,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                  ),
                                  itemCount: _filtered.length,
                                  itemBuilder: (ctx, i) => ProductCard(
                                      product: _filtered[i]),
                                )
                              : ListView.builder(
                                  controller: _scrollCtrl,
                                  physics: const BouncingScrollPhysics(),
                                  padding: const EdgeInsets.all(16),
                                  itemCount: _filtered.length,
                                  itemBuilder: (ctx, i) =>
                                      ProductCard(product: _filtered[i], isGrid: false),
                                ),
                    ),
                  ],
                ),
      ),
    );
  }

  Widget _buildSubcategoriesBar() {
    List<String> subcats = [];
    final lowerCat = widget.category.toLowerCase();
    
    if (lowerCat == 'shoes' || ['sneakers', 'running shoes', 'casual shoes', 'loafers', 'sandals', 'heels', 'boots', 'flats', 'sports shoes', 'slip-on shoes'].contains(lowerCat)) {
      subcats = ['Sneakers', 'Running Shoes', 'Sandals', 'Boots'];
    } else if (lowerCat == 'accessories' || ['bags', 'backpacks', 'wallets', 'belts', 'hats', 'scarves', 'jewelry', 'sunglasses', 'watches', 'hair accessories'].contains(lowerCat)) {
      subcats = ['Bags', 'Watches', 'Sunglasses', 'Jewelry'];
    } else if (lowerCat == 'new') {
      subcats = ['Tops', 'Dresses', 'Shoes', 'Bags'];
    } else {
      subcats = ['T-shirts', 'Crop tops', 'Blouses', 'Shirts'];
    }

    return Container(
      height: 38,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: subcats.length,
        itemBuilder: (ctx, idx) {
          final sub = subcats[idx];
          final isSelected = _selectedSubcategory == sub;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedSubcategory = null;
                  } else {
                    _selectedSubcategory = sub;
                  }
                  _filterProducts();
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.black : const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(20),
                  border: isSelected ? Border.all(color: Colors.white, width: 1.5) : null,
                ),
                child: Center(
                  child: Text(
                    sub,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterBar(BuildContext context) {
    return Container(
      color: const Color(0xFFF9F9F9),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FiltersScreen(initialFilters: _filters),
                ),
              );
              if (result is FilterState) {
                setState(() {
                  _filters = result;
                  _filterProducts();
                });
              }
            },
            child: const Row(
              children: [
                Icon(Icons.filter_list, size: 18, color: Colors.black),
                SizedBox(width: 6),
                Text(
                  'Filters',
                  style: TextStyle(fontSize: 13, color: Colors.black, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _showSortBy(context),
            child: Row(
              children: [
                const Icon(Icons.swap_vert, size: 18, color: Colors.black),
                const SizedBox(width: 4),
                Text(
                  _sortBy,
                  style: const TextStyle(fontSize: 13, color: Colors.black, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _isGrid = !_isGrid),
            child: Icon(
              _isGrid ? Icons.view_list : Icons.grid_view,
              size: 20,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  void _showSortBy(BuildContext context) {
    final options = [
      'Newest',
      'Customer review',
      'Price: lowest to high',
      'Price: highest to low',
    ];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(width: 40, height: 4,
              decoration: BoxDecoration(
                  color: AppTheme.greyBorder,
                  borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 12),
          const Text('Sort by',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          ...options.map((o) => ListTile(
                title: Text(o),
                tileColor: o == _sortBy
                    ? AppTheme.primary.withValues(alpha:0.1)
                    : null,
                trailing: o == _sortBy
                    ? const Icon(Icons.check, color: AppTheme.primary)
                    : null,
                onTap: () {
                  _applySort(o);
                  Navigator.pop(context);
                },
              )),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}


class FiltersScreen extends StatefulWidget {
  final FilterState initialFilters;
  const FiltersScreen({super.key, required this.initialFilters});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  late FilterState _filters;

  final List<Map<String, dynamic>> _colorOptions = [
    {'name': 'Black', 'color': const Color(0xFF000000)},
    {'name': 'White', 'color': const Color(0xFFF7F7F7)},
    {'name': 'Red', 'color': const Color(0xFFDB3022)},
    {'name': 'Grey-Pink', 'color': const Color(0xFFB5A09A)},
    {'name': 'Beige', 'color': const Color(0xFFE2C49B)},
    {'name': 'Navy', 'color': const Color(0xFF15195D)},
  ];

  final List<String> _sizeOptions = ['XS', 'S', 'M', 'L', 'XL'];
  final List<String> _categoryOptions = ['All', 'Women', 'Men', 'Boys', 'Girls'];

  @override
  void initState() {
    super.initState();
    _filters = widget.initialFilters.clone();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Filters',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: BackendAwareBody(
        child: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            children: [
              const Text('Price range',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('\$${_filters.priceRange.start.toInt()}',
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  Text('\$${_filters.priceRange.end.toInt()}',
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                ],
              ),
              RangeSlider(
                values: _filters.priceRange,
                min: 0,
                max: 200,
                activeColor: AppTheme.primary,
                inactiveColor: Colors.grey.shade200,
                onChanged: (values) {
                  setState(() {
                    _filters.priceRange = values;
                  });
                },
              ),
              const SizedBox(height: 24),

              const Text('Colors',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(height: 12),
              SizedBox(
                height: 48,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _colorOptions.length,
                  itemBuilder: (ctx, idx) {
                    final opt = _colorOptions[idx];
                    final name = opt['name'] as String;
                    final color = opt['color'] as Color;
                    final isSelected = _filters.selectedColors.contains(name);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            _filters.selectedColors.remove(name);
                          } else {
                            _filters.selectedColors.add(name);
                          }
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(color: AppTheme.primary, width: 2)
                                : Border.all(color: Colors.transparent, width: 2),
                          ),
                          padding: const EdgeInsets.all(3),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: color,
                              border: color == const Color(0xFFF7F7F7)
                                  ? Border.all(color: Colors.grey.shade300)
                                  : null,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              const Text('Sizes',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(height: 12),
              Row(
                children: _sizeOptions.map((sz) {
                  final isSelected = _filters.selectedSizes.contains(sz);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _filters.selectedSizes.remove(sz);
                        } else {
                          _filters.selectedSizes.add(sz);
                        }
                      });
                    },
                    child: Container(
                      width: 44,
                      height: 40,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primary : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: isSelected
                            ? null
                            : Border.all(color: Colors.grey.shade300),
                      ),
                      child: Center(
                        child: Text(
                          sz,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              const Text('Category',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _categoryOptions.map((cat) {
                  final isSelected = _filters.selectedCategory == cat;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _filters.selectedCategory = cat;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primary : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: isSelected
                            ? null
                            : Border.all(color: Colors.grey.shade300),
                      ),
                      child: Text(
                        cat,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              InkWell(
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BrandFilterScreen(
                        initialSelectedBrands: _filters.selectedBrands,
                      ),
                    ),
                  );
                  if (result is List<String>) {
                    setState(() {
                      _filters.selectedBrands = result;
                    });
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Brand',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _filters.selectedBrands.isEmpty
                                  ? 'All brands'
                                  : _filters.selectedBrands.join(', '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.grey, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        side: const BorderSide(color: Colors.black),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Discard',
                        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, _filters);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        minimumSize: const Size(0, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Apply',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class BrandFilterScreen extends StatefulWidget {
  final List<String> initialSelectedBrands;
  const BrandFilterScreen({super.key, required this.initialSelectedBrands});

  @override
  State<BrandFilterScreen> createState() => _BrandFilterScreenState();
}

class _BrandFilterScreenState extends State<BrandFilterScreen> {
  late List<String> _selected;
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selected = List.from(widget.initialSelectedBrands);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = AppData.brands
        .where((b) => b.toLowerCase().contains(_searchCtrl.text.toLowerCase()))
        .toList();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Brand',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: BackendAwareBody(
        child: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9F9F9),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.transparent),
                  ),
                  child: TextField(
                    controller: _searchCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Search',
                      hintStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 100),
                  itemCount: filtered.length,
                  itemBuilder: (ctx, i) {
                    final brand = filtered[i];
                    final isChecked = _selected.contains(brand);
                    return ListTile(
                      title: Text(
                        brand,
                        style: TextStyle(
                          color: isChecked ? AppTheme.primary : Colors.black,
                          fontWeight: isChecked ? FontWeight.bold : FontWeight.normal,
                          fontSize: 15,
                        ),
                      ),
                      trailing: Checkbox(
                        value: isChecked,
                        activeColor: AppTheme.primary,
                        checkColor: Colors.white,
                        onChanged: (val) {
                          setState(() {
                            if (val == true) {
                              _selected.add(brand);
                            } else {
                              _selected.remove(brand);
                            }
                          });
                        },
                      ),
                      onTap: () {
                        setState(() {
                          if (isChecked) {
                            _selected.remove(brand);
                          } else {
                            _selected.add(brand);
                          }
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        side: const BorderSide(color: Colors.black),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Discard',
                        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, _selected);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        minimumSize: const Size(0, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Apply', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}




